# Klairex website (Flutter web)
Setup (once): install Flutter (docs.flutter.dev), then in this folder run `flutter create . --platforms web --project-name klairex_website`, say no to overwriting, then restore web/index.html from this project if replaced.
Run: `flutter pub get` then `flutter run -d chrome`
Build: `flutter build web --release --dart-define=CONTACT_ENDPOINT=https://formspree.io/f/YOUR_ID`
Deploy: Vercel needs a prebuilt folder: build/web plus vercel.json. Run `cd build/web && cp ../../vercel.json . && npx vercel --prod`. Or use Firebase Hosting / Netlify / Cloudflare Pages.
Domain: add it in your host's dashboard, then add the DNS records it shows. Replace YOUR-DOMAIN in web/robots.txt and web/sitemap.xml.
Content: edit lib/data.dart (contact details, products, Play Store link) and lib/pages.dart (page text). New product: add to `products`, then add a page and route in main.dart.
