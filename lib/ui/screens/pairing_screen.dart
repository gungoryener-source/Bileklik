import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../device/transport.dart';
import '../../l10n/l10n.dart';
import '../app_shell.dart';
import '../format.dart';
import '../theme.dart';
import '../widgets/cam/cam.dart';
import 'diagnostics_screen.dart';
import 'qr_scan_screen.dart';

/// Eşleştirmenin ilk adımı (Ana Sayfa'daki bileklik çipinden, eşleşmiş
/// bileklik yokken): bileklik çizimi, şarj notu ve "Aramayı başlat".
/// Düğme arama ekranına geçer ve aramayı hemen başlatır.
class PairingIntroScreen extends StatelessWidget {
  const PairingIntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    return CamScaffold(
      appBar: AppBar(),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, box) => SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: box.maxHeight - 20),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        l.pairTitle,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(l.pairSubtitle, style: TextStyle(color: colors.muted)),
                    const Spacer(),
                    const SizedBox(height: 24),
                    const Center(child: BandLineArt(size: 220)),
                    const SizedBox(height: 24),
                    const Spacer(),
                    Text(
                      l.pairIntroNoteTitle,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l.pairIntroNote,
                      style: TextStyle(color: colors.muted),
                    ),
                    const SizedBox(height: 20),
                    GlowButton(
                      icon: Icons.bluetooth_searching,
                      label: l.pairScan,
                      onTap: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => const PairingScreen(autoScan: true),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Ayrı sayfa olarak eşleştirme ("Başka bileklik eşleştir"). Sağ üstte
/// QR okuma. Bağlanınca kendini kapatır.
class PairingScreen extends StatefulWidget {
  const PairingScreen({super.key, this.autoScan = false});

  /// Açılır açılmaz aramayı başlatır (giriş ekranından gelince).
  final bool autoScan;

  @override
  State<PairingScreen> createState() => _PairingScreenState();
}

class _PairingScreenState extends State<PairingScreen> {
  final _view = GlobalKey<PairingViewState>();

  @override
  Widget build(BuildContext context) => CamScaffold(
    appBar: AppBar(
      actions: [
        IconButton(
          tooltip: context.l10n.pairQr,
          icon: const Icon(Icons.qr_code_scanner),
          onPressed: () => _view.currentState?.scanQr(),
        ),
        IconButton(
          tooltip: context.l10n.diagOpen,
          icon: const Icon(Icons.troubleshoot),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const DiagnosticsScreen()),
          ),
        ),
      ],
    ),
    body: SafeArea(
      top: false,
      child: PairingView(
        key: _view,
        autoScan: widget.autoScan,
        onConnected: () => Navigator.of(context).pop(),
      ),
    ),
  );
}

/// Bileklik arama, kamerayla QR okuma ya da QR'ın altındaki adresi elle
/// girerek eşleştirme.
class PairingView extends StatefulWidget {
  const PairingView({super.key, this.onConnected, this.autoScan = false});

  final VoidCallback? onConnected;

  /// Açılınca aramayı kendiliğinden başlatır.
  final bool autoScan;

  @override
  State<PairingView> createState() => PairingViewState();
}

class PairingViewState extends State<PairingView> {
  bool _searched = false;
  bool _connecting = false;

