import 'dart:async';

import 'package:super_som_dash/app/app.dart';
import 'package:super_som_dash/audio/audio.dart';
import 'package:super_som_dash/bootstrap.dart';
import 'package:super_som_dash/settings/persistence/persistence.dart';
import 'package:super_som_dash/settings/settings.dart';
import 'package:super_som_dash/share/share.dart';

void main() async {
  final settings = SettingsController(
    persistence: LocalStorageSettingsPersistence(),
  );

  final audio = AudioController()..attachSettings(settings);

  await audio.initialize();

  final share = ShareController(
    gameUrl: 'https://awes0m.github.io/super_som_dash/',
  );

  unawaited(
    bootstrap(
      () async {
        return App(
          audioController: audio,
          settingsController: settings,
          shareController: share,
        );
      },
    ),
  );
}
