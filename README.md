# ☄️ 90 Days Asteroid

Un pequeño juego incremental de minería espacial para Android, hecho desde cero.

Un asteroide de **5.000.000 m³** va camino de la Tierra y quedan **90 días**. Tú eres el
minero que aceptó el contrato: baja cada día al asteroide, pica mientras dure el oxígeno,
vende el mineral y reinvierte los créditos en herramientas cada vez más bestias, drones
perforadores y cañones de nave, hasta que no quede roca… o hasta que se acaben los días.

## 📱 Descargar e instalar (APK)

1. Descarga **`90-Days-Asteroid.apk`** de este repositorio
   (o desde la pestaña *Releases* si hay una versión publicada).
2. Ábrelo en tu móvil Android.
3. Android te pedirá permitir **«instalar apps desconocidas»** para la app desde la que
   abres el archivo (el navegador o el gestor de archivos). Acéptalo: es normal en apps
   que no vienen de la Play Store.
4. **Play Protect** puede avisar de que es una app no verificada. Es lo habitual con APKs
   firmados fuera de la tienda; pulsa «Instalar de todas formas» si confías en este repo.
5. Abre **90 Days Asteroid** y a picar. La partida se guarda sola en el dispositivo.

### Compatibilidad

- **Android 8.0 (API 26) o superior**, compilado con **targetSdk 37 (Android 17)**,
  así que funciona en Android 8–17 y en versiones futuras sin bloqueos por versión antigua.
- **Horizontal permanente, tipo película** (desde la 1.1.0): el juego se abre en
  apaisado y se queda así, con el panel a la derecha y el asteroide 3D ocupando
  todo el ancho (probado en un Samsung Galaxy A25).
- El juego funciona **100 % sin conexión**. Solo usa internet para el autoactualizador
  (ver más abajo); si no hay conexión, se juega igual.

### Permisos

Solo dos, y únicamente para actualizarse:

- `INTERNET`: comprobar si hay versión nueva en este repo y descargarla.
- `REQUEST_INSTALL_PACKAGES`: instalar la actualización descargada (Android te pedirá
  confirmación siempre; nada se instala a escondidas).

## 🎮 Cómo se juega

- **Bajar al asteroide**: empieza el turno del día con el oxígeno contando.
- **Picar**: toca o mantén el dedo sobre la roca 3D. Encadena golpes para el
  **combo 🔥** (multiplica el mineral hasta ×3) y ojo con los **críticos ×5**.
- **Girar la vista**: arrastra el dedo (al soltar sigue girando con inercia y
  frena sola), o usa los botones ⟲ ⟳.
- **Volver al módulo**: antes de que se acabe el oxígeno, para vender el mineral al
  precio del día (×0,80–×1,30). Si te desmayas, pierdes la carga… salvo tu seguro.
- **Mejoras**: herramienta (del pico al agujero negro portátil), oxígeno, bodega,
  drones perforadores, cañones de nave y seguro de carga.
- **Minerales**: hielo, hierro, cobre, oro, platino y cristal estelar. Cuanto más
  profundo picas, mejores vetas aparecen.
- **Drones y cañones** trabajan solos, también **sin conexión** (hasta 8 horas).
- **Texto desplegable**: el botón **«🙈 Ocultar texto / 👁️ Mostrar texto»** repliega
  los paneles para ver el asteroide 3D entero. Tu preferencia se guarda.
- Al destruir el asteroide firmas el siguiente contrato, con una roca más grande.

Detalle divertido: el **28 de diciembre** (Día de los Inocentes) aparece de vez en
cuando un monigote de papel sobre el asteroide. Pícalo antes de que se escape y te
llevas cristal estelar o créditos de regalo. 🎭 Y el **31 de diciembre y el
1 de enero** hay fuegos artificiales sobre el asteroide para celebrar el
Fin de Año. 🎆 Y el **31 de diciembre** aparecen las **🍇 12 uvas cósmicas**:
mientras minas van saliendo una a una sobre el asteroide; pícalas y cada una
da créditos y cristal estelar, y la duodécima un bonus grande de Año Nuevo.

## ⬆️ Autoactualizador

Al abrirse, el juego comprueba `version.json` en este repositorio. Si hay una versión
nueva, te avisa dentro del juego y te ofrece **descargar e instalar** el APK nuevo con
un toque (Android pedirá tu confirmación). También puedes buscar actualizaciones a
mano en la pestaña **📜 Contrato**. Las actualizaciones se firman siempre con la misma
clave, así que se instalan encima conservando tu partida.

## 🛠️ Código y compilación

Todo el juego es un único `index.html` (WebGL, sin librerías externas) dentro de un
envoltorio WebView mínimo en Java. Sin Gradle:

```bash
export JAVA_HOME=/ruta/al/jdk-17
export ANDROID_BT=/ruta/a/build-tools      # aapt2, d8, zipalign, apksigner
export ANDROID_JAR=/ruta/a/android.jar     # plataforma API 37
export KEYSTORE=/ruta/fuera/del/repo/clave.keystore
export KEYSTORE_PASS=... KEY_PASS=... KEY_ALIAS=90days
./build.sh
```

> ⚠️ La clave de firma **nunca** se sube al repositorio. Para que las actualizaciones
> se instalen encima de la versión anterior, hay que firmar siempre con la misma clave.

## 📂 Qué hay en este repo

| Archivo | Qué es |
|---|---|
| `90-Days-Asteroid.apk` | El juego instalable para Android |
| `index.html` | Todo el juego (HTML + CSS + JS + WebGL, un solo archivo) |
| `AndroidManifest.xml` | Manifiesto Android (permisos, versiones, actividad) |
| `src/…/MainActivity.java` | Envoltorio WebView + puente del autoactualizador |
| `src/…/ApkProvider.java` | Sirve el APK descargado al instalador del sistema |
| `res/` | Tema e iconos del lanzador |
| `build.sh` | Compila el APK sin Gradle |
| `version.json` | Versión actual para el autoactualizador |
| `README.md` | Este archivo |
| `LICENSE` | Licencia MIT |
| `CHANGELOG.md` | Historial de versiones |
| `CONTRIBUTING.md` | Cómo colaborar |

## ⚖️ Licencia y originalidad

**90 Days Asteroid** es un juego original, creado desde cero e inspirado en el género
incremental de minería espacial. No usa código, textos, gráficos ni audio de ningún
otro juego, y **no tiene ninguna afiliación con *No Asteroids* ni con Unruled Games**.

El código se publica bajo licencia **MIT** (ver [`LICENSE`](LICENSE)): puedes usarlo,
modificarlo y compartirlo libremente manteniendo el aviso de copyright.
