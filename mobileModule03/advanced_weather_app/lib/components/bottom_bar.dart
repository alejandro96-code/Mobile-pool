import 'package:material_ui/material_ui.dart';

//BottomBar class with 3 tabs with icons and texts 
class BottomBar extends StatelessWidget {
  const BottomBar({super.key, required this.controller});

  final TabController controller;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Colors.transparent,
      elevation: 0,
      padding: EdgeInsets.zero,
      child: TabBar(
        controller: controller,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white70,
        indicatorColor: Colors.white,
        labelStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontSize: 17),
        tabs: const [
          Tab(icon: Icon(Icons.access_time, size: 28), text: 'Currently'),
          Tab(icon: Icon(Icons.today, size: 28), text: 'Today'),
          Tab(icon: Icon(Icons.calendar_view_week, size: 28), text: 'Weekly'),
        ],
      ),
    );
  }
}