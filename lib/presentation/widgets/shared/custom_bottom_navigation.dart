import 'package:flutter/material.dart';

class CustomBottomNavigation extends StatelessWidget {
  const CustomBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      elevation: 0,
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