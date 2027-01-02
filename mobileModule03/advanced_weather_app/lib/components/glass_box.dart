import 'package:material_ui/material_ui.dart';

/*
  GlassBox is the dark box behind the texts, used in the
  current weather, the search results and the bottom tabs
  it is a Material so the tap effect of the lists and the tabs is visible
  with radius 0 it has no border, for the boxes that touch the screen edges
  opacity can be higher when there is other text behind the box
*/
class GlassBox extends StatelessWidget {
  const GlassBox({
    super.key,
    required this.child,
    this.radius = 28,
    this.opacity = 0.8,
  });

  final Widget child;
  final double radius;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF14203A).withValues(alpha: opacity),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: radius == 0
            ? BorderSide.none
            : const BorderSide(color: Colors.white24),
      ),
      child: child,
    );
  }
}
