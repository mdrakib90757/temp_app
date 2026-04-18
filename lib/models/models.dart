class WorldCity {
  final String name;
  final String country;
  final String timezone;
  final String flagEmoji;
  final String tzCode;

  const WorldCity({
    required this.name,
    required this.country,
    required this.timezone,
    required this.flagEmoji,
    required this.tzCode,
  });
}

class BdDivision {
  final String name;
  final String banglaInitial;
  final int districtCount;
  final List<String> districts;

  const BdDivision({
    required this.name,
    required this.banglaInitial,
    required this.districtCount,
    required this.districts,
  });
}
