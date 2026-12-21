/// Eigene, abhängigkeitsfreie Fokus-Anleitung (Spotlight / Guided Tour).
///
/// Ein halbtransparentes Overlay dunkelt die App ab und „stanzt“ ein Loch um das
/// aktuelle Ziel-Widget. Daneben erklärt eine Karte, was das Element tut.
/// Vor jedem Schritt wird der passende Tab gewählt und das Ziel in den sichtbaren
/// Bereich gescrollt.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../app_theme.dart';
import '../../core/models.dart';
import '../../l10n/app_strings.dart';

class SpotlightTour extends StatefulWidget {
  const SpotlightTour({
    super.key,
    required this.steps,
    required this.strings,
    required this.targetFor,
    required this.onStepStart,
    required this.onFinished,
  });

  final List<TourStep> steps;
  final AppStrings strings;

  /// Liefert den GlobalKey des Ziel-Widgets für einen Schritt.
  final GlobalKey Function(TourStep step) targetFor;

  /// Wird vor jedem Schritt aufgerufen (z. B. um den richtigen Tab zu öffnen).
  final void Function(TourStep step) onStepStart;

  /// Wird bei „Fertig“ UND bei „Überspringen“ aufgerufen.
  final VoidCallback onFinished;

  @override
  State<SpotlightTour> createState() => _SpotlightTourState();
}

class _SpotlightTourState extends State<SpotlightTour> {
  int _index = 0;
  Rect? _target;
  int _stepRevision = 0;

  TourStep get _step => widget.steps[_index];

  @override
  void initState() {
    super.initState();
    // Der Tabwechsel aktualisiert Riverpod erst nach dem Aufbau des Overlays.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _goTo(0);
    });
  }

  /// Wechselt zum passenden Tab und scrollt das Ziel in den sichtbaren
  /// Bereich. Erst nach dem Layout steht die Position für den Ausschnitt
  /// fest.
  Future<void> _goTo(int index) async {
    // Bei schnellem Vor- und Zurücktippen zählt nur die letzte Messung,
    // selbst wenn derselbe Schritt erneut geöffnet wird.
    final revision = ++_stepRevision;
    bool isCurrent() => mounted && revision == _stepRevision;
    setState(() {
      _index = index;
      _target = null; // Ziel unbekannt, bis neu vermessen
    });
    widget.onStepStart(_step);

    // Tab-Wechsel und Layout abwarten, dann Ziel in den Sichtbereich scrollen und vermessen.
    await Future<void>.delayed(const Duration(milliseconds: 120));
    if (!isCurrent()) return;
    final context = widget.targetFor(_step).currentContext;
    if (context != null && context.mounted) {
      await Scrollable.ensureVisible(
        context,
        alignment: 0.25,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
    if (!isCurrent()) return;
    await WidgetsBinding.instance.endOfFrame;
    if (!isCurrent()) return;
    setState(() => _target = _measure());
  }

  /// Übersetzt die lokale Widgetposition in Bildschirmkoordinaten und lässt
  /// rundherum Platz für die Markierung. Ohne fertiges Layout gibt es noch
  /// keinen Ausschnitt.
  Rect? _measure() {
    final box = widget.targetFor(_step).currentContext?.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;
    final topLeft = box.localToGlobal(Offset.zero);
    return (topLeft & box.size).inflate(8);
  }

  void _next() {
    if (_index >= widget.steps.length - 1) {
      widget.onFinished();
    } else {
      _goTo(_index + 1);
    }
  }

  void _back() {
    if (_index > 0) _goTo(_index - 1);
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final media = MediaQuery.of(context);
    final size = media.size;
    final target = _target;
    final isLast = _index == widget.steps.length - 1;

    // Karte unterhalb des Ziels, wenn dort Platz ist; sonst oberhalb; sonst unten über dem Ziel.
    const cardHeight = 230.0;
    double? top;
    double? bottom;
    if (target == null) {
      bottom = media.padding.bottom + 24;
    } else if (size.height - target.bottom >= cardHeight + media.padding.bottom + 16) {
      top = target.bottom + 12;
    } else if (target.top >= cardHeight + media.padding.top + 16) {
      bottom = size.height - target.top + 12;
    } else {
      bottom = media.padding.bottom + 24;
    }

    return Stack(
      children: [
        // Abdunkelung mit Loch; fängt alle Taps ab, damit die App im Hintergrund ruhig bleibt.
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {},
            // Bis zur Messung bleibt die Fläche vollständig abgedunkelt.
            child: target == null
                ? CustomPaint(painter: _SpotlightPainter(null))
                : TweenAnimationBuilder<Rect?>(
                    tween: RectTween(
                      begin: Rect.fromCenter(center: target.center, width: 0, height: 0),
                      end: target,
                    ),
                    duration: const Duration(milliseconds: 250),
                    builder: (_, rect, __) => CustomPaint(
                      painter: _SpotlightPainter(rect),
                    ),
                  ),
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          top: top,
          bottom: bottom,
          child: Material(
            key: const Key('tour-card'),
            color: Colors.white,
            elevation: 8,
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.tourProgress(_index + 1, widget.steps.length),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    s.tourTitle(_step),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.navy,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(s.tourBody(_step), style: const TextStyle(height: 1.45)),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      TextButton(
                        key: const Key('tour-skip'),
                        onPressed: widget.onFinished,
                        child: Text(s.tourSkip),
                      ),
                      const Spacer(),
                      if (_index > 0) TextButton(onPressed: _back, child: Text(s.tourBack)),
                      const SizedBox(width: 4),
                      FilledButton(
                        key: const Key('tour-next'),
                        onPressed: _next,
                        child: Text(isLast ? s.tourFinish : s.tourNext),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SpotlightPainter extends CustomPainter {
  _SpotlightPainter(this.hole);
  final Rect? hole;

  @override
  void paint(Canvas canvas, Size size) {
    final overlay = Path()..addRect(Offset.zero & size);
    var path = overlay;
    if (hole != null) {
      // Die Differenz beider Flächen lässt das Ziel durch die Abdunkelung
      // hindurch sichtbar. Das Overlay fängt Berührungen weiterhin auf der
      // ganzen Fläche ab.
      final cutout = Path()..addRRect(RRect.fromRectAndRadius(hole!, const Radius.circular(18)));
      path = Path.combine(PathOperation.difference, overlay, cutout);
    }
    canvas.drawPath(
      path,
      Paint()..color = AppColors.navy.withValues(alpha: 0.82),
    );
    if (hole != null) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(hole!, const Radius.circular(18)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = Colors.white,
      );
    }
  }

  @override
  bool shouldRepaint(_SpotlightPainter old) => old.hole != hole;
}
