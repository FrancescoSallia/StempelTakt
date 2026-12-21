import 'package:material_ui/material_ui.dart';

/// Karten haben im App-Theme keinen Außenabstand. Die Liste setzt ihn
/// nur zwischen sichtbaren Einträgen, auch bei Filtern und Mehrfachauswahl.
class TeamList extends StatelessWidget {
  const TeamList({super.key, required this.children, this.spacing = 16});

  final List<Widget> children;
  final double spacing;

  @override
  Widget build(BuildContext context) => ListView.separated(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
    itemCount: children.length,
    separatorBuilder: (_, _) => SizedBox(height: spacing),
    itemBuilder: (_, index) => children[index],
  );
}
