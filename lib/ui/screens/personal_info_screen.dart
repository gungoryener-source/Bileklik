import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../../data/connections.dart';
import '../../data/models.dart';
import '../../device/protocol/commands.dart';
import '../../l10n/l10n.dart';
import '../../state/account_actions.dart';
import '../../state/app_settings.dart';
import '../../state/device_controller.dart';
import '../app_shell.dart';
import '../format.dart';
import '../theme.dart';
import '../widgets/cam/cam.dart';
import '../widgets/choice_sheet.dart';
import 'body_screen.dart';
import 'email_account_screen.dart';
import 'portal_account_screen.dart';

/// Kişisel bilgiler: profil resmi, takma ad, doğum tarihi, cinsiyet, boy,
/// kilo, hesap, "Hesabı sil" ve "Çıkış yap".
///
/// Bilgiler telefonda saklanır (`AppSettings`), bileklik bağlı değilken de
/// girilebilir. Bağlıyken doğum tarihi (yaş olarak), cinsiyet, boy ve kilo
/// kişisel bilgi komutuyla (0x02) bilekliğe de yazılır; bileklik kalori ve
/// mesafeyi bunlarla hesaplar. Kilo elle giriş sayfasıyla (`addBodyEntry`)
/// girilir, böylece Vücut ekranındaki geçmişe de düşer.
class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  /// Testlerde galeri/kamera yerine sahte resim verir.
  @visibleForTesting
  static Future<Uint8List?> Function(ImageSource source)? photoPickerOverride;

  /// Testlerde çıkıştan sonra uygulamayı kapatmak yerine çağrılır.
  @visibleForTesting
  static Future<void> Function()? closeAppOverride;

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

