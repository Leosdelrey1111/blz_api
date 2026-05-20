import 'package:flutter/material.dart';

class MenuItems {
  final String title;
  final String subTitle;
  final String url;
  final IconData icon;

  const MenuItems({
    required this.title,
    required this.subTitle,
    required this.url,
    required this.icon,
  });
}

const appMenuItems = <MenuItems>[
  MenuItems(
    title: 'Botones',
    subTitle: 'varios botones en flutter',
    url: '/buttons',
    icon: Icons.smart_button_rounded,
  ),
  MenuItems(
    title: 'Tarjetas',
    subTitle: 'Un contenedor estilizado',
    url: '/cards',
    icon: Icons.credit_card,
  ),
];
