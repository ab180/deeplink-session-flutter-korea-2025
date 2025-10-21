import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Example App',
      routerConfig: GoRouter(
        routes: [
          GoRoute(
            path: '/:path(.*)?',
            builder: (context, state) => DeepLinkPage(
              url: state.uri.toString()
            ),
          ),
        ],
      ),
    );
  }
}

class DeepLinkPage extends StatelessWidget {
  final String url;

  const DeepLinkPage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Deep Link Page')),
      body: Center(
        child: Text(url, style: const TextStyle(fontSize: 20)),
      ),
    );
  }
}
