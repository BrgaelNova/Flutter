void main() {
  final Map<String, dynamic> Mascota = {
    'name': 'Mirru',
    'hp': 100,
    'isAlive': true,
    'abilities': <String>['Comer y ya...'],
    'sprites': {1: 'Mirru/front.png', 2: 'Mirru/back.png'},
  };

  print(Mascota);
  print('Nombre: ${Mascota['name']}');
  print('Nombre: ${Mascota['sprites']}');

//Aqui se mandan a imprimir los datos de los campos desigados
  print('Nombre: ${Mascota['sprites'][2]}');
  print('Nombre: ${Mascota['sprites'][1]}');
}
