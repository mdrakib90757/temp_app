import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../theme.dart';
import '../data/app_data.dart';
import '../models/models.dart';
import '../utils/time_helper.dart';
import 'search_screen.dart';
import 'city_detail_screen.dart';

class WorldScreen extends StatefulWidget {
  const WorldScreen({super.key});

  @override
  State<WorldScreen> createState() => _WorldScreenState();
}

class _WorldScreenState extends State<WorldScreen> {
  late Timer _timer;
  DateTime _now = DateTime.now();
  List<WorldCity> _cities = List.from(worldCities.take(5));

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dhakaTime = TimeHelper.getTimeInZone('Asia/Dhaka');

    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroClock(dhakaTime),
            _buildTabBar(),
            _buildCitiesSection(),
          ],
        ),
      ),
      floatingActionButton: _buildFAB(context),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.bgPrimary,
      title: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: AppColors.accentBlue.withOpacity(0.2),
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
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SearchScreen()),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroClock(DateTime dhakaTime) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'BST · DHAKA',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.accentGreen,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            TimeHelper.formatTime24(dhakaTime),
            style: const TextStyle(
              fontSize: 72,
              fontWeight: FontWeight.w200,
              color: AppColors.accentBlue,
              letterSpacing: -2,
              height: 1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            DateFormat('EEEE, d MMMM yyyy').format(dhakaTime),
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              _tabItem('World', true),
              const SizedBox(width: 28),
              _tabItem('Bangladesh', false),
              const SizedBox(width: 28),
              _tabItem('Favourites', false),
            ],
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              Container(width: 42, height: 2, color: AppColors.accentBlue),
            ],
          ),
          Divider(color: AppColors.borderColor, height: 1),
        ],
      ),
    );
  }

  Widget _tabItem(String label, bool active) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 16,
        fontWeight: active ? FontWeight.w600 : FontWeight.w400,
        color: active ? AppColors.accentBlue : AppColors.textSecondary,
      ),
    );
  }

  Widget _buildCitiesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'MAJOR CITIES',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Updated just now',
                style: TextStyle(
                  color: AppColors.accentBlue.withOpacity(0.7),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        ..._cities.map((city) => _buildCityCard(city)),
        const SizedBox(height: 100),
      ],
    );
  }

  Widget _buildCityCard(WorldCity city) {
    final cityTime = TimeHelper.getTimeInZone(city.timezone);
    final isDay = TimeHelper.isDaytime(city.timezone);
    final offset = TimeHelper.formatOffset(city.timezone);
    final isPositive = TimeHelper.getOffsetFromDhaka(city.timezone) >= 0;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => CityDetailScreen(city: city)),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.borderColor, width: 0.5),
        ),
        child: Row(
          children: [
            Text(city.flagEmoji, style: const TextStyle(fontSize: 38)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: isDay ? AppColors.dotDay : AppColors.dotNight,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        city.name,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${city.country} · ${city.tzCode}',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      TimeHelper.formatTime12(cityTime),
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 24,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text(
                        TimeHelper.getAmPm(cityTime),
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  offset,
                  style: TextStyle(
                    color: isPositive ? AppColors.positive : AppColors.negative,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFAB(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: AppColors.accentBlue,
      onPressed: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SearchScreen()),
        );
        if (result != null && result is WorldCity) {
          setState(() {
            if (!_cities.any((c) => c.name == result.name)) {
              _cities.add(result);
            }
          });
        }
      },
      child: const Icon(Icons.add, color: Colors.white, size: 28),
    );
  }
}
