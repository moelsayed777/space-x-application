class Launch {
  final String id;
  final String name;
  final String date;
  final String? image;
  final String? details;

  Launch({
    required this.id,
    required this.name,
    required this.date,
    this.image,
    this.details,
  });

  factory Launch.fromJson(Map<String, dynamic> json) {
    return Launch(
      id: json['id'],
      name: json['name'],
      date: json['date_utc'] ?? '',
      image: json['links']['patch']['small'],
      details: json['details'] ?? 'No description available.',
    );
  }
}
