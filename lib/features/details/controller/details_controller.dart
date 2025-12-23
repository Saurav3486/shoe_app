class DetailsController {
  // Data for sizes
  final Map<String, List<String>> sizeStandards = {
    "EU": ["38", "39", "40", "41", "42", "43"],
    "US": ["8", "8.5", "9", "9.5", "10", "11"],
    "UK": ["5", "5.5", "6", "6.5", "7", "8"],
  };

  List<String> getSizes(String standard) => sizeStandards[standard] ?? [];
}
