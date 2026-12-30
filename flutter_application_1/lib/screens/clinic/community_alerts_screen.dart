import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../models/lost_found_report.dart';
import '../../services/community_service.dart';

class CommunityAlertsScreen extends StatefulWidget {
  final ValueListenable<int>? refreshTick;

  const CommunityAlertsScreen({super.key, this.refreshTick});

  @override
  State<CommunityAlertsScreen> createState() => _CommunityAlertsScreenState();
}

class _CommunityAlertsScreenState extends State<CommunityAlertsScreen> {
  final _communityService = CommunityService();
  String selectedFilter = 'Nearby';
  bool _loading = true;
  List<LostFoundReport> _reports = [];

  @override
  void initState() {
    super.initState();
    widget.refreshTick?.addListener(_loadReports);
    _loadReports();
  }

  @override
  void dispose() {
    widget.refreshTick?.removeListener(_loadReports);
    super.dispose();
  }

  Future<void> _loadReports() async {
    if (!mounted) return;
    setState(() => _loading = true);
    try {
      final list = await _communityService.getReports(filter: selectedFilter);
      if (!mounted) return;
      setState(() {
        _reports = list;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Widget _filterButton(String filter) {
    final selected = selectedFilter == filter;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => selectedFilter = filter);
          _loadReports();
        },
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF367A5B) : Colors.white,
            border: Border.all(color: const Color(0xFFE7EAE5)),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            filter,
            style: TextStyle(
              color: selected ? Colors.white : const Color(0xFF24543F),
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _reportCard(LostFoundReport report) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE7EAE5)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (report.photoUrl != null && report.photoUrl!.isNotEmpty) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                report.photoUrl!,
                height: 140,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const SizedBox(),
              ),
            ),
            const SizedBox(height: 8),
          ],
          Text(
            '${report.reportType} · ${report.animalType}',
            style: const TextStyle(
              color: Color(0xFF26352D),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            '${report.description} · ${report.location} · ${report.relativeDate}',
            style: const TextStyle(color: Color(0xFF89948D), fontSize: 11),
          ),
          const SizedBox(height: 5),
          Text(
            'CONTACT · ${report.contactNumber}',
            style: const TextStyle(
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
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: _loadReports,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                  style: TextStyle(color: Color(0xFF89948D), fontSize: 11),
                ),
                const SizedBox(height: 14),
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
                if (_loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 30),
                    child: Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    ),
                  )
                else if (_reports.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      'No reports available.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFF89948D), fontSize: 11),
                    ),
                  )
                else
                  ..._reports.map(_reportCard),
                const SizedBox(height: 5),
                const Text(
                  'Alerts are based on reports shared by pet owners.',
                  style: TextStyle(color: Color(0xFF89948D), fontSize: 9),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
