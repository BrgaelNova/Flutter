void main() {
  //Mandamos a llamar las funciones/metodos
  print(saludo());
  print(hungry());
  print('Suma: ${addTwoNumbers(10, 20)}');
  print('Suma: ${addTwoNumbersLambda(10, 20)}');
  print('Suma opcional (con b=0): ${addTwoNumbersOptional(5)}');
  print('Suma opcional (con b=10): ${addTwoNumbersOptional(5, 10)}');

  print('');
  
  // Esta línea llama a la función `greetPerson`.
  // La función `greetPerson` está definida con parámetros con nombre, donde `name` es obligatorio (`required`)
  // y `message` es opcional, con un valor por defecto de 'Hola'.
  // Aquí, se le pasan ambos parámetros: `name` como 'Bryan' y `message` como 'Hi'.
  // El valor explícito de `message` ('Hi') sobrescribe el valor por defecto.
  // Por lo tanto, la función retorna y se imprime 'Hi, Bryan'.
  print(greetPerson(name: 'Bryan', message: 'Hi'));

  // El parámetro `message` es opcional y tiene un valor por defecto de 'Hola'.
  // Llamada a `greetPerson` sin especificar el `message`.
  // Aquí, `message` usará su valor por defecto ('Hola').
  print('Ejemplo de parámetro opcional (message con valor por defecto): ${greetPerson(name: 'Alice')}');

  // Llamada a `greetPerson` especificando un `message` diferente.
  // Aquí, `message` tomará el valor 'Buenos días', sobrescribiendo el valor por defecto.
  print('Ejemplo de parámetro opcional (message con valor explícito): ${greetPerson(name: 'Charlie', message: 'Buenos días')}');
}

//Forma tradicional
String saludo() {
  return 'Hola jaskdlasdajnsbas';
}

//Funcion Lambda o de flecha
String hungry() => 'Tengo hambre';

//Forma tradicional
int addTwoNumbers(int a, int b) {
  return a + b;
}

//Forma Lambda
int addTwoNumbersLambda(int a, int b) => a + b;

// El parámetro `[int b = 0]` indica que `b` es un parámetro posicional opcional.
// Si no se proporciona un valor para `b` al llamar la función,
// tomará el valor por defecto de `0`.
// Si se proporciona un valor, ese valor será utilizado.
int addTwoNumbersOptional(int a, [int b = 0]) => a + b;

//Encerrar los parametros en {} hace que sean opcionales
//required es una palabra reservada que permite hacer que el parametro sea obligatorio
String greetPerson({required String name, String message = 'Hola'}) {
  return '$message, $name';
}