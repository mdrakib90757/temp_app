import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../theme.dart';
import '../models/models.dart';
import '../utils/time_helper.dart';

class CityDetailScreen extends StatefulWidget {
  final WorldCity city;
  const CityDetailScreen({super.key, required this.city});

  @override
  State<CityDetailScreen> createState() => _CityDetailScreenState();
}

class _CityDetailScreenState extends State<CityDetailScreen> {
  late Timer _timer;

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
    final cityTime = TimeHelper.getTimeInZone(widget.city.timezone);
    final offset = TimeHelper.getOffsetFromDhaka(widget.city.timezone);
    final offsetStr = offset == 0
        ? 'Same as Dhaka'
        : '${offset.abs().toInt()} hours ${offset < 0 ? 'behind' : 'ahead of'} Dhaka';
    final gmtOffset = offset >= 0
        ? '+${offset.toInt()}:00'
        : '${offset.toInt()}:00';

    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: AppColors.bgPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'CHRONOZONE',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.textPrimary),
            onPressed: () {},
          ),
        ],
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Text(
              widget.city.name,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 28,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.city.country.toUpperCase(),
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            _AnalogClock(time: cityTime),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  TimeHelper.formatTime12(cityTime),
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 64,
                    fontWeight: FontWeight.w300,
                    letterSpacing: -2,
                  ),
                ),
              ],
            ),
            Text(
              TimeHelper.getAmPm(cityTime),
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 18,
                letterSpacing: 3,
              ),
            ),
            const SizedBox(height: 24),
            _buildOffsetCard(offsetStr, gmtOffset),
            const SizedBox(height: 16),
            _buildSunCard(widget.city.timezone),
            const SizedBox(height: 24),
            _buildCompareButton(),
            const SizedBox(height: 20),
            _buildCityImage(),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildOffsetCard(String offsetStr, String gmt) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor, width: 0.5),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.accentBlue.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.access_time_rounded,
              color: AppColors.accentBlue,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'TIME ZONE OFFSET',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 10,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  offsetStr,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'GMT\n$gmt',
            textAlign: TextAlign.right,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSunCard(String timezone) {
    final progress = TimeHelper.getSunProgress(timezone);
    final sunrise = TimeHelper.getSunrise(timezone);
    final sunset = TimeHelper.getSunset(timezone);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor, width: 0.5),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  const Icon(
                    Icons.wb_sunny_outlined,
                    color: Color(0xFFF6E05E),
                    size: 22,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    sunrise,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  const Icon(
                    Icons.nightlight_round,
                    color: AppColors.textMuted,
                    size: 22,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    sunset,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.borderColor,
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFFF6E05E),
              ),
              minHeight: 4,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Sunlight ends in ${((1 - progress) * 600).toInt()} min',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompareButton() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          border: Border.all(
            color: AppColors.textSecondary.withOpacity(0.4),
            width: 1,
          ),
        ),
        child: const Text(
          'COMPARE WITH DHAKA',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _buildCityImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 160,
        width: double.infinity,
        color: AppColors.bgCard,
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.city.flagEmoji,
                    style: const TextStyle(fontSize: 48),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.city.name,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnalogClock extends StatelessWidget {
  final DateTime time;
  const _AnalogClock({required this.time});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF111827),
        border: Border.all(color: AppColors.borderColor, width: 1),
      ),
      child: CustomPaint(painter: _ClockPainter(time)),
    );
  }
}

class _ClockPainter extends CustomPainter {
  final DateTime time;
  _ClockPainter(this.time);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final tickPaint = Paint()
      ..color = AppColors.textMuted
      ..strokeWidth = 1;
    for (int i = 0; i < 12; i++) {
      final angle = (i * 30) * (pi / 180);
      final outer = Offset(
        center.dx + (radius - 10) * sin(angle),
        center.dy - (radius - 10) * cos(angle),
      );
      final inner = Offset(
        center.dx + (radius - 18) * sin(angle),
        center.dy - (radius - 18) * cos(angle),
      );
      canvas.drawLine(inner, outer, tickPaint);
    }

    final hourAngle = ((time.hour % 12) + time.minute / 60) * 30 * (pi / 180);
    final hourPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      center,
      Offset(
        center.dx + (radius * 0.45) * sin(hourAngle),
        center.dy - (radius * 0.45) * cos(hourAngle),
      ),
      hourPaint,
    );

    final minAngle = (time.minute + time.second / 60) * 6 * (pi / 180);
    final minPaint = Paint()
      ..color = AppColors.accentBlue
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      center,
      Offset(
        center.dx + (radius * 0.65) * sin(minAngle),
        center.dy - (radius * 0.65) * cos(minAngle),
      ),
      minPaint,
    );

    canvas.drawCircle(center, 5, Paint()..color = AppColors.accentBlue);
    canvas.drawCircle(center, 3, Paint()..color = AppColors.bgPrimary);
  }

  @override
  bool shouldRepaint(_ClockPainter old) => true;
}
