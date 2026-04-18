import 'dart:async';
import 'package:flutter/material.dart';
import '../theme.dart';
import '../data/app_data.dart';
import '../models/models.dart';
import '../utils/time_helper.dart';

class BangladeshScreen extends StatefulWidget {
  const BangladeshScreen({super.key});

  @override
  State<BangladeshScreen> createState() => _BangladeshScreenState();
}

class _BangladeshScreenState extends State<BangladeshScreen> {
  late Timer _timer;
  bool _showDivisions = true;
  int? _expandedIndex;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: AppColors.bgPrimary,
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
          _buildHeader(),
          _buildToggle(),
          const SizedBox(height: 12),
          Expanded(
            child: _showDivisions
                ? _buildDivisionsList()
                : _buildDistrictsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Bangladesh',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 32,
              fontWeight: FontWeight.w700,
            ),
          ),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.accentGreen.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.accentGreen.withOpacity(0.25),
                width: 0.5,
              ),
            ),
            child: const Icon(
              Icons.map_outlined,
              color: AppColors.accentGreen,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: AppColors.borderColor, width: 0.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _toggleBtn(
              'Divisions',
              _showDivisions,
              () => setState(() {
                _showDivisions = true;
                _expandedIndex = null;
              }),
            ),
            _toggleBtn(
              'Districts',
              !_showDivisions,
              () => setState(() {
                _showDivisions = false;
                _expandedIndex = null;
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _toggleBtn(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
        decoration: BoxDecoration(
          color: active ? AppColors.accentGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? AppColors.bgPrimary : AppColors.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildDivisionsList() {
    final bdTime = TimeHelper.getTimeInZone('Asia/Dhaka');
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
      itemCount: bdDivisions.length,
      itemBuilder: (context, i) {
        final div = bdDivisions[i];
        final isExpanded = _expandedIndex == i;
        return Column(
          children: [
            GestureDetector(
              onTap: () =>
                  setState(() => _expandedIndex = isExpanded ? null : i),
              child: Container(
                margin: EdgeInsets.only(bottom: isExpanded ? 0 : 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.bgCard,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(14),
                    topRight: const Radius.circular(14),
                    bottomLeft: isExpanded
                        ? Radius.zero
                        : const Radius.circular(14),
                    bottomRight: isExpanded
                        ? Radius.zero
                        : const Radius.circular(14),
                  ),
                  border: Border.all(color: AppColors.borderColor, width: 0.5),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.accentGreen.withOpacity(0.12),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.accentGreen.withOpacity(0.3),
                          width: 0.5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          div.banglaInitial,
                          style: const TextStyle(
                            color: AppColors.accentGreen,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            div.name,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${div.districtCount} Districts',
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
                        Text(
                          '${TimeHelper.formatTime12(bdTime)} ${TimeHelper.getAmPm(bdTime)}',
                          style: const TextStyle(
                            color: AppColors.accentGreen,
                            fontSize: 22,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        const Text(
                          'GMT +6',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            if (isExpanded) _buildDistrictGrid(div, i),
            if (!isExpanded) const SizedBox(height: 0),
          ],
        );
      },
    );
  }

  Widget _buildDistrictGrid(BdDivision div, int i) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.bgSecondary,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(14),
          bottomRight: Radius.circular(14),
        ),
        border: Border.all(color: AppColors.borderColor, width: 0.5),
      ),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 3.5,
        children: div.districts
            .map(
              (d) => Container(
                decoration: BoxDecoration(
                  color: AppColors.bgCard,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.borderColor, width: 0.5),
                ),
                child: Center(
                  child: Text(
                    d,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildDistrictsList() {
    final bdTime = TimeHelper.getTimeInZone('Asia/Dhaka');
    final allDistricts = bdDivisions.expand((d) => d.districts).toList();
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
      itemCount: allDistricts.length,
      itemBuilder: (context, i) {
        return Container(
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderColor, width: 0.5),
          ),
          child: Row(
            children: [
              Text(
                allDistricts[i],
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Text(
                '${TimeHelper.formatTime12(bdTime)} ${TimeHelper.getAmPm(bdTime)}',
                style: const TextStyle(
                  color: AppColors.accentGreen,
                  fontSize: 15,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
