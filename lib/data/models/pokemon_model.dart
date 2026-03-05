class Pokemon {
  final String name;
  final String image;
  final int baseExperience;
  final List abilities;
  final String sound;

  Pokemon({
    required this.name,
    required this.image,
    required this.baseExperience,
    required this.abilities,
    required this.sound,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    return Pokemon(
      name: json["name"],
      image: json["sprites"]["front_default"],
      baseExperience: json["base_experience"],
      abilities: json["abilities"],
      sound: json["cries"]["latest"],
    );
  }
}