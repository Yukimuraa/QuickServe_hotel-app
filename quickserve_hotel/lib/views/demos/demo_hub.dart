import 'package:flutter/material.dart';

class DemoHubScreen extends StatelessWidget {
  const DemoHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final demos = <_DemoItem>[
      _DemoItem('1. Row with equal spacing', '/demo1'),
      _DemoItem('2. Centered buttons in Column', '/demo2'),
      _DemoItem('3. Container padding/margin/bg', '/demo3'),
      _DemoItem('4. Profile card layout', '/demo4'),
      _DemoItem('5. Expanded two containers', '/demo5'),
      _DemoItem('6. Navigation bar with Row', '/demo6'),
      _DemoItem('7. Stack with background + FAB', '/demo7'),
      _DemoItem('8. Flexible inside Column', '/demo8'),
      _DemoItem('9. Chat bubble UI', '/demo9'),
      _DemoItem('10. Grid-like with Row+Column', '/demo10'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Layout Demos')),
      body: ListView.separated(
        itemCount: demos.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = demos[index];
          return ListTile(
            title: Text(item.title),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.pushNamed(context, item.route),
          );
        },
      ),
    );
  }
}

class _DemoItem {
  final String title;
  final String route;
  const _DemoItem(this.title, this.route);
}


