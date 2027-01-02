import 'package:material_ui/material_ui.dart';

import 'glass_box.dart';

//BottomBar class with 3 tabs with icons and texts
class BottomBar extends StatelessWidget {
  const BottomBar({super.key, required this.controller});

  final TabController controller;

  @override
  Widget build(BuildContext context) {
    //SafeArea is inside the box, so the color goes to the end of the screen
    //but the tabs stay over the navigation buttons of the phone
    return GlassBox(
      radius: 0,
      child: SafeArea(
        top: false,
        child: TabBar(
          controller: controller,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          dividerColor: Colors.transparent,
          labelPadding: const EdgeInsets.symmetric(horizontal: 4),
          labelStyle: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(fontSize: 17),
          tabs: const [
            Tab(icon: Icon(Icons.access_time, size: 28), text: 'Currently'),
            Tab(icon: Icon(Icons.today, size: 28), text: 'Today'),
            Tab(icon: Icon(Icons.calendar_view_week, size: 28), text: 'Weekly'),
          ],
        ),
      ),
    );
  }
}
