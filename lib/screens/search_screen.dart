import 'package:flutter/material.dart';
import '../theme.dart';
import '../data/app_data.dart';
import '../models/models.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  List<WorldCity> _results = [];
  List<String> _recentSearches = [
    'Geneva, Switzerland',
    'Tokyo, Japan',
    'New York, USA',
  ];

  final List<WorldCity> _suggestions = [
    worldCities.firstWhere((c) => c.name == 'Moscow'),
    worldCities.firstWhere((c) => c.name == 'Paris'),
  ];

  void _onSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _results = [];
      } else {
        _results = worldCities
            .where(
              (c) =>
                  c.name.toLowerCase().contains(query.toLowerCase()) ||
                  c.country.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: AppColors.bgPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: AppColors.accentBlue.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.access_time_rounded,
                color: AppColors.accentBlue,
                size: 16,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'CHRONOZONE',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: 2,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.textPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSearchBar(),
          const SizedBox(height: 8),
          Expanded(
            child: _controller.text.isEmpty ? _buildDefault() : _buildResults(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              onChanged: _onSearch,
              autofocus: true,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
              ),
              cursorColor: AppColors.accentBlue,
              decoration: const InputDecoration(
                hintText: 'Search for a city...',
                hintStyle: TextStyle(color: AppColors.textMuted, fontSize: 18),
                border: UnderlineInputBorder(
                  borderSide: BorderSide(color: AppColors.borderColor),
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: AppColors.borderColor),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: AppColors.accentBlue),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Icon(Icons.language, color: AppColors.textMuted, size: 24),
        ],
      ),
    );
  }

  Widget _buildDefault() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const Text(
            'SUGGESTIONS',
            style: TextStyle(
              color: AppColors.textMuted,
              fontSize: 11,
              letterSpacing: 1.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          ..._suggestions.map((city) => _buildSuggestionCard(city)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'RECENTLY VIEWED',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                onTap: () => setState(() => _recentSearches.clear()),
                child: const Text(
                  'CLEAR ALL',
                  style: TextStyle(
                    color: AppColors.accentBlue,
                    fontSize: 11,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ..._recentSearches.map((s) => _buildRecentItem(s)),
        ],
      ),
    );
  }

  Widget _buildSuggestionCard(WorldCity city) {
    return GestureDetector(
      onTap: () => Navigator.pop(context, city),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.borderColor, width: 0.5),
        ),
        child: Row(
          children: [
            Text(city.flagEmoji, style: const TextStyle(fontSize: 40)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    city.name,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    city.country.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 11,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: AppColors.bgSecondary,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.borderColor, width: 0.5),
              ),
              child: const Icon(
                Icons.add,
                color: AppColors.textSecondary,
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentItem(String name) {
    final parts = name.split(', ');
    final tz = _getGmt(name);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            children: [
              const Icon(Icons.history, color: AppColors.textMuted, size: 18),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                  ),
                ),
              ),
              Text(
                tz,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        Divider(color: AppColors.borderColor, height: 1),
      ],
    );
  }

  String _getGmt(String name) {
    if (name.contains('Geneva')) return 'GMT +1';
    if (name.contains('Tokyo')) return 'GMT +9';
    if (name.contains('New York')) return 'GMT -5';
    return 'GMT +0';
  }

  Widget _buildResults() {
    if (_results.isEmpty) {
      return const Center(
        child: Text(
          'No cities found',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _results.length,
      itemBuilder: (context, i) => _buildSuggestionCard(_results[i]),
    );
  }
}
