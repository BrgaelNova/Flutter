void main() {
  final Map<String, dynamic> rawJson = {
    'name': 'Json',
    'instrument': 'Dinero',
    'isAlive': true 
  };
  
  
  final kessokuband = BandMember.fromJson(rawJson);

  // final kessokuBand = BandMember(
  //   isHungry: true,
  //   instrument: 'Guitar',
  //   name: 'Bocchi'
  // );

  print(kessokuband);
}

class BandMember {
  String name;
  String instrument;
  bool isHungry;

  BandMember({
    required this.name,
    required this.instrument,
    required this.isHungry,
  });

  BandMember.fromJson(Map<String, dynamic> json)
      : name = json['name'] ?? 'No name found',
        instrument = json['instrument'] ?? 'No instrument found',
        isHungry = json['isHungry'] ?? false; // Changed this line to a boolean default

  @override
  String toString() {
    // Usamos un ternario, si isHungry es true retorna SI!!!, caso contrario retorna Nah
    return '$name, $instrument, isHungry: ${isHungry ? 'SI!!!' : 'Nah'}';
  }
}