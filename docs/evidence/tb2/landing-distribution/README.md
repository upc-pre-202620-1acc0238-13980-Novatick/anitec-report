# TB2 · Pruebas de landing y distribución Kotlin

- Responsable: Richard Enrique Lozano León (`AikoLz`).
- Base del informe: `develop`, `3ebed171c8fd006811ccddc45e82f39db8316391`, con PR #42 y #43 integradas.
- Ejecución de la landing: 2 de diciembre de 2026, 10:47–10:48 (Lima, UTC−05:00), desde una pestaña nueva de Chrome remoto, sin confirmar modo incógnito.
- Entorno: [landing pública en GitHub Pages](https://upc-pre-202620-1acc0238-13980-novatick.github.io/anitec-website/). Se probó la versión servida por esa URL. La página no expone un identificador de la compilación.
- Versión móvil de referencia: [Kotlin v1.0.3](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/tree/v1.0.3), commit `d8eea35192cea4290b191511425c2b34ae254ee8` indicado para la entrega. Paquete esperado `pe.novatick.anitec.tf`, código 5. Datos de identificación tomados del README de la etiqueta.
- Verificación de la APK: 2 de diciembre de 2026, 10:52 (Lima), terminal Linux. Se calculó SHA-256 con `sha256sum` y se leyó el manifiesto del APK adjunto. Se detectó el bloque de firma APK y la integridad se contrastó con la huella oficial.

| ID | Alcance | Acción | Esperado | Obtenido | Estado | Evidencia |
| --- | --- | --- | --- | --- | --- | --- |
| LD-01 | Carga pública | Abrir la URL en Chrome e inspeccionar el título, contenido y recursos visibles. Consultar HTTP por separado. | Página accesible y recursos principales visibles. | HTTP 200 en la consulta directa. Chrome mostró el título, el contenido y la imagen principal. | Pass | [LD-01](../../../../assets/images/capitulo-4/tb2/landing-distribution/LD-01-desktop.png) |
| LD-04 | Navegación, CTA, contacto y descarga | Activar las anclas de cabecera y los CTA. Activar el botón de contacto e inspeccionar los controles visibles. | Enlaces internos operativos y acceso a las acciones ofrecidas. | Seis controles navegaron a las anclas esperadas. El contacto mostró un aviso de indisponibilidad. No se observó un control de descarga. | Fail | [LD-04](../../../../assets/images/capitulo-4/tb2/landing-distribution/LD-04-navigation.png) |
| LD-05 | Idioma | Abrir una pestaña nueva, inspeccionar el idioma declarado y buscar selector. | Inglés predeterminado y cambio a español si se ofrece. | Documento `lang="es"`, contenido en español y sin selector visible. El idioma del navegador no se pudo confirmar. | Fail | [LD-05](../../../../assets/images/capitulo-4/tb2/landing-distribution/LD-05-language.png) |
| LD-06 | Teclado | Recorrer el enlace de salto y el logotipo con Tab y Shift+Tab. Activar el salto con Enter. | Foco visible y activación con teclado. | El foco llegó al logotipo y volvió al enlace de salto. Ambos coincidieron con `:focus-visible`. Enter activó `#inicio`. Alcance limitado a esos dos controles. | Pass | [LD-06](../../../../assets/images/capitulo-4/tb2/landing-distribution/LD-06-keyboard.png) |
| LD-07 | Integridad APK | Calcular SHA-256 y leer el manifiesto del APK adjunto. | Coincidencia del APK firmado con la huella y la versión registradas. | Huella idéntica a la oficial: `2dcb0d14973ca5e0b9eaf347f84d02e065c4c6bbe5b7c85051fd1d6617cb1690`. Manifiesto: `pe.novatick.anitec.tf`, versión `1.0.3`, código 5, minSdk 24. | Pass | [README Kotlin v1.0.3](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/README.md#probar-la-apk-oficial) |

### Tamaños de ventana

| Vista | Tamaño de referencia (px CSS) | Tamaño ejecutado |
| --- | --- | --- |
| Escritorio | Ventana disponible | 1348 × 936 |
| Móvil simulado | 390 × 844 | — |

### Enlaces y acciones

| Control | Destino o resultado observado |
| --- | --- |
| Inicio | `#inicio` |
| Funciones | `#funciones` |
| Cómo funciona | `#como-funciona` |
| Sobre ANITEC | `#sobre-anitec` |
| Conoce la aplicación | `#perfiles` |
| Ver cómo funciona | `#como-funciona` |
| Ir al contenido | `#inicio` al activar con Enter |
| Logotipos y enlaces del pie | Sus atributos apuntan a las secciones de inicio y navegación. |
| ¿Quieres conocer más sobre ANITEC? | Diálogo que indica que el canal de contacto no está disponible. |
| Descarga | Sin control visible en la página revisada. |

Las cuatro capturas corresponden a la landing pública, rol visitante, el 2 de diciembre de 2026.


### Landing en móvil

En las capturas de la landing en móvil del 2 de diciembre de 2026 se ven el menú compacto, el llamado «Ver cómo funciona» y la sección «Sobre ANITEC».

- [Inicio en móvil](../../../../assets/images/capitulo-4/tb2/landing-distribution/landing-mobile-home.webp)
- [Sobre ANITEC en móvil](../../../../assets/images/capitulo-4/tb2/landing-distribution/landing-mobile-about.webp)

### Distribución y apertura de Kotlin

Firebase registró una invitación, una aceptación y una descarga. La app abrió en un POCO F5 con Android 15. [Resultados y capturas](firebase-results.md).
