void main() {
  
  final windPlant = WindPlant( initialEnergy : 100 );
  final nuclearPlant = NuclearPlant( energyLeft : 1000 );
  
  print('Wind: ${chargePhone (windPlant)}');
  print('Nuclear: ${chargePhone (nuclearPlant)}');
}


double chargePhone( EnergyPlant plant ){
  
  if( plant.energyLeft < 10){
    throw Exception('Not enough energy');
  }
  
  return plant.energyLeft - 10;
}

//Define un conjunto fijo de elementos, en este caso: plantas
enum PlantType { nuclear, wind, water }

abstract class EnergyPlant {
 
  double energyLeft;
  final PlantType type; //nuclear, wind, water

  EnergyPlant({

    //Se definen propiedades que todas las clases hijas deben de tener
    required this.energyLeft, 
    required this.type  
  });
  
  //Este metodo abstracto tambien las clases hijas lo deben de tener 
  void consumeEnergy (double amount);  
}

//extends hereda de una superclase
class WindPlant extends EnergyPlant {
  
  WindPlant({ required double initialEnergy })
    
    //Super inicializa los atributos heredades de la super clase
    :super(energyLeft: initialEnergy, type: PlantType.wind);
  
  @override
  void consumeEnergy (double amount){
    energyLeft -= amount;
  }
}

//Implements se compromete a proveer una implementación 
//para absolutamente todos los miembros (propiedades y métodos) 
//abstractos y no abstractos de la clase que está implementando
class NuclearPlant implements EnergyPlant{
  
  @override
  double energyLeft;
  
  @override
  final PlantType type = PlantType.nuclear;
  
  NuclearPlant({ required this.energyLeft });
  
  @override
  void consumeEnergy (double amount){
    energyLeft -= (amount * 0.5);
  }
}