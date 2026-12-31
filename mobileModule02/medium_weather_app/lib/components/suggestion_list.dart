import 'package:material_ui/material_ui.dart';
import '../models/city.dart';

/*
  SuggestionList shows the cities found while the user is typing
  every city has the name, the region and the country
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
    return Material(
      elevation: 4,
      child: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemCount: cities.length,
        itemBuilder: (context, index) {
          final City city = cities[index];
          return ListTile(
            leading: const Icon(Icons.location_city),
            title: Text(city.name),
            subtitle: Text(city.details),
            onTap: () => onSelected(city),
          );
        },
      ),
    );
  }
}
