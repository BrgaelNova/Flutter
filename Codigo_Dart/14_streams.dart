void main () {
  //Para emitir valores se necesita ser escuchado con el .listen
  emitNumbers().listen( (value){
    print('Stream value: $value');
  });
}

//Los streams son un flujo de informacion de emision de valores de forma 
//periodica, una vez o nunca
Stream<int> emitNumbers() {
  
  //Se necesita especificar que tipo de valores retorna
  //En este caso retorna enteros <int>
  return Stream.periodic(const Duration(seconds: 1), (value) {
    //print('Desde periodic');
    return value;
  }).take(5);
  //.take es la cantidad de veces que queremos que emitan los valores
}