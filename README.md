# Exploradores del multiverso

Aplicación para que un investigador encuentre personajes de Rick and Morty, conserve los que necesita revisar y retome su espacio aunque el dispositivo cambie de manos o se quede sin red.

## Qué resuelve

- El acceso es un número celular. La verificación es simulada: el código son los últimos 4 dígitos. No se envía un SMS.
- Cada celular tiene su propia biblioteca y su última búsqueda. Cerrar el espacio no borra los registros de ese número, y otro celular no los ve.
- La búsqueda usa la API pública `https://rickandmortyapi.com/`.
- Los personajes guardados viven en el dispositivo con `hydrated_bloc` y se pueden abrir sin conexión. Si la ficha no puede refrescarse, se muestra la copia local y se dice por qué.
- Una búsqueda sin coincidencias y un fallo de red muestran mensajes distintos.
- Desde la ficha se registra un hallazgo con la ubicación real del dispositivo y, si se quiere, una foto de la cámara o de la galería. El hallazgo queda en la pestaña Hallazgos de ese celular y se puede abrir sin conexión.

## Cómo correrla

```sh
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run --flavor development --target lib/main_development.dart
```

También existen los flavors `staging` y `production`, con los targets `lib/main_staging.dart` y `lib/main_production.dart`.

Para generar un APK de desarrollo:

```sh
flutter build apk --debug --flavor development --target lib/main_development.dart
```

El archivo queda en `build/app/outputs/flutter-apk/app-development-debug.apk`.

Para el APK de release, firmado con el keystore local de `android/key.properties`:

```sh
flutter build apk --release --flavor production --target lib/main_production.dart
```

El archivo queda en `build/app/outputs/flutter-apk/app-production-release.apk`.

## Cómo probar un hallazgo

1. Entra con un celular de 10 dígitos. El código son sus últimos 4.
2. Busca un personaje y abre su ficha. Pulsa **Registrar hallazgo**.
3. **Obtener ubicación** pide el permiso solo en ese momento. Si lo niegas, si lo bloqueas o si la ubicación del teléfono está apagada, la pantalla lo explica y no guarda coordenadas inventadas. Desde ahí puedes abrir ajustes o volver a intentarlo. Al regresar a la app, el mensaje se actualiza si el permiso cambió.
4. **Tomar foto** pide la cámara. **Elegir de la galería** abre el selector del sistema. Cancelar cualquiera de las dos deja el formulario abierto. La foto es opcional: sin ella igual se puede guardar el hallazgo si ya hay ubicación.
5. **Guardar hallazgo** copia la foto al almacenamiento de la app y deja el registro en la pestaña **Hallazgos**. Cierra la app o ponla en modo avión: el hallazgo, la fecha, las coordenadas y la foto siguen ahí. Otro celular no ve ese registro.

## Decisiones técnicas

- `packages/madd_models` guarda peticiones, respuestas y los modelos de dominio con Freezed, incluido el hallazgo, más el contrato `ApiClient` y los errores.
- `packages/madd_service` implementa ese contrato con Dio y traduce la API.
- `packages/madd_repository` define `CharacterRepository` y `FindingRepository` y los implementa. `MaddRepositories` es el único lugar que construye Dio, el servicio y los repositorios. La interfaz solo ve los contratos.

La sesión, la biblioteca y los hallazgos son `HydratedBloc`. El almacén es un archivo en el directorio de documentos de la app, no un servidor. La llave de cada registro es el celular, así que dos investigadores no mezclan su trabajo en el mismo teléfono.

La ubicación se lee con `geolocator` solo cuando el investigador la pide, nunca en segundo plano. La cámara usa `permission_handler` antes de abrirse. La galería usa el selector del sistema y no pide un permiso de almacenamiento por adelantado. La foto elegida se copia a `findings/<celular>/` para que no dependa del archivo temporal del selector.

El código de acceso no sale del dispositivo. `PhoneVerification` compara el código con los últimos cuatro dígitos del número ya normalizado.

## Pruebas

```sh
flutter test
dart test --directory packages/madd_models
dart test --directory packages/madd_service
flutter test --directory packages/madd_repository
```

El plan de trabajo y la bitácora están en [PLAN_DE_TRABAJO.md](PLAN_DE_TRABAJO.md).
