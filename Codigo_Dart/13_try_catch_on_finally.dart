//El await solo se puede usar en metodos async

void main() async {
  print('Inicio del programa');

  try {
    //Intenta hacer esto si todo sale bien:
    final value = await httpGet('http://asfasfafsafs.com/oijsjoisjn');
    print('Exito: $value');
    
  } on Exception catch (err) {
    //Permite reaacionar basado en el tipo de Exception recibido
    print('Tenemos una Exception: $err');
    
  } catch (err) {
    //Y si sale mal:
    print('Tenemos un error: $err');
    
  } finally {
    //Siempre se ejecuta esto sin importar si hace o no lo de arriba
    print('Fin del try and catch');
    
  }

  print('Fin del programa');
}

//Los Future son operaciones que se completaran en el futuro
//Async es para que un metodo retorne un Future
Future<String> httpGet(String url) async {
  
  //El await es esperar a que el FUture se realice y cuando se realice
  //se realiza la instrucción del return
  await Future.delayed(const Duration(seconds: 1));

  throw Exception('No hay parametros en la URL');

  //throw 'Error en la petición';
  //return 'Petición http valida';
}
