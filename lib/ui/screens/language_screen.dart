import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../state/account_actions.dart';
import '../app_shell.dart';
import '../theme.dart';
import '../widgets/cam/cam.dart';
import 'email_account_screen.dart';

/// İlk açılışta dil seçiminden sonra nereye gidilir (bkz. `WelcomeScreen`).
enum LanguageNext {
  /// İlk kurulum: dil kaydedilir, "Sizi tanıyalım" gelir.
  start,

  /// E-postayla giriş: dil uygulanır, sonra e-posta ekranı gelir; giriş
  /// bitince dil kaydedilir ve uygulama açılır.
  signIn,

  /// Çıkıştan sonra yeni hesap: onay, sonra önceki hesabın telefondaki
  /// verileri silinir.
  newAccount,
}

/// Dil seçimi. İlk açılışta giriş ekranından (`WelcomeScreen`) açılır;
/// sonra Profil'den.
///
/// Seçim hemen önizlenir (Arapça seçilince ekran sağdan sola döner) ama
/// "Devam" ile kaydedilir.
class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key, this.next});

  /// İlk açılışta seçimden sonraki adım; null ise Profil'den açılmıştır.
  final LanguageNext? next;

  bool get firstRun => next != null;

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

/// Telefonun dilini izleyen seçeneğin değeri.
const _system = 'system';

class _LanguageScreenState extends State<LanguageScreen> {
  String? _selected;
  bool _busy = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_selected != null) return;
    final settings = SettingsScope.of(context);
    if (widget.firstRun) {
      // İlk açılışta daha önce seçilen dil (çıkıştan sonra), yoksa
      // telefonun dili (destekleniyorsa) seçili gelir.
      final device = Localizations.localeOf(context).languageCode;
      _selected =
          settings.language ??
          (supportedLanguages.contains(device) ? device : 'en');
    } else {
      _selected = settings.language ?? _system;
    }
  }

  String? get _code => _selected == _system ? null : _selected;

  Future<void> _done() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      switch (widget.next) {
        case null:
          await SettingsScope.of(context).setLanguage(_code);
          if (mounted) Navigator.of(context).pop();
        case LanguageNext.start:
          await _enter();
        case LanguageNext.signIn:
          await _signIn();
        case LanguageNext.newAccount:
          await _newAccount();
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Dil kaydedilir ve uygulamaya girilir: giriş ekranı ana sayfanın (ya da
  /// "Sizi tanıyalım"ın) yerine geçer, üstündeki sayfalar kapanır.
  Future<void> _enter() async {
    final settings = SettingsScope.of(context);
    final device = DeviceScope.of(context);
    Navigator.of(context).popUntil((r) => r.isFirst);
    await settings.setLanguage(_code);
    // Aynı hesaba girildiyse eşleştirilmiş bilekliğe yeniden bağlanılır;
    // ilk kurulumda eşleşme yoktur, bir şey olmaz. Tarayıcı demosunda
    // eşleştirme yok, sahte bileklik açılıştaki gibi doğrudan bağlanır.
    unawaited(kIsWeb ? device.connect() : device.start());
  }

  /// Çıkıştan sonra yeni hesap; önceki hesaba sessizce dönülmez.
  Future<void> _newAccount() async {
    final settings = SettingsScope.of(context);
    final previous = settings.signedOutEmail;
    if (previous != null) {
      final device = DeviceScope.of(context);
      final connections = ConnectionScope.of(context);
      final community = CommunityScope.of(context);
      if (!await _confirmNewAccount(previous) || !mounted) return;
      await startNewAccount(
        settings: settings,
        device: device,
        connections: connections,
        community: community,
      );
      if (!mounted) return;
    }
    await _enter();
  }

  Future<bool> _confirmNewAccount(String email) async {
    final l = context.l10n;
    final ok = await showCamDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.newAccountTitle),
        content: Text(l.newAccountBody(email)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.newAccountConfirm),
          ),
        ],
      ),
    );
    return ok == true;
  }

  /// Önce dil, sonra e-postayla giriş (yeni telefonda ya da çıkıştan sonra).
  /// Seçilen dil e-posta ekranı da o dilde açılsın diye hemen uygulanır;
  /// seçim yapılmış sayılması girişle olur. Başarılıysa uygulama açılır.
  Future<void> _signIn() async {
    final settings = SettingsScope.of(context);
    final device = DeviceScope.of(context);
    await settings.setLanguage(_code, choose: false);
    if (!mounted) return;
    final ok = await Navigator.of(
      context,
    ).push<bool>(MaterialPageRoute(builder: (_) => const EmailLoginScreen()));
    if (ok != true || !mounted) return;
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final same = await finishSignIn(settings: settings, device: device);
    messenger.showSnackBar(
      SnackBar(
        content: Text(same ? l.emailLoginDone : l.emailLoginOtherAccount),
      ),
    );
    if (!mounted) return;
    await _enter();
  }

  @override
  Widget build(BuildContext context) {
    final preview = _code == null
        ? Localizations.localeOf(context)
        : Locale(_code!);
    return Localizations.override(
      context: context,
      locale: preview,
      child: Builder(builder: _page),
    );
  }

  Widget _page(BuildContext context) {
    final l = context.l10n;
    final options = [if (!widget.firstRun) _system, ...supportedLanguages];
    return CamScaffold(
      appBar: AppBar(title: widget.firstRun ? null : Text(l.languageTitle)),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            if (widget.firstRun) ...[
              Icon(Icons.translate, size: 40, color: context.colors.accent),
              const SizedBox(height: 16),
              Text(
                l.languagePickTitle,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                l.languagePickHint,
                style: TextStyle(color: context.colors.muted),
              ),
              const SizedBox(height: 24),
            ],
            RadioGroup<String>(
              groupValue: _selected,
              onChanged: (v) => setState(() => _selected = v),
              child: Column(
                children: [
                  for (final code in options)
                    RadioListTile<String>(
                      value: code,
                      title: Text(
                        code == _system ? l.languageSystem : languageName(code),
                      ),
                      // Dil adı kendi yazı yönüyle okunur.
                      subtitle: code == _system || code == 'en'
                          ? null
                          : Text(_englishName(code)),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Çift dokunma iki kez ilerlemesin diye sürerken tepki vermez.
            GlowButton(onTap: _busy ? null : _done, label: l.continueButton),
          ],
        ),
      ),
    );
  }
}

/// Dilin İngilizce adı; dilini bilmeyen biri de seçeneği tanısın.
String _englishName(String code) => switch (code) {
  'tr' => 'Turkish',
  'en' => 'English',
  'ar' => 'Arabic',
  'de' => 'German',
  _ => code,
};
