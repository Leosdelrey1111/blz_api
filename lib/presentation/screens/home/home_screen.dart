import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hello_app/config/menu/menu_items.dart';
import 'package:hello_app/widget/side_menu.dart';

class HomeScreen extends StatelessWidget {
  static const String name = 'HomeScreen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      appBar: AppBar(title: Text('Home Screen')),
      body: _HomeView(),
      drawer: SideMenu(scaffoldKey: scaffoldKey),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: appMenuItems.length,
      itemBuilder: (context, index) {
        final menuItem = appMenuItems[index];

        return _CustomeListTitle(menuItem: menuItem);
      },
    );
  }
}

class _CustomeListTitle extends StatelessWidget {
  final MenuItems menuItem;

  const _CustomeListTitle({required this.menuItem});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      leading: Icon(menuItem.icon, color: colors.primary),
      trailing: Icon(Icons.arrow_forward_ios_outlined),
      title: Text(menuItem.title),
      subtitle: Text(menuItem.subtitle),
      onTap: () {
        //FIXME: Cambiar pantalla
        // Navigator.of(
        //   context,
        // ).push(MaterialPageRoute(builder: (context) => ButtonsScreen()));
        context.push(menuItem.url);
      },
    );
  }
}
