void main() {
  final kessokuBand = BandMember(name: 'Bocchi', instrument: 'Guitar');

  //Imprimir valores
  print(kessokuBand);
  print(kessokuBand.name);
  print(kessokuBand.instrument);
}

//Instancia de clase
class BandMember {
  String name;
  String instrument;

  //Construcor mejor forma
  BandMember({
    required this.name, 
    this.instrument = 'Sin instrumento'
    });

  //Constructor 2da forma
  //BandMember(String pName, String pInstrument)
  //: name = pName,
  //instrument = pInstrument;
  
  //Sobreescribimos el comportamiento nativo del toString
  @override
  String toString(){
    return '$name - $instrument';
  }
}