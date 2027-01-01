import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;
import 'data.dart';

class KMark extends StatelessWidget {
  final double size; final bool white;
  const KMark({super.key, this.size = 36, this.white = false});
  @override
  Widget build(BuildContext c) => Image.asset(white ? 'assets/klairex_mark_white.png' : 'assets/klairex_mark.png', height: size, semanticLabel: 'Klairex logo');
}

class KLogo extends StatelessWidget {
  final bool white; final double height;
  const KLogo({super.key, this.white = false, this.height = 34});
  @override
  Widget build(BuildContext c) => Row(mainAxisSize: MainAxisSize.min, children: [
        KMark(size: height, white: white), SizedBox(width: height * .3),
        Image.asset(white ? 'assets/klairex_wordmark_white.png' : 'assets/klairex_wordmark.png', height: height * .42)]);
}
class Wrap1 extends StatelessWidget {
  final Widget child;
  const Wrap1(this.child, {super.key});
  @override
  Widget build(BuildContext c) => Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1100),
      child: Padding(padding: const EdgeInsets.symmetric(horizontal: 24), child: child)));
}

class Sec extends StatelessWidget {
  final Color? color; final Widget child; final bool dark;
  const Sec(this.child, {super.key, this.color, this.dark = false});
  @override
  Widget build(BuildContext c) => Container(width: double.infinity, color: color, padding: const EdgeInsets.symmetric(vertical: 72),
      child: Wrap1(DefaultTextStyle.merge(style: TextStyle(color: dark ? Colors.white : navy2), child: child)));
}

TextStyle h1(BuildContext c) => TextStyle(fontSize: MediaQuery.sizeOf(c).width < 700 ? 34 : 56, fontWeight: FontWeight.w800, height: 1.1);
TextStyle h2(BuildContext c) => TextStyle(fontSize: MediaQuery.sizeOf(c).width < 700 ? 26 : 36, fontWeight: FontWeight.w700, height: 1.2);
const lead = TextStyle(fontSize: 18, height: 1.6, color: Color(0xFF64748B));

class Btn extends StatelessWidget {
  final String label, route; final bool primary;
  const Btn(this.label, this.route, {super.key, this.primary = true});
  @override
  Widget build(BuildContext c) {
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(30));
    final pad = const EdgeInsets.symmetric(horizontal: 26, vertical: 18);
    void go() => Navigator.pushNamed(c, route);
    return primary
        ? FilledButton(onPressed: go, style: FilledButton.styleFrom(backgroundColor: brand, shape: shape, padding: pad), child: Text(label))
        : OutlinedButton(onPressed: go, style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white54), shape: shape, padding: pad), child: Text(label));
  }
}

class Card1 extends StatelessWidget {
  final Widget child; final double width;
  const Card1(this.child, {super.key, this.width = 250});
  @override
  Widget build(BuildContext c) => SizedBox(width: width, child: Card(elevation: 0, color: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: const BorderSide(color: Color(0xFFE2E8F0))),
      child: Padding(padding: const EdgeInsets.all(24), child: child)));
}

class ProductCard extends StatelessWidget {
  final Product p;
  const ProductCard(this.p, {super.key});
  @override
  Widget build(BuildContext c) => Card1(width: 520, Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const KMark(size: 44), const SizedBox(width: 12),
          Expanded(child: Text(p.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
          Chip(label: Text(p.status), backgroundColor: const Color(0xFFEFF6FF), side: BorderSide.none),
        ]),
        const SizedBox(height: 14), Text(p.description, style: const TextStyle(color: Color(0xFF64748B), height: 1.5)),
        const SizedBox(height: 14),
        ...p.features.take(6).map((f) => Padding(padding: const EdgeInsets.only(bottom: 4), child: Row(children: [const Icon(Icons.check, size: 16, color: brand), const SizedBox(width: 8), Text(f)]))),
        const SizedBox(height: 18), Btn('Visit Product', p.route),
      ]));
}