/// Doğum tarihi seçicinin sınırları; bilekliğin kabul ettiği yaş aralığı.
const personalMinAge = 5;
const personalMaxAge = 120;

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  void _snack(String text) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));

  // ------------------------------------------------------------ resim

  Future<void> _changePhoto() async {
    final l = context.l10n;
    final settings = SettingsScope.of(context);
    final choice = await showChoiceSheet<String>(
      context: context,
      title: l.personalPhotoChange,
      current: '',
      options: [
        ('gallery', l.personalPhotoGallery),
        ('camera', l.personalPhotoCamera),
        if (settings.photo != null) ('remove', l.personalPhotoRemove),
      ],
    );
    if (choice == null || !mounted) return;
    if (choice == 'remove') {
      await settings.setPhoto(null);
      return;
    }
    final source = choice == 'camera'
        ? ImageSource.camera
        : ImageSource.gallery;
    try {
      final bytes = await (PersonalInfoScreen.photoPickerOverride ?? _pick)(
        source,
      );
      if (bytes == null) return;
      await settings.setPhoto(bytes);
    } catch (_) {
      // İzin verilmedi ya da kamera yok.
      if (mounted) _snack(l.personalPhotoFailed);
    }
  }

  static Future<Uint8List?> _pick(ImageSource source) async {
    // Küçük kare yeter: tercihlerde base64 olarak durur.
    final file = await ImagePicker().pickImage(
      source: source,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 85,
      preferredCameraDevice: CameraDevice.front,
    );
    return file?.readAsBytes();
  }

  // ------------------------------------------------------------ alanlar

  Future<void> _editNickname() async {
    final settings = SettingsScope.of(context);
    final v = await showCamSheet<String>(
      context: context,
      builder: (_) => _TextSheet(
        title: context.l10n.personalNickname,
        initial: settings.nickname ?? '',
        maxLength: 24,
      ),
    );
    if (v == null) return;
    await settings.setNickname(v);
  }

  Future<void> _editBirthDate() async {
    final settings = SettingsScope.of(context);
    final now = DateTime.now();
    final first = DateTime(now.year - personalMaxAge, now.month, now.day);
    final last = DateTime(now.year - personalMinAge, now.month, now.day);
    var initial = settings.birthDate ?? DateTime(now.year - 35, 1, 1);
    if (initial.isBefore(first)) initial = first;
    if (initial.isAfter(last)) initial = last;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: last,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      initialDatePickerMode: DatePickerMode.year,
    );
    if (picked == null) return;
    await settings.setBirthDate(picked);
    await _writeToDevice();
  }

  Future<void> _editSex() async {
    final l = context.l10n;
    final settings = SettingsScope.of(context);
    final v = await showChoiceSheet<Sex?>(
      context: context,
      title: l.personalSex,
      current: _sex(settings),
      options: [(Sex.female, l.profileFemale), (Sex.male, l.profileMale)],
    );
    if (v == null) return;
    await settings.setSex(v);
    await _writeToDevice();
  }

  Future<void> _editHeight() async {
    final settings = SettingsScope.of(context);
    final c = DeviceScope.of(context);
    final v = await showCamSheet<String>(
      context: context,
      builder: (_) => _TextSheet(
        title: context.l10n.profileHeight,
        initial: '${_height(settings, c) ?? ''}',
        suffix: context.l10n.profileUnitCm,
        number: true,
        validator: (text) {
          final n = int.tryParse(text);
          return n == null || n < 80 || n > 250
              ? context.l10n.profileRangeError(80, 250)
              : null;
        },
      ),
    );
    if (v == null) return;
    await settings.setHeight(int.parse(v));
    await _writeToDevice();
  }

  Future<void> _editWeight() async {
    await addBodyEntry(context);
  }

  /// Bileklik bağlıysa güncel bilgileri ona yazar. Bağlı değilse bir şey
  /// yapmaz: bilgiler telefonda durur.
  Future<void> _writeToDevice() async {
    if (!mounted) return;
    final ok = await writePersonalInfoToDevice(
      DeviceScope.of(context),
      SettingsScope.of(context),
    );
    if (mounted && !ok) _snack(context.l10n.personalDeviceSaveFailed);
  }

  // ------------------------------------------------------------ hesap

  void _openAccount() => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => const PortalAccountScreen()));

  Future<void> _signOut() async {
    final l = context.l10n;
    final settings = SettingsScope.of(context);
    final device = DeviceScope.of(context);
    final email = settings.accountEmail;
    if (email == null) {
      // E-posta yoksa çıkıştan sonra hesaba dönülemez; önce bağlansın.
      final link = await showCamDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l.signOutNeedsEmailTitle),
          content: Text(l.signOutNeedsEmailBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l.actionCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l.signOutLinkEmail),
            ),
          ],
        ),
      );
      if (link != true || !mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const EmailAccountScreen()),
      );
      return;
    }
    final ok = await showCamDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.signOutTitle),
        content: Text(l.signOutBody(email)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.personalSignOut),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    // Önce üstteki sayfalar kapanır; giriş ekranı (amblemli) ana sayfanın
    // yerine geçer.
    Navigator.of(context).popUntil((r) => r.isFirst);
    await signOut(settings: settings, device: device);
    // Android'de uygulama kapanır, telefonun ana ekranı gelir; yeniden
    // açılınca giriş ekranı karşılar. iOS uygulamanın kendini kapatmasına
    // izin vermez, tarayıcıda da kapanmaz: giriş ekranı hemen görünür.
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      await (PersonalInfoScreen.closeAppOverride ?? SystemNavigator.pop)();
    }
  }

  Future<void> _deleteAccount() async {
    final deleted = await showCamDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const DeleteAccountDialog(),
    );
    if (deleted != true || !mounted) return;
    Navigator.of(context).popUntil((r) => r.isFirst);
  }

  // ------------------------------------------------------------ görünüm

  static Sex? _sex(AppSettings s) => s.sex;

  static int? _height(AppSettings s, DeviceController c) =>
      s.heightCm ?? c.profile?.heightCm;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    // Kilo elle girilince satır güncellensin.
    listenable: DeviceScope.of(context).store,
    builder: (context, _) => _page(context),
  );

  Widget _page(BuildContext context) {
    final l = context.l10n;
    final c = DeviceScope.of(context);
    final settings = SettingsScope.of(context);
    final account = AccountScope.of(context);
    final colors = context.colors;

    final birth = settings.birthDate;
    final sex =
        settings.sex ??
        switch (c.profile?.isMale) {
          true => Sex.male,
          false => Sex.female,
          null => null,
        };
    final height = _height(settings, c);
    final weight =
        c.store.latest(MetricType.weight)?.value ??
        c.profile?.weightKg.toDouble();
    final hasPortal = account != null && settings.portalToken != null;

    return CamScaffold(
      appBar: AppBar(title: Text(l.personalInfoTitle)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          8,
          16,
          24 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          _PhotoCard(onTap: _changePhoto),
          const SizedBox(height: CamSpace.gap),
          _Group(
            children: [
              _InfoRow(
                label: l.personalNickname,
                value: settings.nickname,
                onTap: _editNickname,
              ),
              _InfoRow(
                label: l.personalBirthDate,
                value: birth == null ? null : longDate(birth),
                onTap: _editBirthDate,
              ),
              _InfoRow(
                label: l.personalSex,
                value: switch (sex) {
                  Sex.male => l.profileMale,
                  Sex.female => l.profileFemale,
                  null => null,
                },
                onTap: _editSex,
              ),
              _InfoRow(
                label: l.profileHeight,
                value: height == null ? null : l.personalHeightValue(height),
                onTap: _editHeight,
              ),
              _InfoRow(
                label: l.profileWeight,
                value: weight == null
                    ? null
                    : '${MetricType.weight.format(weight)} '
                          '${MetricType.weight.unit}',
                // Sayı ve birim Arapçada da "78.6 kg" sırasıyla okunur.
                ltrValue: true,
                onTap: _editWeight,
              ),
            ],
          ),
          const SizedBox(height: CamSpace.gap),
          _Group(
            children: [
              _InfoRow(
                label: l.emailRow,
                value: settings.accountEmail,
                ltrValue: true,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const EmailAccountScreen(),
                  ),
                ),
              ),
              _InfoRow(
                label: l.personalAccount,
                value: hasPortal
                    ? l.personalAccountPortal(
                        settings.patientId.substring(0, 8).toUpperCase(),
                      )
                    : l.personalAccountLocal,
                ltrValue: hasPortal,
                onTap: account == null ? null : _openAccount,
              ),
              _InfoRow(
                label: l.personalDelete,
                value: l.personalDeleteWarning,
                valueColor: colors.danger,
                onTap: _deleteAccount,
              ),
            ],
          ),
          const SizedBox(height: 32),
          GlowButton(
            label: l.personalSignOut,
            icon: Icons.logout,
            onTap: _signOut,
          ),
        ],
      ),
    );
  }
}

