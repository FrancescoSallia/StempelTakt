import '../team/team_forms.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../core/models.dart';
import '../../l10n/app_strings.dart';
import '../../state/providers.dart';
import '../common/entry_field.dart';
import '../common/widgets.dart';

/// Einrichtung und spätere Bearbeitung teilen ein Formular. Änderungen
/// bleiben bis zum Speichern lokal, damit Überspringen den alten Stand erhält.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key, this.setup = false});
  final bool setup;
  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  late final AppSettings initial;
  late final TextEditingController name, rate;
  final custom = TextEditingController();
  late RateType type;
  late AppCurrency currency;
  double? enteredRate;
  late List<ShiftCategory> categories;
  late final List<String> companies;
  final companyName = TextEditingController();
  bool duplicateCompany = false;

  /// Ein Name ist zugleich der Schlüssel für den Berichtsfilter.
  /// Deshalb verhindern wir auch Dubletten mit anderer Großschreibung.
  void addCompany() {
    final value = companyName.text.trim();
    if (value.isEmpty) return;
    setState(() {
      duplicateCompany = companies.any((name) => name.toLowerCase() == value.toLowerCase());
      if (!duplicateCompany) {
        companies.add(value);
        companyName.clear();
      }
    });
  }

  bool saving = false;
  bool duplicate = false;
  ShiftCategory? editing;
  final customFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    initial = ref.read(currentSettingsProvider);
    name = TextEditingController(text: initial.profile.name);
    currency = initial.profile.currency;
    enteredRate = initial.hourlyRate;
    rate = TextEditingController(
      text: formatNumber(
        initial.hourlyRate,
        initial.language,
        decimals: currency.decimals,
        grouping: false,
      ),
    );
    type = initial.profile.rateType;
    companies = [...initial.profile.companies];
    categories = [...initial.profile.categories];
  }

  @override
  void dispose() {
    companyName.dispose();
    name.dispose();
    rate.dispose();
    customFocus.dispose();
    custom.dispose();
    super.dispose();
  }

  /// Die Namen der Standardkategorien bleiben reserviert, auch wenn sie
  /// gerade ausgeblendet sind. So bleibt die Auswahl eindeutig.
  void saveCategory() {
    final s = ref.read(stringsProvider);
    final label = custom.text.trim();
    if (label.isEmpty) return;
    setState(() {
      duplicate = {
        ...ShiftCategory.values,
        ...categories,
      }.any((c) => c != editing && s.categoryLabel(c).toLowerCase() == label.toLowerCase());
      if (!duplicate) {
        final replacement = ShiftCategory.custom(label);
        final previous = editing;
        if (previous == null) {
          categories.add(replacement);
        } else {
          // Nur die Auswahl für neue Schichten ändert sich. Bereits erfasste
          // Schichten behalten ihren damaligen Namen im Bericht.
          categories[categories.indexOf(previous)] = replacement;
          editing = null;
        }
        custom.clear();
      }
    });
  }

  /// Beim Wechsel bleibt der Zahlenwert erhalten. Solange die Eingabe
  /// unverändert bleibt, stellt ein Wechsel zurück auch die ursprünglichen
  /// Nachkommastellen wieder her. Gespeichert wird der sichtbare Betrag.
  void changeCurrency(AppCurrency? selected) {
    if (selected == null || selected == currency) return;
    FocusScope.of(context).unfocus();
    setState(() {
      currency = selected;
      if (enteredRate != null) {
        rate.text = formatNumber(
          enteredRate!,
          initial.language,
          decimals: selected.decimals,
          grouping: false,
        );
      }
    });
  }

  String rateHint(AppStrings strings) {
    final digits = currency.decimals == 0 ? 1550 : 15 * currency.scale + currency.scale ~/ 2;
    final amount = formatCurrency(digits / currency.scale, strings.language, currency);
    return strings.rateExample(amount, digits);
  }

  Future<void> finish({bool skip = false}) async {
    if (saving) return;
    final amount = skip ? initial.hourlyRate : parseLocalizedDecimal(rate.text);
    if (amount == null) return;
    // Auch beim direkten Speichern die gerade eingegebene Schichtart übernehmen.
    if (!skip && custom.text.trim().isNotEmpty) {
      saveCategory();
      if (duplicate) return;
    }
    if (!skip && companyName.text.trim().isNotEmpty) {
      addCompany();
      if (duplicateCompany) return;
    }
    final profile = skip
        ? initial.profile
        : WorkProfile(
            name: name.text.trim(),
            rateType: type,
            currency: currency,
            companies: List.unmodifiable(companies),
            categories: List.unmodifiable(categories),
          );
    setState(() => saving = true);
    try {
      await ref
          .read(settingsActionsProvider)
          .saveProfile(profile.copyWith(setupPending: false), amount);
      if (mounted && !widget.setup) Navigator.pop(context);
    } catch (_) {
      if (!mounted) return;
      setState(() => saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(ref.read(stringsProvider).profileSaveFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.setup ? s.setupTitle : s.profileTitle),
        actions: [
          if (widget.setup)
            TextButton(
              key: const Key('setup-skip'),
              onPressed: saving ? null : () => finish(skip: true),
              child: Text(s.skip),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (widget.setup)
            Padding(padding: const EdgeInsets.only(bottom: 16), child: Text(s.setupHelp)),
          if (widget.setup) ...[
            const ModeSwitch(),
            SectionCard(title: s.navPunch, child: Text(s.sessionHelp)),
            const SizedBox(height: 12),
          ],
          SectionCard(
            title: s.profileDetails,
            subtitle: s.historyHelp,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EntryField(controller: name, label: s.profileName),
                const SizedBox(height: 16),
                DropdownButtonFormField<AppCurrency>(
                  key: const Key('profile-currency'),
                  initialValue: currency,
                  isExpanded: true,
                  menuMaxHeight: 360,
                  decoration: InputDecoration(labelText: s.currencyLabel),
                  items: [
                    for (final option in AppCurrency.values)
                      DropdownMenuItem(
                        value: option,
                        child: Text(
                          '${option.code} · ${s.currencyName(option)}',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: saving ? null : changeCurrency,
                ),
                if (currency != initial.profile.currency)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(s.currencyHelp, style: Theme.of(context).textTheme.bodySmall),
                  ),
                const SizedBox(height: 16),
                EntryField(
                  key: const Key('profile-rate'),
                  controller: rate,
                  label: '${s.profileRate} (${currency.code})',
                  currency: currency,
                  rateLanguage: s.language,
                  onChanged: (value) => setState(() => enteredRate = parseLocalizedDecimal(value)),
                  error: rate.text.isEmpty ? s.rateInvalid : null,
                ),
                const SizedBox(height: 6),
                Text(rateHint(s)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  children: [
                    for (final option in RateType.values)
                      ChoiceChip(
                        showCheckmark: false,
                        label: Text(s.rateTypeLabel(option)),
                        selected: type == option,
                        onSelected: (_) => setState(() => type = option),
                      ),
                  ],
                ),
                Text(s.rateTypeHelp),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: s.companyLabel,
            subtitle: s.companyHelp,
            child: Column(
              children: [
                for (final company in companies)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.business_outlined),
                    title: Text(company),
                    trailing: IconButton(
                      tooltip: s.removeCompany,
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: () => setState(() {
                        companies.remove(company);
                        duplicateCompany = false;
                      }),
                    ),
                  ),
                if (companies.isNotEmpty) const SizedBox(height: 12),
                EntryField(
                  controller: companyName,
                  label: s.companyLabel,
                  error: duplicateCompany ? s.duplicateCompany : null,
                  onChanged: (_) => setState(() => duplicateCompany = false),
                  onSubmitted: (_) => addCompany(),
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: addCompany,
                  icon: const Icon(Icons.add),
                  label: Text(s.addCompany),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: s.categoryTitle,
            subtitle: s.categoryHelp,
            child: Column(
              children: [
                for (final c in {...ShiftCategory.values, ...categories})
                  if (ShiftCategory.values.contains(c))
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(s.categoryLabel(c)),
                      value: categories.contains(c),
                      onChanged: categories.length == 1 && categories.contains(c)
                          ? null
                          : (v) => setState(() {
                              if (v == true) {
                                categories.add(c);
                              } else {
                                categories.remove(c);
                              }
                            }),
                    )
                  else
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(c.label),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: s.edit,
                            icon: const Icon(Icons.edit_outlined),
                            onPressed: () {
                              setState(() {
                                editing = c;
                                duplicate = false;
                                custom.text = c.label;
                              });
                              customFocus.requestFocus();
                            },
                          ),
                          IconButton(
                            tooltip: s.delete,
                            icon: const Icon(Icons.delete_outline),
                            onPressed: categories.length == 1
                                ? null
                                : () => setState(() {
                                    categories.remove(c);
                                    if (editing == c) {
                                      editing = null;
                                      custom.clear();
                                      duplicate = false;
                                    }
                                  }),
                          ),
                        ],
                      ),
                    ),
                EntryField(
                  controller: custom,
                  focusNode: customFocus,
                  label: editing == null ? s.newCategory : s.editorCategory,
                  error: duplicate ? s.duplicateCategory : null,
                  onChanged: (_) => setState(() => duplicate = false),
                  onSubmitted: (_) => saveCategory(),
                ),
                Wrap(
                  children: [
                    TextButton.icon(
                      onPressed: saveCategory,
                      icon: Icon(editing == null ? Icons.add : Icons.check),
                      label: Text(editing == null ? s.addCategory : s.save),
                    ),
                    if (editing != null)
                      TextButton(
                        onPressed: () => setState(() {
                          editing = null;
                          custom.clear();
                          duplicate = false;
                        }),
                        child: Text(s.cancel),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (widget.setup) ...[Text(s.overtimeHelp), const SizedBox(height: 16)],
          FilledButton(
            key: const Key('profile-save'),
            onPressed: saving || rate.text.isEmpty ? null : () => finish(),
            child: Text(s.save),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
