import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomBottomNavigation extends StatelessWidget {
  const CustomBottomNavigation({super.key});

  // Funcion para mover el icono
  int getCurrentIndex (BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();
  
    switch(location) {
      case '/':
        return 0;

      case '/categories':
        return 1;

      case '/favorites':
        return 2;
      
      default:
        return 0;

    }
  }

  // Funcion para el boton de navegacion
  void onItemTapped (BuildContext context, int idx) {
    switch(idx) {
      case 0:
        context.go('/');
      break;

      case 1:
        context.go('/');
      break;

      case 2:
        context.go('/favorites');
      break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      elevation: 0,

      currentIndex: getCurrentIndex(context),

      // Aqui usamos la funcion de navegacion
      onTap: (value) => onItemTapped(context, value),

      selectedItemColor: Colors.blue.shade200,
      unselectedItemColor: Colors.grey.shade600,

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

      ],

    );
  }
}