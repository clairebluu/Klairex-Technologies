import 'package:material_ui/material_ui.dart';
import 'data.dart';
import 'widgets.dart';

Widget hero(BuildContext c, String title, [String? sub]) => Sec(dark: true, color: navy, Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: h1(c)), if (sub != null) ...[const SizedBox(height: 16), Text(sub, style: lead.copyWith(color: Colors.white70))]]));

Widget cards(List<(String, String)> items) => Wrap(spacing: 20, runSpacing: 20, children: [
      for (final i in items) Card1(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(i.$1, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)), if (i.$2.isNotEmpty) ...[const SizedBox(height: 8), Text(i.$2, style: const TextStyle(color: Color(0xFF64748B), height: 1.5))]]))]);

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext c) {
    final p = products.first;
    return Column(children: [
      Sec(dark: true, color: navy, Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('KLAIREX TECHNOLOGIES', style: TextStyle(color: accent, letterSpacing: 4, fontWeight: FontWeight.w600)), const SizedBox(height: 18),
        Text(tagline, style: h1(c)), const SizedBox(height: 20),
        const Text('We build innovative digital products and technology solutions designed to simplify everyday life, empower people, and shape a better digital future.', style: TextStyle(fontSize: 18, color: Colors.white70, height: 1.6)),
        const SizedBox(height: 32), const Wrap(spacing: 14, runSpacing: 14, children: [Btn('Explore Our Products', '/products'), Btn('Get in Touch', '/contact', primary: false)]),
      ])),
      Sec(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Technology with purpose. Innovation with impact.', style: h2(c)), const SizedBox(height: 16),
        const Text('Klairex Technologies Ltd is a technology company focused on creating innovative digital products and solutions. We believe technology should do more than exist — it should solve problems, improve experiences, and make everyday life better.', style: lead)])),
      Sec(color: mist, Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('What we do', style: h2(c)), const SizedBox(height: 28), cards(const [
        ('Software Development', 'Building modern applications and software solutions designed around real-world needs.'),
        ('Digital Products', 'Creating useful digital products that improve productivity, organization, and everyday experiences.'),
        ('Technology Innovation', 'Exploring new technologies and developing smarter ways to solve problems.'),
        ('Digital Experiences', 'Designing intuitive, accessible, and user-friendly digital experiences.')])])),
      Sec(Wrap(spacing: 48, runSpacing: 32, crossAxisAlignment: WrapCrossAlignment.center, children: [
        SizedBox(width: 540, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Meet Blue Life', style: h2(c)), const SizedBox(height: 8), const Text('Our first step towards a better digital lifestyle.', style: TextStyle(fontSize: 20, color: accent)),
          const SizedBox(height: 16), Text(p.description, style: lead), const SizedBox(height: 16),
          for (final f in p.features) Text('•  $f'), const SizedBox(height: 24), const Btn('Explore Blue Life', '/products/bluelife')])),
        const PhoneMock()])),
      Sec(color: mist, Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Built around people. Driven by innovation.', style: h2(c)), const SizedBox(height: 28),
        cards(const [('Purposeful Innovation', ''), ('User-Centred Design', ''), ('Continuous Improvement', '')])])),
      Sec(Column(children: [Text('The future is built, one idea at a time.', style: h2(c), textAlign: TextAlign.center), const SizedBox(height: 16),
        const Text('We envision a future where technology makes life simpler, opportunities more accessible, and meaningful innovation available to everyone.', style: lead, textAlign: TextAlign.center)])),
      Sec(dark: true, color: navy, Column(children: [Text("Let's build something meaningful.", style: h2(c), textAlign: TextAlign.center), const SizedBox(height: 12),
        const Text("Have an idea, a question, or an opportunity to collaborate? We'd love to hear from you.", style: TextStyle(color: Colors.white70), textAlign: TextAlign.center), const SizedBox(height: 24), const Btn('Contact Klairex', '/contact')])),
    ]);
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override
  Widget build(BuildContext c) => Column(children: [
        hero(c, 'About Klairex', 'Klairex Technologies Ltd. is a technology company focused on creating innovative digital products and solutions that make everyday life better.'),
        Sec(cards(const [
          ('Our story', 'Klairex is an ambitious, growing technology company. Our first product, Blue Life, marks the beginning of a broader portfolio of digital products.'),
          ('Our mission', 'To design, develop, and deliver practical digital products and technology solutions that solve real-world problems through innovation, simplicity, and thoughtful engineering.'),
          ('Our vision', 'To build innovative, accessible, and reliable technology solutions that improve everyday life, empower individuals, and create opportunities for a better digital future.'),
          ('Our approach to technology', 'We start with a real problem, design around the people experiencing it, and keep refining.'),
          ('Our long-term ambition', 'To grow Klairex into a global technology brand with a family of products people trust.')])),
        Sec(color: mist, Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Our values', style: h2(c)), const SizedBox(height: 24), cards(const [
          ('Innovation', 'We explore better ways to solve problems.'), ('Integrity', 'We are honest and transparent.'), ('Simplicity', 'We make products clear and intuitive.'),
          ('Excellence', 'We care about quality.'), ('Customer Focus', 'We build around the people who use our products.'), ('Continuous Growth', 'We keep learning and improving.')])])),
      ]);
}

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});
  @override
  Widget build(BuildContext c) => Column(children: [hero(c, 'Our Products', 'Practical digital products built with simplicity and care.'),
        Sec(Wrap(spacing: 24, runSpacing: 24, children: [for (final p in products) ProductCard(p)]))]);
}