  @override
  void initState() {
    super.initState();
    if (widget.autoScan) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !DeviceScope.of(context).scanning) _scan();
      });
    }
  }

  Future<void> _scan() async {
    HapticFeedback.selectionClick();
    await DeviceScope.of(context).scan();
    if (mounted) setState(() => _searched = true);
  }

  Future<void> _connect(DiscoveredDevice d) async {
    final c = DeviceScope.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final l = context.l10n;
    setState(() => _connecting = true);
    await c.connectTo(d);
    if (!mounted) return;
    setState(() => _connecting = false);
    final problem = issueText(c);
    messenger.showSnackBar(SnackBar(content: Text(problem ?? l.pairConnected)));
    if (c.isConnected) {
      HapticFeedback.mediumImpact();
      widget.onConnected?.call();
    }
  }

  Future<void> _pairWithAddress() async {
    final address = await showCamDialog<String>(
      context: context,
      builder: (_) => const _AddressDialog(),
    );
    if (address == null || !mounted) return;
    await _connectAddress(address);
  }

  /// Kamerayla QR okuyup bulunan adrese bağlanır.
  Future<void> scanQr() => _scanQr();

  Future<void> _scanQr() async {
    final l = context.l10n;
    final result = await Navigator.of(context).push<QrScanResult<String>>(
      MaterialPageRoute(
        builder: (_) => QrScanScreen<String>(
          title: l.pairQr,
          hint: l.pairQrHint,
          parse: addressFromQr,
          invalidText: l.pairQrInvalid,
        ),
      ),
    );
    if (result == null || !mounted) return;
    final address = result.value;
    if (result.manual || address == null) {
      await _pairWithAddress();
    } else {
      await _connectAddress(address);
    }
  }

  /// QR'daki ya da elle girilen adresteki bilekliği aramada bulup bağlanır.
  Future<void> _connectAddress(String address) async {
    final c = DeviceScope.of(context);
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final found = c.found.isEmpty ? await c.scan() : c.found;
    if (!mounted) return;
    setState(() => _searched = true);
    if (scanProblemText(c.scanProblem) case final problem?) {
      messenger.showSnackBar(SnackBar(content: Text(problem)));
      return;
    }
    final match = found.where((d) => d.address == address).firstOrNull;
    if (match == null) {
      messenger.showSnackBar(SnackBar(content: Text(l.pairCodeNotFound)));
      return;
    }
    await _connect(match);
  }

  @override
  Widget build(BuildContext context) {
    final c = DeviceScope.of(context);
    final l = context.l10n;
    final colors = context.colors;
    final busy = c.scanning || _connecting;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Text(l.pairTitle, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(l.pairSubtitle, style: TextStyle(color: colors.muted)),
        const SizedBox(height: 24),
        Center(
          child: _Radar(
            active: c.scanning,
            count: _searched || c.scanning ? c.found.length : null,
          ),
        ),
        if (_searched || c.scanning) ...[
          const SizedBox(height: 8),
          Text(
            c.scanning
                ? l.pairSearchingTitle
                : l.pairFoundCount(c.found.length),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
        const SizedBox(height: 24),
        if (_searched && !c.scanning) ...[
          if (scanProblemText(c.scanProblem) case final problem?)
            Text(problem, style: TextStyle(color: colors.danger))
          else if (c.found.isEmpty)
            Text(l.pairNoneFound, style: TextStyle(color: colors.danger))
          else ...[
            Text(l.pairFound, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            for (final d in c.found)
              GlassCard(
                padding: EdgeInsets.zero,
                child: ListTile(
                  minTileHeight: 64,
                  leading: Icon(Icons.watch, color: colors.accent),
                  title: Text(d.name),
                  subtitle: Text(
                    '${ltr(d.address)} · ${l.pairSignal(ltr('${d.rssi} dBm'))}',
                    style: TextStyle(color: colors.muted),
                  ),
                  trailing: FilledButton.tonal(
                    onPressed: busy ? null : () => _connect(d),
                    child: Text(l.pairConnect),
                  ),
                ),
              ),
          ],
          const SizedBox(height: 16),
        ],
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: colors.surfaceHigh,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline, size: 20, color: colors.muted),
              const SizedBox(width: 10),
              Expanded(
                child: Text(l.pairNote, style: TextStyle(color: colors.muted)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        GlowButton(
          onTap: busy ? null : _scan,
          loading: c.scanning,
          icon: Icons.bluetooth_searching,
          label: c.scanning
              ? l.pairScanning
              : _searched
              ? l.pairScanAgain
              : l.pairScan,
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: busy ? null : _scanQr,
          icon: const Icon(Icons.qr_code_scanner),
          label: Text(l.pairQr),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
          ),
        ),
        const SizedBox(height: 4),
        TextButton.icon(
          onPressed: busy ? null : _pairWithAddress,
          icon: const Icon(Icons.qr_code_2),
          label: Text(l.pairCode),
          style: TextButton.styleFrom(minimumSize: const Size.fromHeight(48)),
        ),
      ],
    );
  }
}

/// Bileklik simgesi ve çevresinde halkalar; arama sürerken halkalar
/// dışa doğru yayılır. "Hareketi azalt" açıksa durağan kalır.
class _Radar extends StatefulWidget {
  const _Radar({required this.active, this.count});
  final bool active;

  /// Bulunan cihaz sayısı; verilirse ortada bileklik yerine sayı durur.
  final int? count;

  @override
  State<_Radar> createState() => _RadarState();
}

class _RadarState extends State<_Radar> with SingleTickerProviderStateMixin {
  late final _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(_Radar old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final still = MediaQuery.disableAnimationsOf(context);
    if (widget.active && !still) {
      if (!_anim.isAnimating) _anim.repeat();
    } else {
      _anim
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: 180,
        child: AnimatedBuilder(
          animation: _anim,
          builder: (context, child) => CustomPaint(
            painter: _RingsPainter(_anim.value, colors.accent),
            child: child,
          ),
          child: Center(
            child: Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                color: colors.glow,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: widget.count == null
                  ? Icon(Icons.watch, size: 40, color: colors.accent)
                  : Text(
                      '${widget.count}',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: colors.accent,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingsPainter extends CustomPainter {
  _RingsPainter(this.t, this.color);
  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final max = size.shortestSide / 2;
    for (var i = 0; i < 3; i++) {
      // Her halka bir öncekinin üçte bir adım gerisinden gelir.
      final p = (i / 3 + t) % 1.0;
      final r = 40 + (max - 40) * p;
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = color.withValues(alpha: 0.45 * (1 - p) + 0.05);
      canvas.drawCircle(c, r, paint);
    }
  }

  @override
  bool shouldRepaint(_RingsPainter old) => old.t != t || old.color != color;
}

class _AddressDialog extends StatefulWidget {
  const _AddressDialog();

  @override
  State<_AddressDialog> createState() => _AddressDialogState();
}

class _AddressDialogState extends State<_AddressDialog> {
  final _ctrl = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _submit() {
    final a = normalizeAddress(_ctrl.text);
    if (a == null) {
      setState(() => _error = context.l10n.pairCodeInvalid);
      return;
    }
    Navigator.of(context).pop(a);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.pairCode),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.pairCodeHint),
          const SizedBox(height: 16),
          TextField(
            controller: _ctrl,
            autofocus: true,
            // Adres her dilde soldan sağa yazılır.
            textDirection: TextDirection.ltr,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
              labelText: l.pairCodeLabel,
              hintText: 'A1:B2:C3:D4:E5:F6',
              errorText: _error,
              errorMaxLines: 2,
              border: const OutlineInputBorder(),
            ),
            onSubmitted: (_) => _submit(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(onPressed: _submit, child: Text(l.pairConnect)),
      ],
    );
  }
}

/// Şarj yuvasındaki bileklik, ince çizgi çizimi (kodla; resim yok).
/// Süs amaçlıdır, anlamı çevredeki metin verir.
class BandLineArt extends StatelessWidget {
  const BandLineArt({super.key, this.size = 200});
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _BandArtPainter(
          line: context.colors.text,
          accent: context.colors.accent,
        ),
      ),
    ),
  );
}

