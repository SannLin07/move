import 'dart:typed_data';

import 'package:image/image.dart' as image;
import 'package:serverpod/serverpod.dart';
import 'package:timezone/data/latest.dart' as zones;
import 'package:timezone/timezone.dart' as tz;

import 'access.dart';

String requiredText(String value, int maximum) {
  final trimmed = value.trim();
  if (trimmed.isEmpty || trimmed.runes.length > maximum) fail('invalidInput');
  return trimmed;
}

String descriptionText(String value) {
  final trimmed = value.trim();
  if (trimmed.runes.length > 500) fail('invalidInput');
  return trimmed;
}

String emailAddress(String value) {
  final normalized = value.trim().toLowerCase();
  if (normalized.length > 254 ||
      !RegExp(r'^[^\s@]+@[^\s@.]+(?:\.[^\s@.]+)+$').hasMatch(normalized)) {
    fail('invalidEmail');
  }
  return normalized;
}

final _zonesReady = (() {
  zones.initializeTimeZones();
  return true;
})();

String planningTimezone(String value) {
  final name = value.trim();
  if (name == 'UTC') return name;
  if (!_zonesReady || !tz.timeZoneDatabase.locations.containsKey(name)) {
    fail('invalidTimezone');
  }
  return name;
}

ByteData? validatedImage(ByteData? value) {
  if (value == null) return null;
  if (value.lengthInBytes > 384 * 1024 || value.lengthInBytes < 16) {
    fail('invalidImage');
  }
  final bytes = value.buffer.asUint8List(
    value.offsetInBytes,
    value.lengthInBytes,
  );
  try {
    final decoder = image.findDecoderForData(bytes);
    if (decoder is! image.JpegDecoder && decoder is! image.PngDecoder) {
      fail('invalidImage');
    }
    final info = decoder!.startDecode(bytes);
    if (info == null ||
        info.width < 1 ||
        info.height < 1 ||
        info.width > 2048 ||
        info.height > 2048) {
      fail('invalidImage');
    }
    final decoded = decoder.decodeFrame(0);
    if (decoded == null) fail('invalidImage');
    final oriented = image.bakeOrientation(decoded);
    final resized = oriented.width > 512 || oriented.height > 512
        ? image.copyResize(
            oriented,
            width: oriented.width >= oriented.height ? 512 : null,
            height: oriented.width < oriented.height ? 512 : null,
          )
        : oriented;
    resized.exif = image.ExifData();
    final clean = image.encodeJpg(resized, quality: 82);
    return ByteData.sublistView(clean);
  } on FormatException {
    fail('invalidImage');
  } on RangeError {
    fail('invalidImage');
  } on image.ImageException {
    fail('invalidImage');
  }
}

int pageOffset(int offset) {
  if (offset < 0) fail('invalidInput');
  return offset;
}

const pageSize = 50;

void validateIdentifier(UuidValue id, {String failure = 'invalidLink'}) {
  try {
    id.validate();
  } on FormatException {
    fail(failure);
  }
}
