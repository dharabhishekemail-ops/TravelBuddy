import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Shows the bundled fonts' SIL Open Font Licence on the app's licence page,
/// as the licence asks (Inter, Fraunces; DESIGN.md).
void registerFontLicences({AssetBundle? bundle}) {
  final assets = bundle ?? rootBundle;
  LicenseRegistry.addLicense(() async* {
    for (final (name, file) in [
      ('Inter', 'assets/fonts/Inter-OFL.txt'),
      ('Fraunces', 'assets/fonts/Fraunces-OFL.txt'),
    ]) {
      yield LicenseEntryWithLineBreaks([name], await assets.loadString(file));
    }
  });
}
