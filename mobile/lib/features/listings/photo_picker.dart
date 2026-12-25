import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';

/// Seçilen fotoğraflar ve eklenemeyenlerin sebepleri.
typedef PickedPhotos = ({List<Uint8List> photos, List<String> problems});

/// Fotoğraf eklenemediğinde kullanıcıya gösterilecek sebep.
class PhotoProblem implements Exception {
  const PhotoProblem(this.message);

  final String message;
}

/// Kameradan veya galeriden fotoğraf alır, kontrol edip küçültür.
class PhotoPicker {
  const PhotoPicker();

  /// En fazla [limit] fotoğraf döner. Kullanıcı vazgeçerse liste boştur.
  Future<PickedPhotos> pick({
    required bool fromCamera,
    required int limit,
  }) async {
    final picker = ImagePicker();
    final List<XFile> files;
    if (fromCamera || limit == 1) {
      // Çoklu seçim en az 2 fotoğraf ister.
      final file = await picker.pickImage(
        source: fromCamera ? ImageSource.camera : ImageSource.gallery,
      );
      files = [?file];
    } else {
      files = await picker.pickMultiImage(limit: limit);
    }

    final photos = <Uint8List>[];
    final problems = <String>[];
    // Bazı eski Android sürümleri seçim sınırını uygulamaz.
    for (final file in files.take(limit)) {
      try {
        photos.add(await preparePhoto(file));
      } on PhotoProblem catch (problem) {
        problems.add(problem.message);
      }
    }
    if (files.length > limit) problems.add(tooManyPhotosMessage);
    return (photos: photos, problems: problems);
  }
}

const maxPhotoCount = 5;
const maxPhotoBytes = 5 * 1024 * 1024;
const tooManyPhotosMessage = 'You can add up to $maxPhotoCount photos.';

/// Dosyayı kontrol eder (FR-21), sonra küçültür (SR-05).
///
/// Boyut orijinal dosyada ölçülür; küçültüldükten sonra bakılsaydı 5 MB
/// sınırı hiç çalışmazdı.
Future<Uint8List> preparePhoto(XFile file) async {
  if (await file.length() > maxPhotoBytes) {
    throw PhotoProblem(
      '"${file.name}" is larger than 5 MB. Choose a smaller photo.',
    );
  }
  final bytes = await file.readAsBytes();
  if (!_isJpg(bytes) && !_isPng(bytes)) {
    throw PhotoProblem('"${file.name}" is not a JPG or PNG photo.');
  }
  // Ağır iş ayrı bir isolate'te yapılır; arayüz donmaz.
  final small = await compute(shrinkPhoto, bytes);
  if (small == null) {
    throw PhotoProblem('"${file.name}" could not be read. Try another photo.');
  }
  return small;
}

// Uzantı yanıltıcı olabilir; dosyanın ilk baytlarına bakılır.
bool _isJpg(Uint8List b) =>
    b.length > 3 && b[0] == 0xFF && b[1] == 0xD8 && b[2] == 0xFF;

bool _isPng(Uint8List b) =>
    b.length > 4 &&
    b[0] == 0x89 &&
    b[1] == 0x50 &&
    b[2] == 0x4E &&
    b[3] == 0x47;

/// Uzun kenarı en fazla 1280 piksel, boyutu en fazla 1 MB olan bir JPG üretir.
/// Fotoğraf okunamazsa null döner.
Uint8List? shrinkPhoto(Uint8List bytes) {
  const maxSide = 1280;
  const maxResultBytes = 1024 * 1024;

  img.Image? image;
  try {
    image = _isPng(bytes) ? img.decodePng(bytes) : img.decodeJpg(bytes);
  } on Exception {
    return null;
  } on Error {
    // Bozuk dosyada paket RangeError da atabiliyor.
    return null;
  }
  if (image == null) return null;

  image = img.bakeOrientation(image);
  if (image.width > maxSide || image.height > maxSide) {
    final isWide = image.width >= image.height;
    image = img.copyResize(
      image,
      width: isWide ? maxSide : null,
      height: isWide ? null : maxSide,
      interpolation: img.Interpolation.average,
    );
  }
  // JPG saydamlık tutmaz; saydam yerler siyah değil beyaz olsun. Yeni resme
  // çizmek, çekim konumu gibi gizli bilgileri (EXIF) de geride bırakır.
  var result = img.Image(width: image.width, height: image.height)
    ..clear(img.ColorRgb8(255, 255, 255));
  img.compositeImage(result, image);

  while (true) {
    for (final quality in [85, 70, 55]) {
      final jpg = img.encodeJpg(result, quality: quality);
      if (jpg.length <= maxResultBytes) return jpg;
    }
    // Çok ayrıntılı fotoğraf: kaliteyi daha da düşürmek yerine küçült.
    result = img.copyResize(
      result,
      width: result.width * 3 ~/ 4,
      interpolation: img.Interpolation.average,
    );
  }
}
