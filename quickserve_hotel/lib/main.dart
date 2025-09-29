import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quickserve_hotel/models/cart.dart';
import 'package:quickserve_hotel/views/hello_stateless.dart';
import 'package:quickserve_hotel/views/hello_stateful.dart';
import 'package:quickserve_hotel/views/home_cupertino.dart';
import 'package:quickserve_hotel/views/home_material.dart';
import 'package:quickserve_hotel/views/demos/demo_hub.dart';
import 'package:quickserve_hotel/views/demos/demos.dart';

void main() {
  runApp(const QuickServeApp());
}

class QuickServeApp extends StatelessWidget {
  const QuickServeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartModel()),
        ChangeNotifierProvider(create: (_) => OrderState()),
      ],
      child: MaterialApp(
        title: 'QuickServe Hotel',
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)),
        initialRoute: '/',
        routes: {
          '/': (context) => const HomeMaterialScreen(),
          '/helloStateless': (context) => const HelloStatelessScreen(),
          '/helloStateful': (context) => const HelloStatefulScreen(),
          '/cupertino': (context) => const HomeCupertinoScreen(),
          '/demos': (context) => const DemoHubScreen(),
          '/demo1': (context) => const Demo1RowEqualSpacing(),
          '/demo2': (context) => const Demo2CenteredButtons(),
          '/demo3': (context) => const Demo3ContainerStyling(),
          '/demo4': (context) => const Demo4ProfileCard(),
          '/demo5': (context) => const Demo5ExpandedRow(),
          '/demo6': (context) => const Demo6NavBarRow(),
          '/demo7': (context) => const Demo7StackBackground(),
          '/demo8': (context) => const Demo8FlexibleColumn(),
          '/demo9': (context) => const Demo9ChatBubble(),
          '/demo10': (context) => const Demo10GridLike(),
        },
      ),
    );
  }
}
