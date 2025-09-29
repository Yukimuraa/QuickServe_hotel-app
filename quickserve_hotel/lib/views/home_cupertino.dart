import 'package:flutter/cupertino.dart';

class HomeCupertinoScreen extends StatelessWidget {
  const HomeCupertinoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text('QuickServe - iOS')),
      child: Center(child: Text('Same UI with Cupertino widgets')),
    );
  }
}



