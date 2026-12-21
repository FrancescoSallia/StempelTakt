import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../core/formatters.dart';
import '../../core/models.dart';

/// Die Währung legt fest, wie viele Ziffern hinter dem Komma stehen.
/// Bei Yen bleibt die Zahl ganz, bei Euro sind es zwei Stellen. Beim Einfügen
/// eines formatierten Betrags wird dessen Dezimalzeichen übernommen.
class RateFormatter extends TextInputFormatter {
  RateFormatter(this.language, this.currency);
  final AppCurrency currency;
  final AppLanguage language;

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) return TextEditingValue.empty;
    final text = newValue.text.replaceAll(currency.code, '').replaceAll(RegExp(r'[€£$]'), '');
    if (RegExp(r'[^0-9.,\s]').hasMatch(text)) return oldValue;
    final digits = text.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return TextEditingValue.empty;
    final paste = text.length - oldValue.text.length > 1 ||
        oldValue.selection.start == 0 && oldValue.selection.end == oldValue.text.length;
    final value = paste && text.contains(RegExp('[.,]'))
        ? parseLocalizedDecimal(text)
        : (double.tryParse(digits) ?? 0) / currency.scale;
    if (value == null || !value.isFinite || value > 99999999.99) return oldValue;
    if (value == 0 && text.length < oldValue.text.length) return TextEditingValue.empty;
    final result = formatNumber(value, language, decimals: currency.decimals, grouping: false);
    return TextEditingValue(
        text: result, selection: TextSelection.collapsed(offset: result.length));
  }
}

/// Großschreibung auch bei Hardwaretastaturen. Während einer laufenden
/// Zeichenkomposition behält die Eingabemethode die Kontrolle.
class InitialCapital extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (!newValue.composing.isCollapsed) return newValue;
    final text = newValue.text
        .replaceFirstMapped(RegExp(r'\S', unicode: true), (match) => match[0]!.toUpperCase());
    final delta = text.length - newValue.text.length;
    return newValue.copyWith(
        text: text,
        selection: delta == 0 ? newValue.selection : TextSelection.collapsed(offset: text.length));
  }
}

/// Die Schließen-Schaltfläche steht auch auf dem iOS-Ziffernblock ohne
/// Eingabetaste zur Verfügung. Beim Leeren informieren wir das Formular
/// ausdrücklich, weil controller.clear() kein onChanged auslöst.
class EntryField extends StatelessWidget {
  const EntryField(
      {super.key,
      required this.controller,
      this.focusNode,
      required this.label,
      this.rateLanguage,
      this.currency = AppCurrency.eur,
      this.maxLines = 1,
      this.onChanged,
      this.onSubmitted,
      this.error,
      this.enabled = true});
  final TextEditingController controller;
  final FocusNode? focusNode;
  final String label;
  final String? error;
  final AppLanguage? rateLanguage;
  final AppCurrency currency;
  final int maxLines;
  final bool enabled;
  final ValueChanged<String>? onChanged, onSubmitted;

  @override
  Widget build(BuildContext context) {
    final language = rateLanguage;
    final strings = MaterialLocalizations.of(context);
    return TextField(
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      minLines: 1,
      maxLines: maxLines,
      keyboardType: language == null ? TextInputType.text : TextInputType.number,
      textCapitalization: language == null ? TextCapitalization.sentences : TextCapitalization.none,
      inputFormatters: [
        if (language != null) RateFormatter(language, currency) else InitialCapital()
      ],
      textInputAction: TextInputAction.done,
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
      onTap: language == null
          ? null
          : () {
              controller.selection =
                  TextSelection(baseOffset: 0, extentOffset: controller.text.length);
            },
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      decoration: InputDecoration(
          labelText: label,
          errorText: error,
          errorMaxLines: 4,
          suffixIcon: Row(mainAxisSize: MainAxisSize.min, children: [
            IconButton(
                tooltip: strings.clearButtonTooltip,
                icon: const Icon(Icons.cancel_outlined),
                onPressed: enabled
                    ? () {
                        controller.clear();
                        onChanged?.call('');
                      }
                    : null),
            IconButton(
                tooltip: strings.closeButtonTooltip,
                icon: const Icon(Icons.keyboard_hide_outlined),
                onPressed: () => FocusScope.of(context).unfocus()),
          ])),
    );
  }
}
