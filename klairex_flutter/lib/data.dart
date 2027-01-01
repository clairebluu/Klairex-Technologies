import 'package:material_ui/material_ui.dart';
import 'dart:ui' show Color;

const brand = Color(0xFF087BFF), navy = Color(0xFF071329), navy2 = Color(0xFF101B35);
const mist = Color(0xFFF5F7FB), accent = Color(0xFF3478F6);

// PLACEHOLDERS: replace with real details.
const email = 'klairextechnologies@gmail.com', phone = '+234 802 369 1146';
const tagline = 'Building technology for a better tomorrow.';
// Contact form endpoint (e.g. a Formspree URL). Set at build: --dart-define=CONTACT_ENDPOINT=https://...
const contactEndpoint = String.fromEnvironment('CONTACT_ENDPOINT');

class Product {
  final String name, tagline, description, status, route, storeUrl;
  final List<String> features;
  const Product(this.name, this.tagline, this.description, this.status, this.route, this.features, {this.storeUrl = ''});
}

// ADD NEW PRODUCTS HERE: they show up on the Products page automatically.
const products = [
  Product(
    'BlueLife', 'Build better days. Create a better life.',
    'BlueLife is an all-in-one wellness and productivity application designed to help people build better habits, organize their daily activities, track their progress, and create a more balanced lifestyle.',
    'Available for Android', '/products/bluelife',
    ['Habit tracking', 'Daily tasks and planning', 'Positive affirmations', 'Goals and progress tracking', 'Mood tracking', 'Journal and gratitude', 'Notifications and reminders', 'Personal profile and settings'],
    storeUrl: '', // paste the Google Play link here when BlueLife is published
  ),
];
