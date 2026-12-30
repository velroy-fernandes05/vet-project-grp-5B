import 'package:material_ui/material_ui.dart';
import '../../services/pet_service.dart';
import '../../widgets/owner_bottom_navigation.dart';
import 'add_pet_screen.dart';
import 'pet_profile_screen.dart';

class MyPetsScreen extends StatefulWidget {
  const MyPetsScreen({super.key});

  @override
  State<MyPetsScreen> createState() => _MyPetsScreenState();
}

class _MyPetsScreenState extends State<MyPetsScreen> {
  final Color green = const Color(0xFF367A5B);
  final Color cream = const Color(0xFFFAF8F2);
  final _petService = PetService();

  bool _loading = true;
  List<Pet> _pets = [];

  @override
  void initState() {
    super.initState();
    _loadPets();
  }

  Future<void> _loadPets() async {
    if (!mounted) return;
    setState(() => _loading = true);
    try {
      final pets = await _petService.getMyPets();
      if (!mounted) return;
      setState(() {
        _pets = pets;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _addPet() async {
    final pet = await Navigator.push<Pet>(
      context,
      MaterialPageRoute(builder: (_) => const AddPetScreen()),
    );

    if (!mounted) return;
    if (pet != null) {
      await _loadPets();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${pet.name} added successfully')),
      );
    }
  }

  Future<void> _showPetDetails(Pet pet) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PetProfileScreen(pet: pet)),
    );
    _loadPets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        title: const Text('My Pets'),
        backgroundColor: cream,
        foregroundColor: const Color(0xFF24543F),
        elevation: 0,
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator(color: green))
          : _pets.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.pets, size: 60, color: green),
                      const SizedBox(height: 12),
                      const Text('You have not added any pets yet.'),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _addPet,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: green,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Add Your First Pet'),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  color: green,
                  onRefresh: _loadPets,
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      const Text(
                        'Your furry family',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Manage the profiles of all your pets.',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                      const SizedBox(height: 20),

                      ..._pets.map(
                        (pet) => Card(
                          color: Colors.white,
                          elevation: 1,
                          margin: const EdgeInsets.only(bottom: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(14),
                            leading: CircleAvatar(
                              radius: 27,
                              backgroundColor: green.withValues(alpha: 0.12),
                              child: Icon(Icons.pets, color: green, size: 28),
                            ),
                            title: Text(
                              pet.name,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              '${pet.animalType} • ${pet.breed.isEmpty ? 'Breed not provided' : pet.breed}',
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => _showPetDetails(pet),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),
                      SizedBox(
                        height: 52,
                        child: ElevatedButton.icon(
                          onPressed: _addPet,
                          icon: const Icon(Icons.add),
                          label: const Text('Add Another Pet'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: green,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
      bottomNavigationBar: const OwnerBottomNavigation(currentIndex: 1),
    );
  }
}
