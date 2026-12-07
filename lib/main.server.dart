/// Server entry point: pre-renders every page as static HTML.
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import 'app.dart';
import 'main.server.options.dart';
import 'routing/app_routes.dart';

void main() {
  Jaspr.initializeApp(options: defaultServerOptions);

  runApp(
    Document(
      title: PageTitles.site,
      meta: {
        'description': 'Jeremiah Kehinde builds Flutter apps that stay fast on any phone: browser games, '
            'open-source packages and a WhatsApp receipt bot.',
        'theme-color': '#E7EAEE',
      },
      styles: [css.import('styles.css')],
      head: [
        link(rel: 'preconnect', href: 'https://fonts.googleapis.com'),
        link(rel: 'preconnect', href: 'https://fonts.gstatic.com', attributes: const {'crossorigin': ''}),
        link(
          rel: 'stylesheet',
          href: 'https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,600;12..96,800'
              '&family=Instrument+Sans:wght@400;500;600&display=swap',
        ),
        script(src: 'enhance.js', defer: true),
      ],
      body: const App(),
    ),
  );
}
