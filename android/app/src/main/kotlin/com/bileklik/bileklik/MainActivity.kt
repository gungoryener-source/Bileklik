package com.bileklik.bileklik

import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine

// health eklentisi Health Connect izinlerini registerForActivityResult ile
// ister; bunun için FlutterFragmentActivity gerekir.
class MainActivity : FlutterFragmentActivity() {
    private var healthBatch: HealthBatchWriter? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Health Connect'e toplu yazma (HealthBatchWriter.kt).
        healthBatch = HealthBatchWriter(this, flutterEngine.dartExecutor.binaryMessenger)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        healthBatch?.dispose()
        healthBatch = null
        super.cleanUpFlutterEngine(flutterEngine)
    }

    // Health Connect izin ekranındaki "neden" bağlantısı ve Android 14+ izin
    // kullanımı ekranı uygulamayı gizlilik politikasıyla açar
    // (lib/ui/screens/privacy_screen.dart).
    override fun getInitialRoute(): String? = when (intent?.action) {
        "androidx.health.ACTION_SHOW_PERMISSIONS_RATIONALE",
        "android.intent.action.VIEW_PERMISSION_USAGE" -> "/privacy"
        else -> super.getInitialRoute()
    }
}
