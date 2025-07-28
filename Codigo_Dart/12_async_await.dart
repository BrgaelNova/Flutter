//El await solo se puede usar en metodos async

void main() async {
  print('Inicio del programa');

  try {
    //Intenta hacer esto:
    final value = await httpGet('http://asfasfafsafs.com/oijsjoisjn');
    print( value );
    
  } catch (err) { //Y si sale mal:
    
     print ('Tenemos un error: $err');
  }
  
  print('Fin del programa');
}

//Los Future son operaciones que se completaran en el futuro
//Async es para que un metodo retorne un Future
Future<String> httpGet(String url) async {
  
  //El await es esperar a que el FUture se realice y cuando se realice
  //se realiza la instrucción del return
  await Future.delayed(const Duration(seconds: 1));
  return 'Petición http valida';
}