/// Profil resmi; yoksa takma adın ilk harfi, o da yoksa kişi simgesi.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, this.size = 72});

  final double size;

  @override
  Widget build(BuildContext context) {
    final settings = SettingsScope.of(context);
    final colors = context.colors;
    final photo = settings.photo;
    final name = settings.nickname;
    final Widget inner;
    if (photo != null) {
      inner = Image.memory(
        photo,
        width: size,
        height: size,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        // Bozuk kayıt ekranı bozmasın.
        errorBuilder: (_, _, _) => _fallbackIcon(colors),
      );
    } else if (name != null && name.isNotEmpty) {
      inner = Center(
        child: Text(
          String.fromCharCodes(name.runes.take(1)).toUpperCase(),
          style: TextStyle(
            fontSize: size * 0.42,
            fontWeight: FontWeight.w700,
            color: colors.accent,
          ),
        ),
      );
    } else {
      inner = _fallbackIcon(colors);
    }
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: colors.glow,
          shape: BoxShape.circle,
          border: Border.all(color: colors.glassBorder),
        ),
        child: inner,
      ),
    );
  }

  Widget _fallbackIcon(AppColors colors) =>
      Icon(Icons.person_outline, size: size * 0.55, color: colors.accent);
}

class _PhotoCard extends StatelessWidget {
  const _PhotoCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    return Pressable(
      semanticLabel: l.personalPhotoChange,
      pressedScale: 0.98,
      onTap: onTap,
      child: GlassCard(
        padding: CamSpace.heroPadding,
        radius: CamRadius.hero,
        child: Row(
          children: [
            const ProfileAvatar(),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.personalPhotoChange,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l.personalPhotoNote,
                    style: TextStyle(color: colors.muted, fontSize: 13),
                  ),
                ],
              ),
            ),
            Icon(Icons.photo_camera_outlined, color: colors.muted),
          ],
        ),
      ),
    );
  }
}

/// Aralarında ince çizgi olan satır kartı.
class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => GlassCard(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Column(
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0)
            Divider(
              height: 1,
              indent: 20,
              endIndent: 20,
              color: context.colors.grid,
            ),
          children[i],
        ],
      ],
    ),
  );
}

/// Solda etiket, sonda değer ve ok. Değer yoksa soluk "Ekle".
class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.onTap,
    this.valueColor,
    this.ltrValue = false,
  });

  final String label;
  final String? value;
  final VoidCallback? onTap;
  final Color? valueColor;

  /// Kimlik gibi değerler Arapçada da soldan sağa okunur.
  final bool ltrValue;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final empty = value == null;
    Widget text = Text(
      value ?? context.l10n.personalAdd,
      textAlign: TextAlign.end,
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: valueColor ?? (empty ? colors.muted : colors.text),
        fontWeight: empty ? FontWeight.w500 : FontWeight.w600,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
    if (ltrValue) {
      text = Directionality(textDirection: TextDirection.ltr, child: text);
    }
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 60),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 12, 12),
          child: Row(
            children: [
              Expanded(
                flex: 4,
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 6,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: text,
                ),
              ),
              SizedBox(
                width: 32,
                child: onTap == null
                    ? null
                    // Arapçada kendiliğinden aynalanır.
                    : Icon(Icons.chevron_right, color: colors.muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tek alanlı alt sayfa (takma ad, boy). "Kaydet" metni döner.
class _TextSheet extends StatefulWidget {
  const _TextSheet({
    required this.title,
    required this.initial,
    this.suffix,
    this.number = false,
    this.maxLength,
    this.validator,
  });

  final String title;
  final String initial;
  final String? suffix;
  final bool number;
  final int? maxLength;
  final String? Function(String text)? validator;

  @override
  State<_TextSheet> createState() => _TextSheetState();
}

class _TextSheetState extends State<_TextSheet> {
  final _form = GlobalKey<FormState>();
  late final _ctrl = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    Navigator.of(context).pop(_ctrl.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _ctrl,
              autofocus: true,
              maxLength: widget.maxLength,
              keyboardType: widget.number
                  ? TextInputType.number
                  : TextInputType.name,
              inputFormatters: widget.number
                  ? [FilteringTextInputFormatter.digitsOnly]
                  : null,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _save(),
              decoration: InputDecoration(
                labelText: widget.title,
                suffixText: widget.suffix,
                border: const OutlineInputBorder(),
              ),
              validator: (v) => widget.validator?.call(v?.trim() ?? ''),
            ),
            const SizedBox(height: 16),
            GlowButton(label: l.profileSave, onTap: _save),
          ],
        ),
      ),
    );
  }
}

