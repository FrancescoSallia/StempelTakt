/// Kleine, mehrfach genutzte Widgets.
library;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_theme.dart';
import '../../core/formatters.dart';
import '../../core/models.dart';
import '../../core/time_calculator.dart';
import '../../state/providers.dart';

/// Logo aus `assets/images/` (vollständig oder nur das Symbol).
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.height = 36, this.markOnly = false});

  final double height;
  final bool markOnly;

  @override
  Widget build(BuildContext context) => Image.asset(
        markOnly ? 'assets/images/logo_mark.png' : 'assets/images/logo_full.png',
        height: height,
        fit: BoxFit.contain,
        semanticLabel: 'StempelTakt',
      );
}

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: BrandLogo(height: 72)),
      );
}

class ErrorView extends ConsumerWidget {
  const ErrorView({super.key, required this.error});
  final Object error;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            '${s.errorGeneric}\n\n$error',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

/// Weiße Karte mit Titel.
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.navy,
                              ),
                        ),
                        if (subtitle != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              subtitle!,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.muted),
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (trailing != null) trailing!,
                ],
              ),
              const SizedBox(height: 14),
              child,
            ],
          ),
        ),
      );
}

/// Kennzahl (Beschriftung + Wert).
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: emphasized ? AppColors.navy : AppColors.background,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: emphasized ? AppColors.navy : AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: emphasized ? Colors.white70 : AppColors.muted,
              ),
            ),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: emphasized ? Colors.white : AppColors.navy,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ],
        ),
      );
}

/// Auswahl der Schichtart.
class CategoryChips extends ConsumerWidget {
  const CategoryChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final ShiftCategory selected;
  final ValueChanged<ShiftCategory> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final c in {...ref.watch(currentSettingsProvider).profile.categories, selected})
          ChoiceChip(
            label: Text(s.categoryLabel(c)),
            selected: c == selected,
            selectedColor: AppColors.navy,
            labelStyle: TextStyle(
              color: c == selected ? Colors.white : AppColors.text,
              fontWeight: FontWeight.w600,
            ),
            checkmarkColor: Colors.white,
            onSelected: (_) => onSelected(c),
          ),
      ],
    );
  }
}

/// Eine Schicht in einer Liste (Datum, Zeit, Dauer, Verdienst, Menü).
class ShiftTile extends ConsumerWidget {
  const ShiftTile({super.key, required this.shift, this.onEdit, this.onDelete});

  final ShiftEntry shift;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final settings = ref.watch(currentSettingsProvider);
    final calc = calculateEntry(shift, settings.rounding);
    final lang = settings.language;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onEdit,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 4, 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.formatDate(shift.start),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    if (shift.company.isNotEmpty)
                      Text(shift.company,
                          style:
                              const TextStyle(color: AppColors.navy, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(
                      '${formatTimeHm(shift.start)} – ${formatTimeHm(shift.end)}  ·  ${s.categoryLabel(shift.category)}',
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${formatHoursDecimal(calc.roundedHours, lang)}  ·  ${formatCurrency(calc.earnings, lang, shift.pay.currency)}  ·  ${s.sourceLabel(shift.source)}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.navy,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if(shift.breakSeconds>0) Text('${s.pause} · ${formatElapsed(Duration(seconds:shift.breakSeconds))}'),
                    if (shift.recordedOvertime > 0)
                      Text('${s.overtimeLabel}: ${formatMinutesAsClock(shift.recordedOvertime)}'),
                    if (shift.note.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          shift.note,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (onEdit != null || onDelete != null)
                PopupMenuButton<String>(
                  onSelected: (v) => v == 'edit' ? onEdit?.call() : onDelete?.call(),
                  itemBuilder: (_) => [
                    if (onEdit != null) PopupMenuItem(value: 'edit', child: Text(s.edit)),
                    if (onDelete != null) PopupMenuItem(value: 'delete', child: Text(s.delete)),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Löschen mit Bestätigung. Gibt `true` zurück, wenn gelöscht wurde.
Future<bool> confirmAndDeleteShift(
  BuildContext context,
  WidgetRef ref,
  ShiftEntry shift,
) async {
  final s = ref.read(stringsProvider);
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(s.deleteTitle),
      content: Text(s.deleteBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(s.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(s.delete),
        ),
      ],
    ),
  );
  // Auch das Schließen des Dialogs über die Zurück-Taste gilt als Abbruch.
  if (confirmed != true) return false;
  await ref.read(shiftActionsProvider).deleteShift(shift.id);
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.shiftDeletedMessage)));
  }
  return true;
}

/// Im Filter bedeutet null „alle“, der leere Name dagegen „ohne Zuordnung“.
/// Beim Bearbeiten bleibt auch ein inzwischen entferntes Unternehmen wählbar.
class CompanyPicker extends ConsumerWidget {
  const CompanyPicker(
      {super.key,
      required this.companies,
      required this.value,
      required this.onChanged,
      this.filter = false});
  final List<String> companies;
  final String? value;
  final ValueChanged<String?> onChanged;
  final bool filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (companies.isEmpty && (value == null || value!.isEmpty)) return const SizedBox.shrink();
    final s = ref.watch(stringsProvider);
    final names = <String>{...companies, if (value != null) value!}..remove('');
    return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: DropdownButtonFormField<String>(
          key: ValueKey(value),
          initialValue: value,
          isExpanded: true,
          decoration: InputDecoration(
              labelText: s.companyLabel, prefixIcon: const Icon(Icons.business_outlined)),
          items: [
            if (filter) DropdownMenuItem<String>(value: null, child: Text(s.allCompanies)),
            DropdownMenuItem(value: '', child: Text(s.noCompany)),
            for (final name in names)
              DropdownMenuItem(value: name, child: Text(name, overflow: TextOverflow.ellipsis)),
          ],
          onChanged: onChanged,
        ));
  }
}
