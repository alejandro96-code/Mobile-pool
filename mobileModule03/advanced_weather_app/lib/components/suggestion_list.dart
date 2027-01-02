import 'package:material_ui/material_ui.dart';

import '../models/city.dart';
import 'glass_box.dart';

/*
  SuggestionList shows the cities found while the user is typing
  every city has the name, the region and the country
  the box is less transparent because the weather is behind it
*/
class SuggestionList extends StatelessWidget {
  const SuggestionList({
    super.key,
    required this.cities,
    required this.onSelected,
  });

  final List<City> cities;
  final ValueChanged<City> onSelected;

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      radius: 0,
      opacity: 0.98,
      child: ListView.separated(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemCount: cities.length,
        separatorBuilder: (context, index) =>
            const Divider(height: 1, color: Colors.white24),
        itemBuilder: (context, index) {
          final City city = cities[index];
          return ListTile(
            leading: const Icon(Icons.location_city),
            iconColor: Colors.white70,
            textColor: Colors.white,
            title: Text(city.name),
            subtitle: Text(
              city.details,
              style: const TextStyle(color: Colors.white70),
            ),
            onTap: () => onSelected(city),
          );
        },
      ),
    );
  }
}
