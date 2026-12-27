import 'package:material_ui/material_ui.dart';

class TopBar extends StatelessWidget implements PreferredSizeWidget {
  const TopBar({super.key, required this.controller});

  final TabController controller;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 0,
      title: TabBar(
        controller: controller,
        tabs: const [
          Tab(icon: Icon(Icons.access_time)),
          Tab(icon: Icon(Icons.today)),
          Tab(icon: Icon(Icons.calendar_view_week)),
        ],
      ),
    );
  }
}
