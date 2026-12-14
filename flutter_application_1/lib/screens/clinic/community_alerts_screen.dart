
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';

class CommunityAlertsScreen extends StatefulWidget {
  const CommunityAlertsScreen({super.key});

  @override
  State<CommunityAlertsScreen> createState() =>
      _CommunityAlertsScreenState();
}

class _CommunityAlertsScreenState
    extends State<CommunityAlertsScreen> {
  String selectedFilter = 'Nearby';

  final List<Map<String, String>> reports = [
    {
      'type': 'Lost',
      'animal': 'Dog',
      'description': 'Golden retriever',
      'location': 'Margao',
      'date': 'Reported today',
    },
    {
      'type': 'Found',
      'animal': 'Cat',
      'description': 'White and grey cat',
      'location': 'Fatorda',
      'date': 'Reported yesterday',
    },
    {
      'type': 'Lost',
      'animal': 'Dog',
      'description': 'Brown indie dog',
      'location': 'Navelim',
      'date': 'Reported 2 days ago',
    },
  ];

  List<Map<String, String>> get filteredReports {
    if (selectedFilter == 'Nearby') {
      return reports;
    }

    return reports
        .where((report) =>
            report['type'] == selectedFilter)
        .toList();
  }

  Widget _filterButton(String filter) {
    final selected = selectedFilter == filter;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedFilter = filter;
          });
        },
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(
            vertical: 9,
          ),
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xFF367A5B)
                : Colors.white,
            border: Border.all(
              color: const Color(0xFFE7EAE5),
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            filter,
            style: TextStyle(
              color: selected
                  ? Colors.white
                  : const Color(0xFF24543F),
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _reportCard(Map<String, String> report) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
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
            '${report['type']} · ${report['animal']}',
            style: const TextStyle(
              color: Color(0xFF26352D),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            '${report['description']} · ${report['location']} · ${report['date']}',
            style: const TextStyle(
              color: Color(0xFF89948D),
              fontSize: 11,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            'NEARBY ALERT',
            style: TextStyle(
              color: Color(0xFF367A5B),
              fontSize: 10,
              fontWeight: FontWeight.w600,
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
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    // Header
                    const Text(
                      'COMMUNITY',
                      style: TextStyle(
                        color: Color(0xFF367A5B),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Community alerts',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Stay aware of lost and found pet reports.',
                      style: TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Filters
                    Row(
                      children: [
                        _filterButton('Nearby'),
                        const SizedBox(width: 8),
                        _filterButton('Lost'),
                        const SizedBox(width: 8),
                        _filterButton('Found'),
                      ],
                    ),

                    const SizedBox(height: 14),

                    // Reports
                    ...filteredReports.map(
                      (report) => _reportCard(report),
                    ),

                    if (filteredReports.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                        child: const Text(
                          'No reports available.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF89948D),
                            fontSize: 11,
                          ),
                        ),
                      ),

                    const SizedBox(height: 5),

                    const Text(
                      'Alerts are based on reports shared by pet owners.',
                      style: TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            
          ],
        ),
      ),
    );
  }
}
