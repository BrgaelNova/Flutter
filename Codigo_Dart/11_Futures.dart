void main () {
  
  print('Inicio del programa');
  
  httpGet('http://asfasfafsafs.com/oijsjoisjn')
    .then
    ((value) 
       {
          print( value );
       })
     .catchError( (err) {
    print('Error: $err');
  });
  
  print('Fin del programa');
  
}

Future<String> httpGet (String url){

  //Lo dejamos como const ya que no lo vamos a modificar 
  return Future.delayed( const Duration(seconds: 1), () 
  { 
    throw 'Error en la peticion http';
    
    //return 'Respuesta de la peticion http';
  });                        
}