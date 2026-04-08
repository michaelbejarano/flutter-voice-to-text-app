# 🎤 Flutter Voice to Text  
### Convierte voz en texto en tiempo real con Flutter

![Flutter](https://img.shields.io/badge/Flutter-Framework-blue?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-Language-blue?logo=dart)
![Status](https://img.shields.io/badge/Status-Completed-success)
![Platform](https://img.shields.io/badge/Platform-Android-green)

---

## 🚀 Demo

📱 Aplicación móvil capaz de escuchar tu voz y convertirla en texto en tiempo real.

> Ideal como proyecto base para apps de accesibilidad, asistentes virtuales o productividad.

---

## 🧠 Sobre el proyecto

**Flutter Voice to Text** es una aplicación desarrollada con Flutter que implementa reconocimiento de voz usando el micrófono del dispositivo.

Este proyecto demuestra:

- Integración con hardware (micrófono)
- Manejo de permisos en Android
- Uso de paquetes externos (`speech_to_text`)
- Actualización de UI en tiempo real
- Buenas prácticas en Flutter

---

## ✨ Features

- 🎙️ Speech-to-Text en tiempo real  
- ⚡ Respuesta instantánea  
- 🎨 UI limpia y moderna  
- 📲 Experiencia de usuario intuitiva  
- 🔐 Manejo de permisos  

---

## 🛠️ Tech Stack

| Tecnología | Uso |
|----------|------|
| Flutter | Framework principal |
| Dart | Lenguaje de programación |
| speech_to_text | Reconocimiento de voz |
| Material Design | UI/UX |

---

## 📂 Estructura del proyecto

```bash
lib/
 └── main.dart

android/
 └── app/src/main/AndroidManifest.xml

assets/
 └── ico.png

pubspec.yaml
```

---

## ⚙️ Cómo ejecutar el proyecto

```bash
# Clonar repositorio
git clone https://github.com/tu-usuario/flutter-voice-to-text.git

# Entrar al proyecto
cd flutter-voice-to-text

# Instalar dependencias
flutter pub get

# Ejecutar la app
flutter run
```

---

## 📦 Build APK

```bash
flutter build apk --release
```

📍 Output:

```
build/app/outputs/flutter-apk/app-release.apk
```

---

## 🎨 Personalización

### Cambiar ícono de la app

```yaml
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/ico.png"
```

```bash
flutter pub run flutter_launcher_icons
```

---

## 📸 Preview

![App Screenshot](https://github.com/user-attachments/assets/6a618e74-2ef8-426c-a978-002e581ea770)
<img width="432" height="793" alt="Captura de pantalla 2026-04-08 142440" src="https://github.com/user-attachments/assets/49dcb495-63f5-4979-934e-35d99d114fd3" />
<img width="404" height="759" alt="Captura de pantalla 2026-04-08 142413" src="https://github.com/user-attachments/assets/3538158f-4a3b-444f-b517-482c093656ff" />

---

## 🧩 Retos técnicos resueltos

- 🎯 Manejo correcto del ciclo de escucha del micrófono  
- ⚙️ Control de estados (escuchando / detenido)  
- 🔄 Renderizado en tiempo real del texto  
- 🔐 Permisos dinámicos en Android  

---

## 🚀 Roadmap

- [ ] 🌎 Multi-language support  
- [ ] 💾 Guardar historial  
- [ ] 🔊 Text-to-Speech  
- [ ] ☁️ Integración con IA (OpenAI / APIs externas)  
- [ ] 🎤 Activación por voz (wake word)  

---

## 🤝 Contribuciones

Las contribuciones son bienvenidas 🙌  

1. Fork del proyecto  
2. Crea una rama (`feature/nueva-feature`)  
3. Commit (`git commit -m 'Agrega nueva feature'`)  
4. Push (`git push origin feature/nueva-feature`)  
5. Pull Request  

---

## 👨‍💻 Autor

**Michael Bejarano**  
💻 Estudiante de Ingeniería de Sistemas  
🚀 Apasionado por el desarrollo móvil y backend  

---

## ⭐ Si te gustó el proyecto

Dale una estrella ⭐ en GitHub 🙌  

---

## 📄 Licencia

Este proyecto es de uso libre con fines educativos.
