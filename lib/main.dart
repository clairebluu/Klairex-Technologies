import 'package:material_ui/material_ui.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'data.dart';
import 'pages.dart';
import 'widgets.dart';

void main() {
  usePathUrlStrategy(); // clean URLs like /about (needs the hosting rewrite in vercel.json)
  runApp(const KlairexApp());
}

const nav = [('Home', '/'), ('About', '/about'), ('Products', '/products'), ('Contact', '/contact')];

class KlairexApp extends StatelessWidget {
  const KlairexApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Klairex Technologies Ltd.',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: brand, scaffoldBackgroundColor: Colors.white),
        initialRoute: '/',
        onGenerateRoute: (s) {
          final pages = <String, WidgetBuilder>{
            '/': (_) => const HomePage(), '/about': (_) => const AboutPage(), '/products': (_) => const ProductsPage(),
           '/products/bluelife': (_) => const BlueLifePage(), '/contact': (_) => const ContactPage(),
            '/privacy': (_) => const LegalPage('Privacy Policy'), '/terms': (_) => const LegalPage('Terms of Service'),
          };
          final b = pages[s.name] ?? (_) => const NotFoundPage();
          return PageRouteBuilder(settings: s, transitionDuration: const Duration(milliseconds: 200),
              pageBuilder: (c, _, _) => Shell(child: b(c)), transitionsBuilder: (c, a, _, w) => FadeTransition(opacity: a, child: w));
        },
      );
}

class Shell extends StatelessWidget {
  final Widget child;
  const Shell({super.key, required this.child});
  @override
  Widget build(BuildContext c) {
    final wide = MediaQuery.sizeOf(c).width >= 800;
    void go(String r) => Navigator.pushReplacementNamed(c, r);
    final logo = InkWell(onTap: () => go('/'), child: const KLogo());
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white, surfaceTintColor: Colors.white, elevation: 0, scrolledUnderElevation: 1, titleSpacing: 24, title: logo,
          actions: wide
              ? [for (final n in nav) TextButton(onPressed: () => go(n.$2), child: Text(n.$1, style: const TextStyle(color: navy2))), const SizedBox(width: 8),
                  FilledButton(onPressed: () => go('/products/bluelife'), style: FilledButton.styleFrom(backgroundColor: brand), child: const Text('Explore Blue Life')), const SizedBox(width: 24)]
              : null),
      endDrawer: wide ? null : Drawer(child: ListView(padding: const EdgeInsets.all(16), children: [
            for (final n in [...nav, ('Explore Blue Life', '/products/bluelife')]) ListTile(title: Text(n.$1), onTap: () { Navigator.pop(c); go(n.$2); }),
          ])),
      body: SingleChildScrollView(child: Column(children: [child, const Footer()])),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});
  @override
  Widget build(BuildContext c) {
    Widget link(String t, String r) => TextButton(onPressed: () => Navigator.pushNamed(c, r), child: Text(t, style: const TextStyle(color: Colors.white70)));
    return Sec(dark: true, color: navy, Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const KLogo(white: true),
      const SizedBox(height: 10), const Text(tagline, style: TextStyle(color: Colors.white70)), const SizedBox(height: 16),
      Wrap(children: [for (final n in nav) link(n.$1, n.$2), link('Blue Life', '/products/bluelife'), link('Privacy Policy', '/privacy'), link('Terms of Service', '/terms')]),
      const SizedBox(height: 12), const Text('$email  |  $phone', style: TextStyle(color: Colors.white54, fontSize: 13)),
      
      const SizedBox(height: 16), const Text('© 2026 Klairex Technologies Ltd. All rights reserved.', style: TextStyle(color: Colors.white54, fontSize: 13)),
    ]));
  }
}
