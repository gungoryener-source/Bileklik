import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/connections.dart';
import '../../data/email_account.dart';
import '../../l10n/l10n.dart';
import '../app_shell.dart';
import '../theme.dart';
import '../widgets/cam/cam.dart';

/// E-postayla kayıt: adres yazılır, gelen 6 haneli kodla doğrulanır.
/// Bağlıysa adres, "Adresi değiştir" ve "E-postayı kaldır" görünür.
class EmailAccountScreen extends StatefulWidget {
  const EmailAccountScreen({super.key});

  @override
  State<EmailAccountScreen> createState() => _EmailAccountScreenState();
}

class _EmailAccountScreenState extends State<EmailAccountScreen> {
  /// Bağlı adres varken yenisini girmeye geçildi mi.
  bool _changing = false;
  bool _busy = false;

  Future<void> _remove() async {
    final l = context.l10n;
    final service = EmailAccountScope.of(context);
    final ok = await showCamDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.emailRemoveTitle),
        content: Text(l.emailRemoveBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.emailRemove),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _busy = true);
    try {
      await service.unlink();
    } on ConnectionUnavailable {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l.emailOffline)));
      }
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final settings = SettingsScope.of(context);
    final service = EmailAccountScope.of(context);
    final linked = settings.accountEmail;
    return CamScaffold(
      appBar: AppBar(title: Text(l.emailTitle)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          8,
          16,
          24 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          if (linked != null && !_changing) ...[
            GlassCard(
              padding: CamSpace.heroPadding,
              radius: CamRadius.hero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.emailLinked, style: TextStyle(color: colors.muted)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.mark_email_read_outlined,
                        color: colors.accent,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Directionality(
                          textDirection: TextDirection.ltr,
                          child: Text(
                            linked,
                            textAlign:
                                Directionality.of(context) == TextDirection.rtl
                                ? TextAlign.right
                                : TextAlign.left,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l.emailVerifiedBadge,
                    style: TextStyle(
                      color: colors.online,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l.emailLinkedInfo,
                    style: TextStyle(color: colors.muted),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            GlowButton(
              label: l.emailChangeAddress,
              icon: Icons.edit_outlined,
              onTap: _busy ? null : () => setState(() => _changing = true),
            ),
            const SizedBox(height: 12),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: colors.danger,
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: _busy ? null : _remove,
              child: Text(l.emailRemove),
            ),
          ] else ...[
            Text(l.emailIntro, style: TextStyle(color: colors.muted)),
            const SizedBox(height: 20),
            EmailCodeFlow(
              demoCode: () => service.demoCode,
              actionLabel: l.emailVerify,
              sentText: l.emailCodeSent,
              initialEmail: _changing ? null : linked,
              requestCode: (email) =>
                  service.requestLink(email, lang: l.localeName),
              verify: (email, code) async =>
                  await service.confirmLink(code) != null,
              onDone: () {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(l.emailDone)));
                setState(() => _changing = false);
              },
            ),
          ],
        ],
      ),
    );
  }
}

