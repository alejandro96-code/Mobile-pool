import 'package:material_ui/material_ui.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key, required this.controller});

  final TabController controller;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      padding: EdgeInsets.zero,
      child: TabBar(
        controller: controller,
        tabs: const [
          Tab(icon: Icon(Icons.access_time), text: 'Currently'),
          Tab(icon: Icon(Icons.today), text: 'Today'),
          Tab(icon: Icon(Icons.calendar_view_week), text: 'Weekly'),
        ],
      ),
    );
  }
}