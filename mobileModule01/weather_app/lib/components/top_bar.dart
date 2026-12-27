import 'package:material_ui/material_ui.dart';

//TopBar with a search TextField and a geolocation button
class TopBar extends StatelessWidget implements PreferredSizeWidget {
  const TopBar({
    super.key,
    required this.searchController,
    required this.onSearch,
    required this.onGeolocation,
  });

  final TextEditingController searchController;
  final ValueChanged<String> onSearch;
  final VoidCallback onGeolocation;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: TextField(
        controller: searchController,
        onSubmitted: onSearch,
        textInputAction: TextInputAction.search,
        decoration: const InputDecoration(
          hintText: 'Search location...',
          prefixIcon: Icon(Icons.search),
          border: InputBorder.none,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.near_me),
          tooltip: 'Geolocation',
          onPressed: onGeolocation,
        ),
      ],
    );
  }
}
