
import 'package:flutter_application_1/widgets/owner_bottom_navigation.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';

import '../home/home_dashboard_screen.dart';
import '../pets/pet_profile_screen.dart';
import '../appointments/book_appointment_screen.dart';
import '../profile/my_profile_screen.dart';

class CareNearYouScreen extends StatefulWidget {
  const CareNearYouScreen({super.key});

  @override
  State<CareNearYouScreen> createState() =>
      _CareNearYouScreenState();
}

class _CareNearYouScreenState extends State<CareNearYouScreen> {
  String selectedFilter = 'All';

  final TextEditingController searchController =
      TextEditingController();

  final List<Map<String, String>> places = [
    {
      'name': 'Greenwood Animal Clinic',
      'category': 'Vets',
      'description': 'Veterinary · 1.2 km away',
    },
    {
      'name': 'Paws & Care Pharmacy',
      'category': 'Pharmacy',
      'description': 'Pet pharmacy · 1.8 km away',
    },
    {
      'name': 'Happy Tails Store',
      'category': 'Pet stores',
      'description': 'Pet supplies · 2.4 km away',
    },
  ];

  final List<String> filters = [
    'All',
    'Vets',
    'Pharmacy',
    'Pet stores',
    'Shelters',
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<Map<String, String>> get filteredPlaces {
    return places.where((place) {
      final matchesFilter = selectedFilter == 'All' ||
          place['category'] == selectedFilter;

      final query = searchController.text.toLowerCase();

      final matchesSearch =
          place['name']!.toLowerCase().contains(query) ||
          place['description']!.toLowerCase().contains(query);

      return matchesFilter && matchesSearch;
    }).toList();
  }

  void _onNavigationTap(int index) {
    Widget? screen;

    switch (index) {
      case 0:
        screen = const HomeDashboardScreen();
        break;
      case 1:
        screen = const PetProfileScreen();
        break;
      case 2:
        screen = const BookAppointmentScreen();
        break;
      case 3:
        return;
      case 4:
        screen = const MyProfileScreen();
        break;
    }

    if (screen != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => screen!),
      );
    }
  }

  Widget _filterButton(String filter) {
    final selected = selectedFilter == filter;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = filter;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: selected ? AppColors.button : Colors.white,
          border: Border.all(
            color: const Color(0xFFE7EAE5),
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          filter,
          style: TextStyle(
            color: selected
                ? Colors.white
                : const Color(0xFF24543F),
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _placeCard(Map<String, String> place) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: const Color(0xFFE7EAE5),
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            place['name']!,
            style: const TextStyle(
              color: Color(0xFF26352D),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            place['description']!,
            style: const TextStyle(
              color: Color(0xFF89948D),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  24, 12, 24, 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'EXPLORE',
                      style: TextStyle(
                        color: Color(0xFF367A5B),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Care near you',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Find trusted pet services around you.',
                      style: TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(height: 17),

                    const Text(
                      'SEARCH PLACES',
                      style: TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 5),

                    TextField(
                      controller: searchController,
                      onChanged: (_) {
                        setState(() {});
                      },
                      style: const TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 12,
                      ),
                      decoration: InputDecoration(
                        hintText:
                            'Search vets, pharmacies, pet stores...',
                        hintStyle: const TextStyle(
                          color: Color(0xFF89948D),
                          fontSize: 11,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: const Icon(
                          Icons.search,
                          size: 18,
                          color: Color(0xFF89948D),
                        ),
                        contentPadding:
                            const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 11,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Color(0xFFE7EAE5),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Color(0xFFE7EAE5),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: AppColors.button,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: filters.map((filter) {
                          return Padding(
                            padding: const EdgeInsets.only(
                              right: 7,
                            ),
                            child: _filterButton(filter),
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 13),

                    // Map preview
                    Container(
                      width: double.infinity,
                      height: 150,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE4F0E7),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.location_searching,
                            color: Color(0xFF367A5B),
                            size: 30,
                          ),
                          Spacer(),
                          Text(
                            'Nearby service locations',
                            style: TextStyle(
                              color: Color(0xFF24543F),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    const Text(
                      'NEARBY PLACES',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 10),

                    if (filteredPlaces.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: const Color(0xFFE7EAE5),
                          ),
                        ),
                        child: const Text(
                          'No places found.',
                          style: TextStyle(
                            color: Color(0xFF89948D),
                            fontSize: 12,
                          ),
                        ),
                      )
                    else
                      ...filteredPlaces.map(_placeCard),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: OwnerBottomNavigation(
        currentIndex: 3,
        onTap: _onNavigationTap,
      ),
    );
  }
}
