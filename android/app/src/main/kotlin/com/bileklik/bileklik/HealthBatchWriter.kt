package com.bileklik.bileklik

import android.content.Context
import android.util.Log
import androidx.health.connect.client.HealthConnectClient
import androidx.health.connect.client.records.ActiveCaloriesBurnedRecord
import androidx.health.connect.client.records.BodyFatRecord
import androidx.health.connect.client.records.BodyTemperatureRecord
import androidx.health.connect.client.records.DistanceRecord
import androidx.health.connect.client.records.HeartRateRecord
import androidx.health.connect.client.records.HeartRateVariabilityRmssdRecord
import androidx.health.connect.client.records.OxygenSaturationRecord
import androidx.health.connect.client.records.Record
import androidx.health.connect.client.records.RespiratoryRateRecord
import androidx.health.connect.client.records.StepsRecord
import androidx.health.connect.client.records.WeightRecord
import androidx.health.connect.client.records.metadata.Device
import androidx.health.connect.client.records.metadata.Metadata
import androidx.health.connect.client.units.Energy
import androidx.health.connect.client.units.Length
import androidx.health.connect.client.units.Mass
import androidx.health.connect.client.units.Percentage
import androidx.health.connect.client.units.Temperature
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.time.Instant
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch

/**
 * Health Connect'e toplu yazma (lib/data/plugin_health_platform.dart).
 *
 * `health` eklentisi her kaydı ayrı bir insertRecords çağrısıyla yazar. 30
 * günlük bileklik verisi on binlerce kayıt eder; tek tek yazmak çok uzun
 * sürüyor ve Health Connect'in istek kotasına takılıyordu. Burada kayıtlar
 * yüzer yüzer tek çağrıda yazılır.
 *
 * Her kaydın clientRecordId'si tür ve zamandan üretilir; aynı kayıt yeniden
 * gönderilirse Health Connect çift kayıt açmaz.
 *
 * Health Connect'in kabul etmediği değerler (sıfır adım, aralık dışı nabız
 * gibi) atlanır; bunlar yüzünden bütün aktarım durmaz.
 */
class HealthBatchWriter(context: Context, messenger: BinaryMessenger) :
    MethodChannel.MethodCallHandler {

    private val appContext = context.applicationContext
    private val channel = MethodChannel(messenger, CHANNEL)
    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Main)

    init {
        channel.setMethodCallHandler(this)
    }

    fun dispose() {
        channel.setMethodCallHandler(null)
        scope.cancel()
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        if (call.method != "insert") {
            result.notImplemented()
            return
        }
        val type = call.argument<String>("type")
        val manual = call.argument<Boolean>("manual") ?: false
        val items = call.argument<List<List<Number>>>("items")
        if (type == null || items == null) {
            result.error("bad_args", "type ve items gerekli", null)
            return
        }
        val client = try {
            HealthConnectClient.getOrCreate(appContext)
        } catch (e: Exception) {
            result.error("unavailable", e.message, null)
            return
        }
        var skipped = 0
        val records = items.mapNotNull { item ->
            try {
                record(
                    type,
                    item[0].toLong(),
                    item[1].toLong(),
                    item[2].toDouble(),
                    manual,
                )
            } catch (e: IllegalArgumentException) {
                // Health Connect'in değer aralığı dışında.
                null
            }.also { if (it == null) skipped++ }
        }
        scope.launch {
            try {
                for (chunk in records.chunked(CHUNK)) insertWithRetry(client, chunk)
                result.success(mapOf("written" to records.size, "skipped" to skipped))
            } catch (e: Exception) {
                Log.e(TAG, "$type yazılamadı", e)
                result.error("write_failed", e.message ?: e.javaClass.simpleName, null)
            }
        }
    }

    /** Kota ya da geçici hatada biraz bekleyip yeniden dener. */
    private suspend fun insertWithRetry(client: HealthConnectClient, chunk: List<Record>) {
        var wait = 2_000L
        repeat(RETRIES) {
            try {
                client.insertRecords(chunk)
                return
            } catch (e: SecurityException) {
                throw e // izin yok: beklemek düzeltmez.
            } catch (e: Exception) {
                Log.w(TAG, "yazma yeniden denenecek: ${e.message}")
                delay(wait)
                wait *= 2
            }
        }
        client.insertRecords(chunk)
    }

    private fun metadata(id: String, manual: Boolean): Metadata =
        if (manual) {
            Metadata.manualEntry(device = null, clientRecordId = id, clientRecordVersion = 1)
        } else {
            Metadata.autoRecorded(
                device = Device(type = Device.TYPE_WATCH),
                clientRecordId = id,
                clientRecordVersion = 1,
            )
        }

    private fun record(type: String, start: Long, end: Long, value: Double, manual: Boolean): Record? {
        val s = Instant.ofEpochMilli(start)
        // Aralıklı kayıtlarda bitiş başlangıçtan sonra olmalı.
        val e = Instant.ofEpochMilli(if (end > start) end else start + 1_000)
        val m = metadata("bileklik-$type-$start", manual)
        return when (type) {
            "steps" -> if (value < 1) null else StepsRecord(
                startTime = s, startZoneOffset = null, endTime = e, endZoneOffset = null,
                count = value.toLong(), metadata = m,
            )
            "calories" -> if (value <= 0) null else ActiveCaloriesBurnedRecord(
                startTime = s, startZoneOffset = null, endTime = e, endZoneOffset = null,
                energy = Energy.kilocalories(value), metadata = m,
            )
            "distance" -> if (value <= 0) null else DistanceRecord(
                startTime = s, startZoneOffset = null, endTime = e, endZoneOffset = null,
                distance = Length.meters(value), metadata = m,
            )
            "heartRate" -> HeartRateRecord(
                startTime = s, startZoneOffset = null, endTime = e, endZoneOffset = null,
                samples = listOf(HeartRateRecord.Sample(time = s, beatsPerMinute = value.toLong())),
                metadata = m,
            )
            "spo2" -> OxygenSaturationRecord(
                time = s, zoneOffset = null, percentage = Percentage(value), metadata = m,
            )
            "hrv" -> HeartRateVariabilityRmssdRecord(
                time = s, zoneOffset = null, heartRateVariabilityMillis = value, metadata = m,
            )
            "temperature" -> BodyTemperatureRecord(
                time = s, zoneOffset = null, temperature = Temperature.celsius(value), metadata = m,
            )
            "respiratoryRate" -> RespiratoryRateRecord(
                time = s, zoneOffset = null, rate = value, metadata = m,
            )
            "weight" -> WeightRecord(
                time = s, zoneOffset = null, weight = Mass.kilograms(value), metadata = m,
            )
            "bodyFat" -> BodyFatRecord(
                time = s, zoneOffset = null, percentage = Percentage(value), metadata = m,
            )
            else -> null
        }
    }

    companion object {
        const val CHANNEL = "bileklik/health_batch"
        private const val TAG = "BileklikHealth"
        private const val CHUNK = 100
        private const val RETRIES = 3
    }
}
