import 'dart:io';

import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart' as permissions;
import 'package:reto_madd_systems/finding/evidence/field_evidence.dart';

/// Ubicación y fotos reales del dispositivo.
class DeviceFieldEvidence implements FieldEvidence {
  /// Usa los plugins de plataforma.
  DeviceFieldEvidence({ImagePicker? picker})
    : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  @override
  Future<Either<FieldFailure, GeoFix>> currentLocation() async {
    final enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) return const Left(FieldFailure.locationDisabled);

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied) {
      return const Left(FieldFailure.locationDenied);
    }
    if (permission == LocationPermission.deniedForever) {
      return const Left(FieldFailure.locationPermanentlyDenied);
    }

    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: AndroidSettings(
          accuracy: LocationAccuracy.high,
          forceLocationManager: true,
          timeLimit: const Duration(seconds: 12),
        ),
      );
      return Right(
        GeoFix(latitude: position.latitude, longitude: position.longitude),
      );
    } on LocationServiceDisabledException {
      return const Left(FieldFailure.locationDisabled);
    } on Object {
      return const Left(FieldFailure.locationUnavailable);
    }
  }

  @override
  Future<LocationAccess> peekLocation() async {
    final enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) return LocationAccess.disabled;
    final permission = await Geolocator.checkPermission();
    return switch (permission) {
      LocationPermission.always ||
      LocationPermission.whileInUse => LocationAccess.granted,
      LocationPermission.deniedForever => LocationAccess.permanentlyDenied,
      _ => LocationAccess.denied,
    };
  }

  @override
  Future<Either<FieldFailure, String>> takePhoto() async {
    final status = await permissions.Permission.camera.request();
    if (status.isPermanentlyDenied || status.isRestricted) {
      return const Left(FieldFailure.cameraPermanentlyDenied);
    }
    if (!status.isGranted) return const Left(FieldFailure.cameraDenied);
    return await _pick(ImageSource.camera, FieldFailure.cameraDenied);
  }

  @override
  Future<Either<FieldFailure, String>> pickPhoto() {
    return _pick(ImageSource.gallery, FieldFailure.galleryDenied);
  }

  Future<Either<FieldFailure, String>> _pick(
    ImageSource source,
    FieldFailure denied,
  ) async {
    try {
      final file = await _picker.pickImage(
        source: source,
        imageQuality: 70,
        maxWidth: 1600,
      );
      if (file == null) return const Left(FieldFailure.cancelled);
      return Right(file.path);
    } on PlatformException catch (error) {
      final blocked = error.code.contains('restricted');
      if (source == ImageSource.gallery && blocked) {
        return const Left(FieldFailure.galleryPermanentlyDenied);
      }
      if (source == ImageSource.camera && blocked) {
        return const Left(FieldFailure.cameraPermanentlyDenied);
      }
      return Left(denied);
    } on Object {
      return Left(denied);
    }
  }

  @override
  Future<bool> cameraIsGranted() async {
    final status = await permissions.Permission.camera.status;
    return status.isGranted;
  }

  @override
  Future<void> openAppSettings() async {
    await permissions.openAppSettings();
  }

  @override
  Future<void> openLocationSettings() async {
    await Geolocator.openLocationSettings();
  }
}

/// Guarda las fotos junto a los documentos de la aplicación.
class DocumentsEvidenceFiles implements EvidenceFiles {
  @override
  Future<String> copyIntoWorkspace({
    required String phone,
    required String findingId,
    required String sourcePath,
  }) async {
    final root = await getApplicationDocumentsDirectory();
    final folder = Directory('${root.path}/findings/$phone');
    await folder.create(recursive: true);
    final destination = File('${folder.path}/$findingId.jpg');
    final copied = await File(sourcePath).copy(destination.path);
    return copied.path;
  }

  @override
  Future<void> deleteIfPresent(String? path) async {
    if (path == null) return;
    final file = File(path);
    if (file.existsSync()) await file.delete();
  }
}