/// "Hesabı sil" onayı: ne silineceği yazar, dilin onay sözcüğü (SİL,
/// DELETE, حذف, LÖSCHEN) yazılmadan düğme açılmaz. Silme bitince true
/// döner; portala ulaşılamazsa hiçbir şey silinmez ve hata yazılır.
class DeleteAccountDialog extends StatefulWidget {
  const DeleteAccountDialog({super.key});

  @override
  State<DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

/// Büyük/küçük harf ve Türkçe noktalı/noktasız i farkı gözetilmez.
String _fold(String s) => s
    .trim()
    .replaceAll('İ', 'i')
    .replaceAll('I', 'i')
    .replaceAll('ı', 'i')
    .toLowerCase()
    .replaceAll('i̇', 'i');

class _DeleteAccountDialogState extends State<DeleteAccountDialog> {
  final _ctrl = TextEditingController();
  bool _busy = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    final settings = SettingsScope.of(context);
    final device = DeviceScope.of(context);
    final connections = ConnectionScope.of(context);
    final community = CommunityScope.of(context);
    final portal = AccountScope.of(context);
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      await deleteAccount(
        settings: settings,
        device: device,
        connections: connections,
        community: community,
        portal: portal,
      );
    } on ConnectionUnavailable {
      if (mounted) {
        setState(() {
          _busy = false;
          _failed = true;
        });
      }
      return;
    }
    unawaited(HapticFeedback.mediumImpact());
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final word = l.deleteAccountWord;
    final ready = !_busy && _fold(_ctrl.text) == _fold(word);
    return AlertDialog(
      icon: Icon(Icons.warning_amber_rounded, color: colors.danger, size: 32),
      title: Text(l.deleteAccountTitle),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.deleteAccountBody),
          const SizedBox(height: 16),
          TextField(
            controller: _ctrl,
            enabled: !_busy,
            autocorrect: false,
            enableSuggestions: false,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
              labelText: l.deleteAccountType(word),
              border: const OutlineInputBorder(),
            ),
          ),
          if (_failed) ...[
            const SizedBox(height: 12),
            Text(l.deleteAccountFailed, style: TextStyle(color: colors.danger)),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context, false),
          child: Text(l.actionCancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: colors.danger,
            foregroundColor: colors.background,
            minimumSize: const Size(48, 48),
          ),
          onPressed: ready ? _delete : null,
          child: _busy
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: colors.background,
                  ),
                )
              : Text(l.deleteAccountButton),
        ),
      ],
    );
  }
}

/// Bileklik bağlıysa telefondaki kişisel bilgileri (yaş, cinsiyet, boy, son
/// kilo) 0x02 ile ona yazar. Bağlı değilse bir şey yapmaz. Yazılamadıysa
/// false döner; bilgiler telefonda yine durur.
Future<bool> writePersonalInfoToDevice(
  DeviceController c,
  AppSettings settings,
) async {
  final p = c.profile;
  if (!c.isConnected || p == null) return true;
  final birth = settings.birthDate;
  final weight = c.store.latest(MetricType.weight)?.value;
  await c.saveProfile(
    PersonalInfo(
      isMale: switch (settings.sex) {
        Sex.male => true,
        Sex.female => false,
        null => p.isMale,
      },
      age: birth == null
          ? p.age
          : ageOn(birth, DateTime.now()).clamp(personalMinAge, personalMaxAge),
      heightCm: settings.heightCm ?? p.heightCm,
      weightKg: (weight?.round() ?? p.weightKg).clamp(1, 250),
      stepLengthCm: p.stepLengthCm,
      mac: p.mac,
    ),
  );
  return c.error == null;
}
