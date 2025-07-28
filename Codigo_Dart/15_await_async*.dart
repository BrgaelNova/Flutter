void main () {
  emitNumbers().listen((value){
    print('Stream value: $value');
  });
}

//El async* retorna un stream
Stream<int> emitNumbers() async* {
  
  final valuesToEmit = [1,2,3,4,5];
  
  for (int i in valuesToEmit)
  {
    await Future.delayed(const Duration(seconds: 1)); 
    
    //yield es literalmente un return dentro de un for 
    yield i;
  }
  
}