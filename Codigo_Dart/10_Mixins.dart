abstract class Animal {

}

abstract class Mamifero extends Animal{}
abstract class Ave extends Animal{}
abstract class Pez extends Animal{}

mixin Volador {
  void volar() => print('Puedo volar!!!');
}

mixin Caminante {
  void caminar() => print('Puedo caminar!!!');
}

mixin Nadador {
  void nadar() => print('Puedo nadar!!!');
}

//Los mixins son una forma de definir código que puede
//reutilizarse en múltiples jerarquías de clases.
//Su objetivo es proporcionar implementaciones masivas de miembros

//Aqui se usa el mixin con los with
//MAMIFEROS
class Delfin extends Mamifero with Nadador {}
class Murcielago extends Mamifero with Volador, Caminante {}
class Gato extends Mamifero with Caminante {}

//AVES
class Eren extends Ave with Caminante, Volador {}
class Pato extends Ave with Nadador, Caminante, Volador {}

//PECES
class Tiburon extends Pez with Nadador {}
class PezVolador extends Pez with Nadador, Volador {}


void main () {

  final flipper = Delfin();
  flipper.nadar();

  final batman = Murcielago();
  batman.caminar();
  batman.volar();

  final namor = Murcielago(); 
  namor.caminar();
  namor.volar();
}