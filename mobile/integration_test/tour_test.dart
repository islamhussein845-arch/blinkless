// Walks through the app with sample monitors so it can be screen-recorded (see .github/workflows/screens.yml).
// Nothing here checks a real page: every sample monitor was "just checked" and waits an hour.
import 'dart:convert';
import 'dart:io';

import 'package:blinkless/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path_provider/path_provider.dart';

import 'shots.dart' as shots;

Future<void> seed() async {
  final dir = await getApplicationSupportDirectory();
  final now = DateTime.now().millisecondsSinceEpoch;
  const oldT = 'VOX Cinemas - City Centre Alexandria\nAvatar: Fire and Ash\nWed 23 Dec 13:30 16:45 20:00\nThu 24 Dec Coming soon';
  const newT = 'VOX Cinemas - City Centre Alexandria\nAvatar: Fire and Ash\nWed 23 Dec 13:30 16:45 20:00\nThu 24 Dec 12:15 15:30 18:45 22:00 IMAX';
  final a = '${now - 300000}.jpg', b = '${now - 600000}.jpg';
  final vox = Directory('${dir.path}/shots/vox')..createSync(recursive: true);
  File('${vox.path}/$a').writeAsBytesSync(base64Decode(shots.after));
  File('${vox.path}/$b').writeAsBytesSync(base64Decode(shots.before));
  Map<String, dynamic> m(String id, String name, String url, String tag, int interval, Map<String, dynamic> more) =>
      {'id': id, 'name': name, 'url': url, 'tag': tag, 'mode': 'page', 'interval': interval, 'checkedAt': now - 20000, 'createdAt': now - 86400000, 'condition': {'type': 'any', 'value': ''}, 'history': [], ...more};
  final db = {
    'settings': {'theme': 'dark', 'sound': true, 'paused': false, 'live': false},
    'monitors': [
      m('vox', 'VOX Avatar showtimes', 'https://egy.voxcinemas.com/movies/avatar-fire-and-ash', 'Cinema', 3600, {
        'text': newT, 'shot': a, 'unread': 2, 'changedAt': now - 300000,
        'history': [
          {'at': now - 300000, 'old': oldT, 'text': newT, 'alert': true, 'oldShot': b, 'shot': a},
          {'at': now - 93600000, 'old': 'VOX Cinemas\nAvatar: Fire and Ash\nComing soon', 'text': oldT, 'alert': true},
        ],
      }),
      m('ps5', 'PS5 Pro price', 'https://www.amazon.eg/dp/B0DGY63Z2H', 'Price', 3600, {'text': 'EGP 34,999', 'condition': {'type': 'below', 'value': '30000'}}),
      m('jobs', 'Careers: Product Designer', 'https://example.com/careers', 'Jobs', 21600, {'text': 'Open roles: 3'}),
      m('feed', 'Release feed', 'https://github.com/electron/electron/releases.atom', 'RSS', 86400, {'mode': 'raw', 'paused': true, 'text': 'v39.2.0'}),
      m('tix', 'Concert tickets', 'https://tickets.example.com', 'Tickets', 3600, {'error': 'Site blocked the check', 'blocked': true, 'down': true, 'fails': 3, 'retryAt': now + 3600000}),
    ],
  };
  File('${dir.path}/blinkless.json').writeAsStringSync(jsonEncode(db));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('tour', (tester) async {
    Future<void> wait(double s) async {
      final end = DateTime.now().add(Duration(milliseconds: (s * 1000).round()));
      while (DateTime.now().isBefore(end)) {
        await tester.pump(const Duration(milliseconds: 16));
      }
    }

    Future<void> scroll(double dy, double s) async {
      final view = find.byType(Scrollable).last;
      await tester.timedDrag(view, Offset(0, dy), Duration(milliseconds: (s * 1000).round()));
      await wait(0.6);
    }

    Future<void> back() async {
      tester.state<NavigatorState>(find.byType(Navigator).first).pop();
      await wait(1.2);
    }

    Future<void> tap(Finder f) async {
      await tester.tap(f.first, warnIfMissed: false);
      await wait(1.0);
    }

    await seed();
    app.main();
    await wait(4); // marker: start (the recording is trimmed to begin here)
    debugPrint('TOUR home-dark');
    await wait(3);
    await tap(find.text('VOX Avatar showtimes'));
    debugPrint('TOUR detail-dark');
    await wait(2.5);
    await scroll(-700, 3);
    await scroll(-700, 2.5);
    await wait(1.5);
    await scroll(1600, 2);
    await back();
    await tap(find.text('Concert tickets'));
    debugPrint('TOUR blocked-dark');
    await wait(3);
    await back();
    await tap(find.text('New monitor'));
    debugPrint('TOUR editor-dark');
    await wait(1);
    await tester.tap(find.byType(EditableText).first);
    await wait(0.5);
    await tester.enterText(find.byType(EditableText).first, 'https://egy.voxcinemas.com/showtimes');
    await wait(2);
    await scroll(-500, 2);
    await wait(1.5);
    FocusManager.instance.primaryFocus?.unfocus();
    await wait(0.8);
    await back();
    await tap(find.byTooltip('Settings'));
    debugPrint('TOUR settings-dark');
    await wait(2);
    await scroll(-600, 2);
    await tap(find.text('Light'));
    debugPrint('TOUR settings-light');
    await wait(2);
    await back();
    debugPrint('TOUR home-light');
    await wait(3);
    await tap(find.text('VOX Avatar showtimes'));
    debugPrint('TOUR detail-light');
    await wait(2);
    await scroll(-700, 3);
    await wait(2);
    debugPrint('TOUR end');
    await wait(1);
  }, timeout: const Timeout(Duration(minutes: 5)));
}
