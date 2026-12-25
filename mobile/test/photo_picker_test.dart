import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:recampus/features/listings/photo_picker.dart';

void main() {
  Uint8List jpg(int width, int height, {img.ExifData? exif}) {
    final image = img.Image(width: width, height: height)
      ..clear(img.ColorRgb8(200, 30, 30));
    if (exif != null) image.exif = exif;
    return img.encodeJpg(image);
  }

  XFile file(String name, Uint8List bytes) =>
      XFile.fromData(bytes, name: name, path: name);

  Matcher problem(String text) => throwsA(
    isA<PhotoProblem>().having((p) => p.message, 'message', contains(text)),
  );

  test('long side is reduced to 1280 and stays under 1 MB (SR-05)', () {
    for (final (width, height, expected) in [
      (4000, 3000, (1280, 960)),
      (1500, 3000, (640, 1280)),
      (800, 600, (800, 600)),
    ]) {
      final small = shrinkPhoto(jpg(width, height))!;
      final result = img.decodeJpg(small)!;
      expect((result.width, result.height), expected);
      expect(small.length, lessThanOrEqualTo(1024 * 1024));
    }
  });

  test('noisy photo is compressed below 1 MB', () {
    final image = img.Image(width: 1280, height: 1280);
    var seed = 7;
    for (final pixel in image) {
      seed = (seed * 1103515245 + 12345) & 0x7fffffff;
      pixel.setRgb(seed >> 8 & 255, seed >> 14 & 255, seed >> 20 & 255);
    }
    final small = shrinkPhoto(img.encodeJpg(image, quality: 100))!;
    expect(small.length, lessThanOrEqualTo(1024 * 1024));
  });

  test('location and other hidden data are removed', () {
    final exif = img.ExifData()..imageIfd['Make'] = 'Phone';
    exif.gpsIfd['GPSLatitudeRef'] = 'N';
    final original = jpg(100, 100, exif: exif);
    expect(img.decodeJpg(original)!.exif.isEmpty, isFalse);
    expect(img.decodeJpg(shrinkPhoto(original)!)!.exif.isEmpty, isTrue);
  });

  test('sideways photo is turned upright', () {
    final exif = img.ExifData()..imageIfd.orientation = 6;
    final result = img.decodeJpg(shrinkPhoto(jpg(200, 100, exif: exif))!)!;
    expect((result.width, result.height), (100, 200));
  });

  test('transparent PNG gets a white background', () {
    final png = img.encodePng(img.Image(width: 20, height: 20, numChannels: 4));
    final pixel = img.decodeJpg(shrinkPhoto(png)!)!.getPixel(10, 10);
    expect(pixel.r, greaterThan(250));
  });

  test('JPG and PNG are accepted', () async {
    await preparePhoto(file('a.jpg', jpg(50, 50)));
    await preparePhoto(
      file('b.png', img.encodePng(img.Image(width: 50, height: 50))),
    );
  });

  test('bad files are rejected with a reason (TC-21-02)', () async {
    final big = Uint8List(6 * 1024 * 1024)..setAll(0, [0x89, 0x50, 0x4E, 0x47]);
    final gif = img.encodeGif(img.Image(width: 10, height: 10));
    final broken = Uint8List.fromList([0xFF, 0xD8, 0xFF, 1, 2, 3]);
    await expectLater(preparePhoto(file('big.png', big)), problem('5 MB'));
    // Uzantısı değiştirilmiş GIF de yakalanır.
    await expectLater(preparePhoto(file('g.jpg', gif)), problem('JPG or PNG'));
    await expectLater(preparePhoto(file('x.jpg', broken)), problem('read'));
  });
}
