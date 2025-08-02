class Rocket {
  final String id;
  final String name;
  final String? image;
  final String height;
  final String mass;
  final String firstFlight;

  Rocket({
    required this.id,
    required this.name,
    required this.image,
    required this.height,
    required this.mass,
    required this.firstFlight,
  });

  factory Rocket.fromJson(Map<String, dynamic> json) {
    return Rocket(
      id: json['id'],
      name: json['name'],
      image: (json['flickr_images'] as List).isNotEmpty
          ? json['flickr_images'][0]
          : null,
      height: "${json['height']['meters']} m",
      mass: "${json['mass']['kg']} kg",
      firstFlight: json['first_flight'],
    );
  }
}
