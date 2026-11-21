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
      body: const App(),
    ),
  );
}
