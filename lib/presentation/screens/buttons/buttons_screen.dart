import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ButtonsScreen extends StatelessWidget {
  static const String name = 'ButtonsScreen';

  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Buttones')),
      floatingActionButton: FloatingActionButton.extended(
        label: Text('regresar'),
        icon: Icon(Icons.add),
        onPressed: () => context.pop(),
      ),
      body: _buttonsView(),
    );
  }
}

class _buttonsView extends StatelessWidget {
  const _buttonsView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        spacing: 10,
        alignment: WrapAlignment.center,
        children: [
          ElevatedButton(onPressed: () {}, child: Text('Elevated')),
          ElevatedButton(onPressed: null, child: Text('Elevated Disabled')),
          ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.add),
            label: Text('Elevated Icon'),
          ),

          FilledButton(onPressed: () {}, child: Text('Filled')),
          FilledButton.icon(
            onPressed: () {},
            label: Text('filled Icon'),
            icon: Icon(Icons.terminal),
          ),

          OutlinedButton(onPressed: () {}, child: Text('Outlined')),
          OutlinedButton.icon(
            onPressed: () {},
            label: Text('Outlined Icon'),
            icon: Icon(Icons.terminal),
          ),

          TextButton(onPressed: () {}, child: Text('Text')),
          TextButton.icon(
            onPressed: () {},
            label: Text('Text Icon'),
            icon: Icon(Icons.terminal),
          ),

          IconButton(onPressed: () {}, icon: Icon(Icons.star)),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.minimize),
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.white),
              iconColor: WidgetStatePropertyAll(Colors.green),
            ),
          ),
        ],
      ),
    );
  }
}
