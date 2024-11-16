import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomBottomNavigation extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNavigation({
    super.key,
    required this.currentIndex,
  });

  void onItemTapped(BuildContext context, int index) {

    switch(index) {
      case 0:
        context.go('/home/0');
        break;
      
      case 1:
        context.go('/home/1');
        break;

      case 2:
        context.go('/home/2');
        break;

    }

  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      elevation: 0,

      // Mueve el icono de navegacion
      currentIndex: currentIndex,

      // Mueve las pantallas del boton de navegacion
      onTap: (value) => onItemTapped(context, value),

      // Esto les da el nombre y icono al boton de navegacion
      items: const [

        BottomNavigationBarItem(
          icon: Icon(Icons.home_max),
          label: 'Inicion'
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.label_outline), 
          label: 'Categoria'
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_outlined), 
          label: 'Favoritos'
        ),

      ]
    );
  }
}