void main() {
  final numbers = [1, 2, 3, 4, 5, 5, 5, 6, 7, 8, 9, 9, 10];

  //Imprime la lista de numeros tal cual
  print('List: $numbers');

  //Recuperamos las lista orginal con el .toList
  print('Better List: ${numbers.toSet().toList()}');

  //Imprime la longitud
  print('Length: ${numbers.length}');

  //Imprime el valor de la casilla 0 del arreglo
  print('Index 0: ${numbers[0]}');

  //Otra forma de hacer el de arriba
  print('First: ${numbers.first}');

  //Imprime la lista pero esta vez al reves, pero lo hace como iterable
  print('Reversed: ${numbers.reversed}');

  final reversedNumbers = numbers.reversed;
  print('Iterable: ${reversedNumbers}');
  print('List: ${reversedNumbers.toList()}');
  print(
    'Set: ${reversedNumbers.toSet()}',
  ); //Imprime valores unicos de la lista, elimina duplicados

  //Where, permite hacer un filtro dentro de un listado
  final numbersGraterThan5 = numbers.where((int num) {
    return num > 5;
  });

  //Se manda a imprimir y lo metemos en una lista
  print('>5: ${numbersGraterThan5.toList()}');
}
