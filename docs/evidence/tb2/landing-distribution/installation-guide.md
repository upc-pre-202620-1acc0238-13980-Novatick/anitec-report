# Instalación para probadores · ANITEC Kotlin v1.0.3

Se requiere Android 7.0 (API 24) o superior, el archivo firmado `ANITEC-v1.0.3.apk` del paquete autorizado y conexión para usar las funciones que dependen de la API académica. La versión documentada usa el paquete `pe.novatick.anitec.tf` y el código de versión 5.

## Comprobar el archivo

Desde la carpeta donde se guardó la APK, ejecutar en PowerShell:

```powershell
Get-FileHash -Algorithm SHA256 .\ANITEC-v1.0.3.apk
```

Comparar contra la huella publicada en el README de la etiqueta v1.0.3: `2DCB0D14973CA5E0B9EAF347F84D02E065C4C6BBE5B7C85051FD1D6617CB1690`. El archivo adjunto se verificó el 2 de diciembre de 2026. Su huella coincidió con la oficial y el manifiesto confirmó el paquete, la versión y el requisito de API 24. Si la huella difiere, solicitar una copia al responsable del paquete.

## Instalar y comprobar la apertura

1. Si se habilita App Distribution para este release, abrir la invitación con la cuenta convocada, aceptarla y descargar la versión 1.0.3 desde el canal indicado.
2. Abrir la APK en Android. Si el sistema lo solicita, conceder el permiso de instalación a la aplicación que abre la APK autorizada.
3. Abrir ANITEC y verificar que se muestre su pantalla inicial. Consultar la versión en Ajustes → Aplicaciones → ANITEC, cuando el dispositivo la muestre.
4. Confirmar al equipo el modelo de dispositivo, la versión de Android, la fecha y si se abrió la app. Una instalación manual, si se realiza, se registra por separado del canal Firebase.

Para reportar un problema, indicar la versión, el dispositivo, la acción, el resultado esperado y el mensaje observado. Compartir solo capturas sin datos de cuenta ni credenciales.

Fuentes: [README Kotlin v1.0.3](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/README.md) y [documentación de Firebase App Distribution](https://firebase.google.com/docs/app-distribution/android/distribute-console).
