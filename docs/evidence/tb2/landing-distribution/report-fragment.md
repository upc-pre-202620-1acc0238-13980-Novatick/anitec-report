# Fragmento para el informe TB2

## Landing pública

### 4.1.4. Software Deployment Configuration

La landing se sirve mediante GitHub Pages. El 2 de diciembre de 2026 se obtuvo HTTP 200 al consultar su URL pública y se cargó el contenido inicial en Chrome de escritorio. [Landing ANITEC](https://upc-pre-202620-1acc0238-13980-novatick.github.io/anitec-website/).

### 4.2.3.6. Execution Evidence for Sprint Review

| Comprobación | Resultado |
| --- | --- |
| Carga y teclado (LD-01, LD-06) | Se cargó la página y se comprobó foco visible y activación del enlace de salto. |
| Navegación y contacto (LD-04) | Seis controles dirigieron a las anclas esperadas. Contacto abrió un aviso de indisponibilidad. |
| Idioma (LD-05) | Se mostró contenido en español y el documento declaró `es`. No se observó selector ES/EN. |

- [Figura LD-01](../../../../assets/images/capitulo-4/tb2/landing-distribution/LD-01-desktop.png). Carga inicial de la landing pública en Chrome, visitante, 2 de diciembre de 2026.
- [Figura LD-04](../../../../assets/images/capitulo-4/tb2/landing-distribution/LD-04-navigation.png). Aviso al activar contacto en la landing pública, visitante, 2 de diciembre de 2026.
- [Figura LD-05](../../../../assets/images/capitulo-4/tb2/landing-distribution/LD-05-language.png). Contenido inicial en español de la landing pública, visitante, 2 de diciembre de 2026.
- [Figura LD-06](../../../../assets/images/capitulo-4/tb2/landing-distribution/LD-06-keyboard.png). Foco de teclado en el enlace de salto de la landing pública, visitante, 2 de diciembre de 2026.

En las capturas de la landing en móvil del 2 de diciembre de 2026 se ven el menú compacto, el llamado «Ver cómo funciona» y la sección «Sobre ANITEC».

- [Inicio en móvil](../../../../assets/images/capitulo-4/tb2/landing-distribution/landing-mobile-home.webp)
- [Sobre ANITEC en móvil](../../../../assets/images/capitulo-4/tb2/landing-distribution/landing-mobile-about.webp)

## Distribución Kotlin

### 4.2.3.8. Software Deployment Evidence for Sprint Review

La documentación de Kotlin v1.0.3 identifica el paquete `pe.novatick.anitec.tf`, el código de versión 5 y la huella SHA-256 esperada. El 2 de diciembre de 2026 se verificó que la huella SHA-256 del APK recibido coincide con la oficial. El manifiesto confirmó el paquete, la versión 1.0.3, el código 5 y API mínima 24. Firebase registró una invitación, una aceptación y una descarga. La app abrió en un POCO F5 con Android 15. [Resultados y capturas](firebase-results.md). [Guía](installation-guide.md) · [Registro](README.md).

### 4.2.3.9. Team Collaboration Insights during Sprint

Richard Lozano (AikoLz) verificó la landing pública en escritorio, registró las acciones probadas y preparó la guía de instalación de Kotlin. Las capturas y los resultados por caso se encuentran en el registro de evidencia.
