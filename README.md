# ProgMovil-Proyecto
Nombre: LostPaws

Problema:
Cuando una mascota se pierde, los dueños suelen recurrir a publicaciones dispersas en redes sociales (grupos de Facebook, WhatsApp, volantes físicos) que no llegan a las personas correctas ni permiten ubicar de forma precisa dónde fue vista la mascota por última vez. LostPaws centraliza estos reportes en un solo lugar, permitiendo geolocalizar avistamientos y facilitar el reencuentro entre mascotas perdidas y sus dueños.

Público objetivo:
Dueños de mascotas y miembros de la comunidad (barrio, distrito o campus universitario) interesados en ayudar a reunir mascotas perdidas con sus familias.

Descripción general:
LostPaws es una aplicación móvil que permite a los usuarios publicar reportes de mascotas perdidas o encontradas, incluyendo una fotografía y la ubicación geográfica del suceso. Otros usuarios pueden explorar estos reportes en un mapa interactivo que se actualiza en tiempo real, filtrar por tipo de reporte o de mascota, buscar una zona y contactar al publicador por llamada o WhatsApp si tienen información relevante.

Funcionalidades

- Registro e inicio de sesión: autenticación con correo y contraseña o con Google (Firebase Auth). La sesión se recuerda entre aperturas de la app y se puede recuperar o cambiar la contraseña por correo.
- Publicación de reportes: reporte de mascota perdida o encontrada con foto (cámara o galería), tipo de mascota, nombre, descripción, características, fecha y hora del suceso y ubicación (GPS, ajustable tocando el mapa).
- Mapa de reportes: todos los reportes activos en un mapa, con marcadores rojos (perdida) y verdes (encontrada), filtros (Perdidos, Encontrados, Perros, Gatos), búsqueda de zonas por nombre y leyenda.
- Detalle de reporte: foto, descripción, características, fecha, distancia, mini mapa de la última ubicación y datos del publicador; permite contactarlo y compartir el reporte.
- Gestión de reportes propios: editar un reporte y marcarlo como rescatado (solo el publicador puede hacerlo).
- Perfil de usuario: datos personales y foto de perfil, contador de reportes activos y mascotas reunidas, cambio de contraseña y cierre de sesión.

Pantallas

1. Login / Registro

- Funcionalidad: autenticación mediante correo y contraseña o cuenta de Google (Firebase Auth); recuperación de contraseña por correo.
- Flujo: si el usuario no tiene cuenta, puede registrarse; si ya inició sesión antes, accede directo al mapa.

2. Mapa de reportes

- Funcionalidad: muestra la ubicación actual del usuario y los marcadores de mascotas perdidas/encontradas, sincronizados en tiempo real con Firestore. Permite filtrar, buscar un distrito o calle, acercar/alejar y, si el GPS falla, fijar la ubicación manualmente desde el menú.
- Flujo: pantalla principal tras iniciar sesión; al tocar un marcador se ve un resumen y desde ahí se navega al detalle del reporte.

3. Crear / Editar publicación

- Funcionalidad: formulario para publicar un reporte con foto (cámara o galería), tipo de mascota, descripción obligatoria, fecha y hora (no se permiten fechas futuras) y ubicación GPS ajustable en un mini mapa. El mismo formulario se usa para editar un reporte existente.
- Flujo: accesible desde el botón "Reportar Mascota" del mapa; al publicar, regresa al mapa centrado en el nuevo marcador.

4. Detalle de la publicación

- Funcionalidad: muestra la foto, descripción, tipo de mascota, características, fecha, distancia, ubicación y datos del publicador. Cualquier usuario puede compartir el reporte; quien no es el publicador puede contactarlo (llamada o WhatsApp), mientras que el publicador ve en su lugar las opciones "Editar reporte" y "Marcar rescatado".
- Flujo: se accede desde el mapa o desde "Mis reportes"; permite volver, contactar o compartir.

5. Mis reportes y Perfil

- Funcionalidad: "Mis reportes" lista los reportes publicados por el usuario, con opción de editarlos o confirmar el rescate. "Perfil" muestra los datos del usuario, su foto y sus estadísticas, y da acceso a datos personales, seguridad y contraseña, centro de ayuda y cierre de sesión.
- Flujo: ambas pantallas son pestañas del menú inferior; desde "Mis reportes" se navega al detalle de cada reporte propio.

Arquitectura

La app sigue el patrón MVVM con Provider:

- `lib/models/`: modelos de datos (`PetReportModel`, `UserModel`) con conversión desde y hacia Firestore.
- `lib/data/`: servicios de bajo nivel (ubicación GPS, búsqueda de zonas, nombres de colecciones de Firestore).
- `lib/repositories/`: acceso a Firebase (`AuthRepository`, `PetReportRepository`, `UserRepository`); los ViewModels solo hablan con los repositorios.
- `lib/viewmodels/`: estado y lógica de cada pantalla.
- `lib/views/`: pantallas (widgets).
- `lib/utils/`: utilidades compartidas (formato de fechas, imágenes en base64, contacto por llamada/WhatsApp).

Base de datos (Cloud Firestore):

- `users/{uid}`: perfil del usuario (nombre, correo, teléfono, ubicación, foto).
- `pet_reports/{id}`: reportes de mascotas. Las fotos se guardan comprimidas (máx. 800 px) en base64 dentro del mismo documento.
- Las reglas de seguridad están en `firestore.rules`: solo usuarios autenticados pueden leer y solo el publicador puede editar o borrar su reporte.

Tecnologías utilizadas

- Flutter / Dart: framework principal de desarrollo móvil.
- Provider: manejo de estado (MVVM).
- Firebase Authentication: registro, inicio de sesión (correo y Google) y recuperación de contraseña.
- Cloud Firestore: base de datos en tiempo real de usuarios y reportes, incluidas las fotos en base64.
- flutter_map + OpenStreetMap: visualización del mapa.
- Nominatim (OpenStreetMap): búsqueda de zonas por nombre.
- geolocator (paquete Flutter): ubicación GPS del usuario (con respaldo por IP).
- image_picker (paquete Flutter): cámara y galería del dispositivo.
- url_launcher (paquete Flutter): abrir llamadas, WhatsApp, correo y SMS.

Cómo ejecutar

1. Instalar Flutter (Dart 3.12 o superior) y Android Studio.
2. Clonar el repositorio y, en la carpeta del proyecto, ejecutar `flutter pub get`.
3. Ejecutar la app en un emulador o celular Android con `flutter run` (o el botón Run de Android Studio). La configuración de Firebase (`android/app/google-services.json` y `lib/data/firebase_options.dart`) ya está incluida.
4. Pruebas: `flutter test`.