/// Başka telefonda hesaba e-postayla giriş. Başarılıysa true ile kapanır.
class EmailLoginScreen extends StatelessWidget {
  const EmailLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final service = EmailAccountScope.of(context);
    return CamScaffold(
      appBar: AppBar(title: Text(l.emailLoginTitle)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          8,
          16,
          24 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          Text(
            l.emailLoginIntro,
            style: TextStyle(color: context.colors.muted),
          ),
          const SizedBox(height: 20),
          EmailCodeFlow(
            demoCode: () => service.demoCode,
            actionLabel: l.emailLoginButton,
            sentText: l.emailLoginSent,
            // Çıkış yapıldıysa aynı hesabın adresi hazır gelir.
            initialEmail: SettingsScope.of(context).signedOutEmail,
            requestCode: (email) =>
                service.requestLogin(email, lang: l.localeName),
            verify: service.login,
            onDone: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
  }
}

/// İki adım: adres ve "Kod gönder", sonra kod ve [actionLabel]. Hatalar
/// alanın altında yazar.
class EmailCodeFlow extends StatefulWidget {
  const EmailCodeFlow({
    super.key,
    required this.actionLabel,
    required this.sentText,
    required this.requestCode,
    required this.verify,
    required this.onDone,
    this.initialEmail,
    this.demoCode,
  });

  final String actionLabel;
  final String Function(String email) sentText;
  final Future<void> Function(String email) requestCode;
  final Future<bool> Function(String email, String code) verify;
  final VoidCallback onDone;
  final String? initialEmail;

  /// Kod gönderildikten sonra okunur (portal yanıtta söyleyebilir).
  final String? Function()? demoCode;

  @override
  State<EmailCodeFlow> createState() => _EmailCodeFlowState();
}

class _EmailCodeFlowState extends State<EmailCodeFlow> {
  late final _email = TextEditingController(text: widget.initialEmail ?? '');
  final _code = TextEditingController();
  String? _sentTo;
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    _code.dispose();
    super.dispose();
  }

  String _messageFor(Object e) {
    final l = context.l10n;
    return switch (e) {
      EmailInvalid() => l.emailInvalid,
      EmailInUse() => l.emailInUse,
      EmailTooSoon() => l.emailTooSoon,
      _ => l.emailOffline,
    };
  }

  Future<void> _send() async {
    final email = _email.text.trim();
    if (!isValidEmail(email)) {
      setState(() => _error = context.l10n.emailInvalid);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.requestCode(email);
      if (!mounted) return;
      setState(() {
        _sentTo = email;
        _code.clear();
      });
    } on Exception catch (e) {
      if (mounted) setState(() => _error = _messageFor(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _verify() async {
    final to = _sentTo;
    if (to == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final ok = await widget.verify(to, _code.text.trim());
      if (!mounted) return;
      if (ok) {
        HapticFeedback.lightImpact();
        widget.onDone();
        return;
      }
      setState(() => _error = context.l10n.emailWrongCode);
    } on Exception catch (e) {
      if (mounted) setState(() => _error = _messageFor(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final sentTo = _sentTo;
    final error = _error;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (sentTo == null) ...[
          TextField(
            controller: _email,
            enabled: !_busy,
            autofocus: widget.initialEmail == null,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            enableSuggestions: false,
            autofillHints: const [AutofillHints.email],
            textInputAction: TextInputAction.send,
            textDirection: TextDirection.ltr,
            onSubmitted: (_) => _send(),
            decoration: InputDecoration(
              labelText: l.emailField,
              border: const OutlineInputBorder(),
            ),
          ),
          if (error != null) _Error(error),
          const SizedBox(height: 16),
          GlowButton(
            label: l.emailSend,
            icon: Icons.send_outlined,
            loading: _busy,
            onTap: _busy ? null : _send,
          ),
        ] else ...[
          GlassCard(
            child: Row(
              children: [
                Icon(Icons.mark_email_unread_outlined, color: colors.accent),
                const SizedBox(width: 12),
                Expanded(child: Text(widget.sentText(sentTo))),
              ],
            ),
          ),
          if (widget.demoCode?.call() case final code?) ...[
            const SizedBox(height: 8),
            Text(
              l.emailDemoHint(code),
              style: TextStyle(color: colors.muted, fontSize: 13),
            ),
          ],
          const SizedBox(height: 16),
          TextField(
            controller: _code,
            enabled: !_busy,
            autofocus: true,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.oneTimeCode],
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(6),
            ],
            textDirection: TextDirection.ltr,
            style: const TextStyle(
              fontSize: 24,
              letterSpacing: 8,
              fontWeight: FontWeight.w700,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _code.text.length == 6 ? _verify() : null,
            decoration: InputDecoration(
              labelText: l.emailCodeField,
              border: const OutlineInputBorder(),
            ),
          ),
          if (error != null) _Error(error),
          const SizedBox(height: 16),
          GlowButton(
            label: widget.actionLabel,
            loading: _busy,
            onTap: _busy || _code.text.length != 6 ? null : _verify,
          ),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              TextButton(
                style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                onPressed: _busy ? null : _send,
                child: Text(l.emailResend),
              ),
              TextButton(
                style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                onPressed: _busy
                    ? null
                    : () => setState(() {
                        _sentTo = null;
                        _error = null;
                      }),
                child: Text(l.emailChangeAddress),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _Error extends StatelessWidget {
  const _Error(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(top: 8, start: 4),
    child: Text(text, style: TextStyle(color: context.colors.danger)),
  );
}