class _BandArtPainter extends CustomPainter {
  _BandArtPainter({required this.line, required this.accent});
  final Color line;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeJoin = StrokeJoin.round
      ..color = line.withValues(alpha: 0.85);
    // Yerde yumuşak parıltı.
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w / 2, w * 0.86),
        width: w * 0.8,
        height: w * 0.14,
      ),
      Paint()
        ..color = accent.withValues(alpha: 0.18)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 0.04),
    );
    // Şarj yuvası: yassı yuvarlak kutu.
    final dock = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.12, w * 0.62, w * 0.76, w * 0.2),
      Radius.circular(w * 0.06),
    );
    canvas.drawRRect(dock, stroke);
    canvas.drawLine(
      Offset(w * 0.16, w * 0.7),
      Offset(w * 0.84, w * 0.7),
      stroke..color = line.withValues(alpha: 0.4),
    );
    stroke.color = line.withValues(alpha: 0.85);
    // Bileklik kayışı: yuvanın üstünde duran halka (perspektifte elips).
    final band = Rect.fromCenter(
      center: Offset(w / 2, w * 0.42),
      width: w * 0.62,
      height: w * 0.46,
    );
    canvas.drawOval(band, stroke);
    canvas.drawOval(
      band.deflate(w * 0.05),
      stroke..color = line.withValues(alpha: 0.4),
    );
    stroke.color = line.withValues(alpha: 0.85);
    // Ekransız gövde (sensör modülü), kayışın önünde.
    final pod = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(w / 2, w * 0.62),
        width: w * 0.3,
        height: w * 0.12,
      ),
      Radius.circular(w * 0.05),
    );
    canvas.drawRRect(pod, Paint()..color = line.withValues(alpha: 0.08));
    canvas.drawRRect(pod, stroke);
    // Şarj ışığı.
    canvas.drawCircle(
      Offset(w / 2, w * 0.62),
      w * 0.012,
      Paint()..color = accent,
    );
    canvas.drawCircle(
      Offset(w / 2, w * 0.62),
      w * 0.03,
      Paint()
        ..color = accent.withValues(alpha: 0.5)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 0.02),
    );
  }

  @override
  bool shouldRepaint(_BandArtPainter old) =>
      old.line != line || old.accent != accent;
}