class PhoneMock extends StatelessWidget {
  const PhoneMock({super.key});
  @override
  Widget build(BuildContext c) => Semantics(label: 'Illustration of the Blue Life app interface', child: Container(width: 230, padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: navy2, borderRadius: BorderRadius.circular(36), boxShadow: const [BoxShadow(color: Color(0x33087BFF), blurRadius: 40)]),
      child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: mist, borderRadius: BorderRadius.circular(28)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Today', style: TextStyle(fontSize: 12, color: Colors.grey)),
            const Text('Build better days', style: TextStyle(fontWeight: FontWeight.bold, color: navy2)),
            for (final h in ['Morning routine', 'Drink water', 'Gratitude journal'])
              Container(margin: const EdgeInsets.only(top: 10), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: Row(children: [const Icon(Icons.circle, size: 14, color: accent), const SizedBox(width: 10), Text(h, style: const TextStyle(color: navy2, fontSize: 13))])),
            const SizedBox(height: 14), const LinearProgressIndicator(value: .66, color: accent, backgroundColor: Color(0xFFE2E8F0)),
            const SizedBox(height: 8), const Text('Illustrative mockup', style: TextStyle(fontSize: 11, color: Colors.grey)), const SizedBox(height: 24),
          ]))));
}

class ContactForm extends StatefulWidget {
  const ContactForm({super.key});
  @override
  State<ContactForm> createState() => _CF();
}

class _CF extends State<ContactForm> {
  final _k = GlobalKey<FormState>();
  final _n = TextEditingController(), _e = TextEditingController(), _s = TextEditingController(), _m = TextEditingController(), _trap = TextEditingController();
  bool _busy = false; String? _msg; bool _ok = false; DateTime? _last;

  Future<void> _send() async {
    if (!_k.currentState!.validate()) return;
    if (_trap.text.isNotEmpty) return; // honeypot: bots only
    if (_last != null && DateTime.now().difference(_last!).inSeconds < 30) { setState(() { _ok = false; _msg = 'Please wait before sending again.'; }); return; }
    if (contactEndpoint.isEmpty) { setState(() { _ok = false; _msg = 'The contact form is not configured yet. Please email us directly.'; }); return; }
    setState(() => _busy = true);
    try {
      final r = await http.post(Uri.parse(contactEndpoint), headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
          body: jsonEncode({'name': _n.text.trim(), 'email': _e.text.trim(), 'subject': _s.text.trim(), 'message': _m.text.trim()}));
      final ok = r.statusCode >= 200 && r.statusCode < 300;
      if (ok) { _last = DateTime.now(); _k.currentState!.reset(); for (final t in [_n, _e, _s, _m]) { t.clear(); } }
      setState(() { _ok = ok; _msg = ok ? 'Thank you. Your message has been sent.' : 'Message could not be sent. Please try again later.'; });
    } catch (_) { setState(() { _ok = false; _msg = 'Network error. Please try again.'; }); }
    setState(() => _busy = false);
  }

  Widget _f(String l, TextEditingController t, String? Function(String) v, {int lines = 1, TextInputType? kb}) => Padding(padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(controller: t, maxLines: lines, keyboardType: kb, decoration: InputDecoration(labelText: l, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))), validator: (x) => v(x?.trim() ?? '')));

  @override
  Widget build(BuildContext c) => Form(key: _k, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _f('Full name', _n, (v) => v.length < 2 ? 'Please enter your name' : null),
        _f('Email address', _e, (v) => RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v) ? null : 'Enter a valid email', kb: TextInputType.emailAddress),
        _f('Subject', _s, (v) => v.length < 3 ? 'Please enter a subject' : null),
        _f('Message', _m, (v) => v.length < 10 ? 'Message is too short' : (v.length > 3000 ? 'Message is too long' : null), lines: 6),
        Offstage(child: TextField(controller: _trap)),
        FilledButton(onPressed: _busy ? null : _send, style: FilledButton.styleFrom(backgroundColor: brand, padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18)), child: Text(_busy ? 'Sending...' : 'Send message')),
        if (_msg != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(_msg!, style: TextStyle(color: _ok ? Colors.green[700] : Colors.red[700]))),
      ]));
}
