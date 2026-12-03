import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/l10n.dart';
import '../../state/app_settings.dart';
import '../app_shell.dart';
import '../format.dart';
import '../theme.dart';
import '../widgets/cam/cam.dart';
import 'body_screen.dart';
import 'personal_info_screen.dart';

/// İlk açılışta dil seçiminden sonra gelen "Sizi tanıyalım" sayfası: takma
/// ad, doğum tarihi, cinsiyet, boy ve kilo.
///
/// Hepsi isteğe bağlıdır; "Şimdi değil" ile geçilir. Girilenler Kişisel
/// bilgiler ekranıyla aynı yere yazılır (`AppSettings`; kilo `saveBodyEntry`
/// ile Vücut geçmişine). Kaydedince ya da geçince bir daha sorulmaz
/// (`AppSettings.profileAsked`); sonradan Profil > Kişisel bilgiler'den
/// değişir.
class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

const _minHeight = 80;
const _maxHeight = 250;
const _minWeight = 20.0;
const _maxWeight = 300.0;

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _height = TextEditingController();
  final _weight = TextEditingController();
  DateTime? _birth;
  Sex? _sex;
  bool _busy = false;
  bool _filled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_filled) return;
    _filled = true;
    // Önceden girilmiş bilgi varsa (ör. aynı telefonda yeniden kurulum)
    // alanlar dolu gelir.
    final s = SettingsScope.of(context);
    _name.text = s.nickname ?? '';
    _height.text = s.heightCm?.toString() ?? '';
    _birth = s.birthDate;
    _sex = s.sex;
  }

  @override
  void dispose() {
    _name.dispose();
    _height.dispose();
    _weight.dispose();
    super.dispose();
  }

  Future<void> _pickBirth() async {
    FocusScope.of(context).unfocus();
    final now = DateTime.now();
    final first = DateTime(now.year - personalMaxAge, now.month, now.day);
    final last = DateTime(now.year - personalMinAge, now.month, now.day);
    var initial = _birth ?? DateTime(now.year - 35, 1, 1);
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
    if (picked == null || !mounted) return;
    setState(() => _birth = picked);
  }

  String? _heightError(String? v) {
    final text = v?.trim() ?? '';
    if (text.isEmpty) return null;
    final n = int.tryParse(text);
    return n == null || n < _minHeight || n > _maxHeight
        ? context.l10n.profileRangeError(_minHeight, _maxHeight)
        : null;
  }

  String? _weightError(String? v) {
    final text = v?.trim() ?? '';
    if (text.isEmpty) return null;
    final n = parseDecimal(text);
    return n == null || n < _minWeight || n > _maxWeight
        ? context.l10n.bodyRangeError(
            _minWeight.round().toString(),
            _maxWeight.round().toString(),
          )
        : null;
  }

  Future<void> _save() async {
    if (_busy || !_form.currentState!.validate()) return;
    final settings = SettingsScope.of(context);
    final device = DeviceScope.of(context);
    setState(() => _busy = true);
    final name = _name.text.trim();
    if (name.isNotEmpty) await settings.setNickname(name);
    if (_birth case final b?) await settings.setBirthDate(b);
    if (_sex case final s?) await settings.setSex(s);
    final height = int.tryParse(_height.text.trim());
    if (height != null) await settings.setHeight(height);
    final weight = parseDecimal(_weight.text.trim());
    if (weight != null) {
      await saveBodyEntry(
        device,
        settings,
        BodyInput(
          time: DateTime.now(),
          weightKg: (weight * 10).round() / 10,
          heightCm: height ?? settings.heightCm,
        ),
      );
    }
    // Tarayıcı demosunda sahte bileklik bağlıdır; telefonda ilk kurulumda
    // henüz eşleşme yoktur, bir şey yazılmaz.
    await writePersonalInfoToDevice(device, settings);
    unawaited(HapticFeedback.lightImpact());
    await settings.setProfileAsked();
  }

  Future<void> _skip() => SettingsScope.of(context).setProfileAsked();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final numbers = [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,٠-٩٫]'))];
    return CamScaffold(
      body: SafeArea(
        child: Form(
          key: _form,
          // Tüm alanlar her zaman kurulu kalsın (ListView ekran dışındakini
          // kurmaz, Form da onları doğrulayamaz).
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(
                  Icons.person_outline_rounded,
                  size: 40,
                  color: colors.accent,
                ),
                const SizedBox(height: 16),
                Text(
                  l.setupTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(l.setupHint, style: TextStyle(color: colors.muted)),
                const SizedBox(height: 24),
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: _name,
                        maxLength: 24,
                        keyboardType: TextInputType.name,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: l.personalNickname,
                          counterText: '',
                        ),
                      ),
                      const SizedBox(height: 16),
                      _FieldLabel(l.personalBirthDate),
                      const SizedBox(height: 8),
                      _DateButton(
                        value: _birth == null ? null : longDate(_birth!),
                        placeholder: l.setupChooseDate,
                        onTap: _pickBirth,
                      ),
                      const SizedBox(height: 16),
                      _FieldLabel(l.personalSex),
                      const SizedBox(height: 8),
                      SegmentedButton<Sex>(
                        segments: [
                          ButtonSegment(
                            value: Sex.female,
                            label: Text(l.profileFemale),
                          ),
                          ButtonSegment(
                            value: Sex.male,
                            label: Text(l.profileMale),
                          ),
                        ],
                        selected: {?_sex},
                        emptySelectionAllowed: true,
                        showSelectedIcon: false,
                        style: SegmentedButton.styleFrom(
                          minimumSize: const Size(48, 48),
                        ),
                        onSelectionChanged: (s) =>
                            setState(() => _sex = s.isEmpty ? null : s.first),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _height,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              textInputAction: TextInputAction.next,
                              decoration: InputDecoration(
                                labelText: l.profileHeight,
                                suffixText: l.profileUnitCm,
                                errorMaxLines: 3,
                              ),
                              validator: _heightError,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: _weight,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              inputFormatters: numbers,
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) => _save(),
                              decoration: InputDecoration(
                                labelText: l.profileWeight,
                                suffixText: 'kg',
                                errorMaxLines: 3,
                              ),
                              validator: _weightError,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l.setupLaterNote,
                  style: TextStyle(color: colors.muted, fontSize: 13),
                ),
                const SizedBox(height: 24),
                GlowButton(label: l.setupSave, loading: _busy, onTap: _save),
                const SizedBox(height: 8),
                TextButton(
                  style: TextButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: _busy ? null : _skip,
                  child: Text(l.setupSkip),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: TextStyle(
      color: context.colors.muted,
      fontSize: 13,
      fontWeight: FontWeight.w600,
    ),
  );
}

/// Doğum tarihi düğmesi: seçilmemişse soluk "Tarih seç".
class _DateButton extends StatelessWidget {
  const _DateButton({
    required this.value,
    required this.placeholder,
    required this.onTap,
  });

  final String? value;
  final String placeholder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final empty = value == null;
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        alignment: AlignmentDirectional.centerStart,
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 12, 12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              value ?? placeholder,
              style: TextStyle(
                color: empty ? colors.muted : colors.text,
                fontWeight: empty ? FontWeight.w500 : FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          Icon(Icons.calendar_today_outlined, size: 20, color: colors.muted),
        ],
      ),
    );
  }
}