class BlueLifePage extends StatelessWidget {
  const BlueLifePage({super.key});
  @override
  Widget build(BuildContext c) {
    final p = products.first;
    const faqs = [('What is Blue Life?', 'An all-in-one wellness and productivity companion for habits, planning, mood and reflection.'), ('Who is it for?', 'Anyone who wants to improve habits, productivity, organization and well-being.'), ('How do I get updates?', 'Use our contact page and we will get back to you.')];
    return Column(children: [
      Sec(dark: true, color: navy2, Wrap(spacing: 48, runSpacing: 32, crossAxisAlignment: WrapCrossAlignment.center, children: [
        SizedBox(width: 540, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('A KLAIREX PRODUCT', style: TextStyle(color: accent, letterSpacing: 3)), const SizedBox(height: 12), Text('Blue Life', style: h1(c)), const SizedBox(height: 8),
          Text(p.tagline, style: const TextStyle(fontSize: 22, color: accent)), const SizedBox(height: 16), Text(p.description, style: const TextStyle(color: Colors.white70, height: 1.6))])),
        const PhoneMock()])),
      Sec(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Everything for a more balanced day', style: h2(c)), const SizedBox(height: 24), cards([for (final f in p.features) (f, '')])])),
      Sec(color: mist, Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Benefits', style: h2(c)), const SizedBox(height: 16),
        const Text('•  Build habits that last\n•  Keep daily plans in one place\n•  See your progress over time\n•  Reflect with mood and journaling', style: TextStyle(height: 1.9, fontSize: 16))])),
      Sec(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Frequently asked questions', style: h2(c)), const SizedBox(height: 16),
        for (final f in faqs) ExpansionTile(title: Text(f.$1, style: const TextStyle(fontWeight: FontWeight.w600)), childrenPadding: const EdgeInsets.all(16), expandedAlignment: Alignment.centerLeft, children: [Text(f.$2)])])),
      Sec(dark: true, color: navy, Column(children: [Text('Availability', style: h2(c)), const SizedBox(height: 12),
        // Download button appears only when storeUrl is set in data.dart; no fake links.
        const Text('Blue Life is currently in development. The download link will appear here once it is available.', style: TextStyle(color: Colors.white70), textAlign: TextAlign.center)])),
    ]);
  }
}

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});
  @override
  Widget build(BuildContext c) => Column(children: [hero(c, 'Contact Klairex', "Have an idea, a question, or an opportunity to collaborate? We'd love to hear from you."),
        Sec(Wrap(spacing: 48, runSpacing: 32, children: [const SizedBox(width: 560, child: ContactForm()),
          const SizedBox(width: 320, child: Text('Email: $email\nPhone: $phone', style: TextStyle(height: 1.8, color: Color(0xFF64748B))))]))]);
}

class LegalPage extends StatelessWidget {
  final String title;
  const LegalPage(this.title, {super.key});
  @override
  Widget build(BuildContext c) => Sec(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: h1(c)), const SizedBox(height: 12),
        const Text('Last updated: December 2026. Draft template: have it reviewed by a legal professional before relying on it.', style: TextStyle(color: Colors.grey)), const SizedBox(height: 20),
        const Text('This page is a starting template for Klairex Technologies Ltd. and must be completed with your legal details. Contact-form messages are used only to reply to you. Update this text if you add analytics, accounts or other services.', style: lead)]));
}

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});
  @override
  Widget build(BuildContext c) => Sec(Column(children: [Text('404', style: h1(c)), const SizedBox(height: 8), const Text('Page not found', style: lead), const SizedBox(height: 24), const Btn('Back home', '/')]));
}
