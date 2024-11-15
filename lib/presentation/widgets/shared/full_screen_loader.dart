import 'package:flutter/material.dart';

// Este es el loader
class FullScreenLoader extends StatelessWidget {
  const FullScreenLoader({super.key});

  // con esto podremos ver nuestros mensajes
  Stream<String> getLoadingMessages() {
    final message = <String>[
      'Cargando peliculas',
      'Comprando palomitas de maiz',
      'Cargando populares',
      'Llamando a mi amigo',
      'Ya falta poco, espera pues oe...',
      'Esto esta tardando mas de lo esperado... se chingo :D'
    ]; 
    
    // aqui empezamos a mostrar la lista de mensajes cada 1200 milisegundo 
    return Stream.periodic(const Duration(milliseconds: 1200), (step) {
      return message[step];
    }).take(message.length);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Espere por favor...'),
          const SizedBox(
            height: 10,
          ),
          const CircularProgressIndicator(
            strokeWidth: 4,
          ),
          const SizedBox(
            height: 10,
          ),

          StreamBuilder(
            stream: getLoadingMessages(), 
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const Text('Cargando...');

              return Text( snapshot.data! );
            }
          ),

        ],
      ),
    );
  }
}
