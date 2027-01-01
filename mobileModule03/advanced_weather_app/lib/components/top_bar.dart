import 'package:material_ui/material_ui.dart';

/*
  TopBar with a search TextField and a geolocation button
  implements PreferredSizeWidget  its obligatori because
  Scaffold need to know the height
*/
class TopBar extends StatelessWidget implements PreferredSizeWidget {
  const TopBar({
    super.key,
    required this.searchController,
    required this.onChanged,
    required this.onSearch,
    required this.onGeolocation,
  });

  final TextEditingController searchController;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSearch;
  final VoidCallback onGeolocation;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      scrolledUnderElevation: 0,
      foregroundColor: Colors.white,
      title: TextField(
        controller: searchController,
        onChanged: onChanged,
        onSubmitted: onSearch,
        textInputAction: TextInputAction.search,
        style: const TextStyle(color: Colors.white, fontSize: 20),
        cursorColor: Colors.white,
        decoration: const InputDecoration(
          hintText: 'Search location...',
          hintStyle: TextStyle(color: Colors.white70, fontSize: 20),
          prefixIcon: Icon(Icons.search, color: Colors.white70, size: 28),
          border: InputBorder.none,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.near_me, size: 28),
          tooltip: 'Geolocation',
          onPressed: onGeolocation,
        ),
      ],
    );
  }
}
