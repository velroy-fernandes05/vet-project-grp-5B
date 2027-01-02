import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../models/clinic.dart';
import '../../services/clinic_service.dart';
import '../../widgets/owner_bottom_navigation.dart';
import '../services/nearby_service_details_screen.dart';

class CareNearYouScreen extends StatefulWidget {
  const CareNearYouScreen({super.key});

  @override
  State<CareNearYouScreen> createState() => _CareNearYouScreenState();
}

class _CareNearYouScreenState extends State<CareNearYouScreen> {
  final _clinicService = ClinicService();
  final TextEditingController searchController = TextEditingController();

  String selectedFilter = 'All';
  bool _loading = true;
  List<Clinic> _places = [];

  final List<String> filters = [
    'All',
    'Vets',
    'Pharmacy',
    'Pet stores',
    'Shelters',
  ];

  @override
  void initState() {
    super.initState();
    _loadPlaces();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> _loadPlaces() async {
    if (!mounted) return;
    setState(() => _loading = true);
    try {
      final places = await _clinicService.getPlaces(
        category: selectedFilter,
        query: searchController.text,
      );
      if (!mounted) return;
      setState(() {
        _places = places;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Widget _filterButton(String filter) {
    final selected = selectedFilter == filter;
    return GestureDetector(
      onTap: () {
        setState(() => selectedFilter = filter);
        _loadPlaces();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? AppColors.button : Colors.white,
          border: Border.all(color: const Color(0xFFE7EAE5)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          filter,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF24543F),
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _placeCard(Clinic place) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => NearbyServiceDetailsScreen(clinic: place),
          ),
        );
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 9),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFE7EAE5)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.name,
                    style: const TextStyle(
                      color: Color(0xFF26352D),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${place.category}${place.address?.isNotEmpty == true ? ' · ${place.address}' : ''}',
                    style: const TextStyle(
                      color: Color(0xFF89948D),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, size: 18, color: Color(0xFF89948D)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: _loadPlaces,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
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
                  style: TextStyle(color: Color(0xFF89948D), fontSize: 11),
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
                  onChanged: (_) => _loadPlaces(),
                  style:
                      const TextStyle(color: Color(0xFF26352D), fontSize: 12),
                  decoration: InputDecoration(
                    hintText: 'Search vets, pharmacies, pet stores...',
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
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 11,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFE7EAE5)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFE7EAE5)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: AppColors.button),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: filters
                        .map(
                          (filter) => Padding(
                            padding: const EdgeInsets.only(right: 7),
                            child: _filterButton(filter),
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: 13),

                Container(
                  width: double.infinity,
                  height: 140,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE4F0E7),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.location_searching,
                        color: Color(0xFF367A5B),
                        size: 30,
                      ),
                      const Spacer(),
                      Text(
                        '${_places.length} nearby service locations',
                        style: const TextStyle(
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

                if (_loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    ),
                  )
                else if (_places.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFE7EAE5)),
                    ),
                    child: const Text(
                      'No places found.',
                      style: TextStyle(color: Color(0xFF89948D), fontSize: 12),
                    ),
                  )
                else
                  ..._places.map(_placeCard),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const OwnerBottomNavigation(currentIndex: 3),
    );
  }
}
