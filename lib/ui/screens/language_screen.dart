import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../state/account_actions.dart';
import '../app_shell.dart';
import '../theme.dart';
import '../widgets/cam/cam.dart';
import 'email_account_screen.dart';

/// Dil seçimi. İlk açılışta tam ekran gelir; sonra Profil'den açılır.
///
/// Seçim hemen önizlenir (Arapça seçilince ekran sağdan sola döner) ama
/// "Devam" ile kaydedilir.
class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key, this.firstRun = false});

  /// İlk açılış mı; değilse ekranın geri düğmesi olur.
  final bool firstRun;

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

/// Telefonun dilini izleyen seçeneğin değeri.
const _system = 'system';

class _LanguageScreenState extends State<LanguageScreen> {
  String? _selected;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_selected != null) return;
    final settings = SettingsScope.of(context);
    if (widget.firstRun) {
      // İlk açılışta telefonun dili (destekleniyorsa) seçili gelir.
      final device = Localizations.localeOf(context).languageCode;
      _selected = supportedLanguages.contains(device) ? device : 'en';
    } else {
      _selected = settings.language ?? _system;
    }
  }

  String? get _code => _selected == _system ? null : _selected;

  Future<void> _done() async {
    final settings = SettingsScope.of(context);
    final device = DeviceScope.of(context);
    final previous = widget.firstRun ? settings.signedOutEmail : null;
    if (previous != null) {
      // Çıkış yapıldı ve giriş yapılmadan devam ediliyor: yeni hesap.
      // Önceki hesaba sessizce dönülmez.
      final connections = ConnectionScope.of(context);
      final community = CommunityScope.of(context);
      if (!await _confirmNewAccount(previous) || !mounted) return;
      await startNewAccount(
        settings: settings,
        device: device,
        connections: connections,
        community: community,
      );
    }
    await settings.setLanguage(_code);
    if (widget.firstRun) {
      // Aynı hesaba girildiyse eşleştirilmiş bilekliğe yeniden bağlanılır;
      // ilk kurulumda eşleşme yoktur, bir şey olmaz. Tarayıcı demosunda
      // eşleştirme yok, sahte bileklik açılıştaki gibi doğrudan bağlanır.
      unawaited(kIsWeb ? device.connect() : device.start());
      return;
    }
    if (!mounted) return;
    Navigator.of(context).pop();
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

  /// E-postayla giriş (yeni telefonda ya da çıkıştan sonra); başarılıysa
  /// seçilen dil kaydedilir ve uygulama açılır.
  Future<void> _login() async {
    final settings = SettingsScope.of(context);
    final device = DeviceScope.of(context);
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
    await _done();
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
    final signedOut = SettingsScope.of(context).signedOutEmail;
    return CamScaffold(
      appBar: widget.firstRun ? null : AppBar(title: Text(l.languageTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
          children: [
            if (widget.firstRun && signedOut != null) ...[
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.logout, color: context.colors.accent),
                        const SizedBox(width: 12),
                        Expanded(child: Text(l.signedOutNote(signedOut))),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Aynı hesaba dönüş, dil listesinin altına kaydırmadan
                    // da bulunsun.
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(48, 48),
                        ),
                        onPressed: _login,
                        icon: const Icon(Icons.mail_outline),
                        label: Text(l.emailLoginButton),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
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
            GlowButton(onTap: _done, label: l.continueButton),
            if (widget.firstRun) ...[
              const SizedBox(height: 8),
              TextButton(
                style: TextButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: _login,
                child: Text(l.emailLoginLink, textAlign: TextAlign.center),
              ),
            ],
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
