import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../app_shell.dart';
import '../theme.dart';
import '../widgets/cam/cam.dart';
import 'language_screen.dart';

/// Uygulamanın giriş ekranı: Bileklik amblemi ve adı. İlk kurulumda,
/// hesap silinince ve çıkış yapılınca gelir.
///
/// Her yol önce dil seçimine, sonra hedefine gider:
/// - İlk kurulum: "Başla" (dil, sonra "Sizi tanıyalım") ya da "Hesabım var"
///   (dil, sonra e-postayla giriş).
/// - Çıkıştan sonra: "Giriş yap" (dil, sonra e-posta; aynı adres hazır
///   gelir) ya da "Yeni hesap aç" (dil, sonra onay).
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _open(BuildContext context, LanguageNext next) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => LanguageScreen(next: next)));

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final signedOut = SettingsScope.of(context).signedOutEmail;
    final text = Theme.of(context).textTheme;
    return CamScaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) => SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: ConstrainedBox(
              // Kısa ekranda kayar, uzun ekranda amblem ortada durur ve
              // düğmeler başparmağın eriştiği altta kalır.
              constraints: BoxConstraints(minHeight: box.maxHeight - 48),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 32),
                      const Center(child: BrandMark(size: 112)),
                      const SizedBox(height: 24),
                      Text(
                        l.appTitle,
                        textAlign: TextAlign.center,
                        style: text.headlineLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l.welcomeTagline,
                        textAlign: TextAlign.center,
                        style: text.bodyLarge?.copyWith(
                          color: context.colors.muted,
                        ),
                      ),
                      const SizedBox(height: 48),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (signedOut != null) ...[
                        GlassCard(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.logout, color: context.colors.accent),
                              const SizedBox(width: 12),
                              // Adres yön yalıtımıyla verilir; Arapçada nokta yerinde kalır.
                              Expanded(
                                child: Text(
                                  l.welcomeSignedOut('\u2068$signedOut\u2069'),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        GlowButton(
                          label: l.emailLoginButton,
                          icon: Icons.mail_outline,
                          onTap: () => _open(context, LanguageNext.signIn),
                        ),
                        const SizedBox(height: 8),
                        TextButton(
                          style: TextButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                          ),
                          onPressed: () =>
                              _open(context, LanguageNext.newAccount),
                          child: Text(
                            l.newAccountConfirm,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ] else ...[
                        GlowButton(
                          label: l.welcomeStart,
                          onTap: () => _open(context, LanguageNext.start),
                        ),
                        const SizedBox(height: 8),
                        TextButton(
                          style: TextButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                          ),
                          onPressed: () => _open(context, LanguageNext.signIn),
                          child: Text(
                            l.emailLoginLink,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
