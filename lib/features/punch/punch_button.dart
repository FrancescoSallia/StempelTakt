import 'package:material_ui/material_ui.dart';

import '../../app_theme.dart';

/// Großer, animierter Stempel-Button. Pulsiert, solange die Zeit läuft.
class PunchButton extends StatefulWidget {
  const PunchButton({
    super.key,
    required this.active,
    required this.label,
    required this.onPressed,
  });

  /// `true`, wenn eine Schicht läuft (Button zeigt „Beenden“).
  final bool active;
  final String label;
  final VoidCallback onPressed;

  @override
  State<PunchButton> createState() => _PunchButtonState();
}

class _PunchButtonState extends State<PunchButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimation();
  }

  @override
  void didUpdateWidget(PunchButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncAnimation();
  }

  /// Reagiert auf Änderungen der Sitzung und der Systemeinstellungen. Beim
  /// Anhalten wird der Puls zurückgesetzt, damit kein Zwischenbild stehen
  /// bleibt.
  void _syncAnimation() {
    // Bei aktivierter Systemeinstellung „Bewegung reduzieren“ nicht pulsieren.
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    if (widget.active && !reduceMotion) {
      if (!_pulse.isAnimating) _pulse.repeat();
    } else {
      _pulse
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final active = widget.active;
    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (active)
            AnimatedBuilder(
              animation: _pulse,
              builder: (_, __) => Transform.scale(
                scale: 0.96 + 0.22 * _pulse.value,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.navy.withValues(
                      alpha: 0.35 * (1 - _pulse.value),
                    ),
                  ),
                ),
              ),
            ),
          Semantics(
            button: true,
            label: widget.label,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: active ? AppColors.navy : Colors.white,
                border: Border.all(color: AppColors.navy, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.navy.withValues(
                      alpha: active ? 0.35 : 0.18,
                    ),
                    blurRadius: active ? 28 : 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Material(
                type: MaterialType.transparency,
                child: InkWell(
                  key: const Key('punch-button'),
                  customBorder: const CircleBorder(),
                  onTap: widget.onPressed,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        active ? Icons.stop_rounded : Icons.fingerprint,
                        size: 64,
                        color: active ? Colors.white : AppColors.navy,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        widget.label,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: active ? Colors.white : AppColors.navy,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
