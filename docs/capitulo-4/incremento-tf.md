#### 4.2.3. Incremento técnico posterior a AV2

Este registro cubre la preparación del TF y conserva la planificación histórica de los Sprints 1 y 2. El Sprint 3 planificó visitas, atenciones, tratamientos, vacunas e indicaciones. Los recorridos de reprogramación, atención asociada, edición versionada e historial cuentan con respaldo técnico. Se requiere un cierre formal de Sprint 3 y confirmación del equipo sobre la asignación de cada cambio posterior a AV2. En el Sprint 4, la consulta sin conexión sigue pendiente y el pago conserva carácter simulado. No se calculan puntos de sprints posteriores sin acta.

##### 4.2.3.1. Testing Suite Evidence for Sprint Review

Fechas en hora de Lima. Los conteos se atribuyen al SHA y al alcance de cada ejecución.

| Ejecución y repositorio | Entorno y comando | Resultado y alcance |
| --- | --- | --- |
| 01/12/2026 · anitec-platform · develop · `90c41e1e698ebe7751025eeb5aa79542c244b52a` · árbol idéntico a v1.0.1 (`4aec10c7f06606b4702c6d4ed65bf377d04fde26`). [Backend CI](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/actions/runs/46741833250) | Ubuntu 24.04, Temurin 21, JUnit y Testcontainers PostgreSQL 16.16. `./mvnw -B test`. | 577 ejecutadas, 577 aprobadas, 0 fallos, 0 errores, 0 omitidas. Agregado de pruebas unitarias y de integración. Incluye US05–US08, US14–US18 y atención veterinaria US09–US13. |
| 01/12/2026 · anitec-mobile-app-kotlin · main · v1.0.2 · `e5ca25a17a7f067152780da77ee81a42a7d2174c`. [Android CI](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/actions/runs/46757196668) | Ubuntu, JDK 21, Android SDK. Android CI compila variantes, corre JVM y ejecuta lint. | Éxito del workflow. El registro consultado no acredita el desglose numérico. |
| 01/12/2026 · anitec-mobile-app-kotlin · main · v1.0.3 · `d8eea35192cea4290b191511425c2b34ae254ee8`. [Android CI](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/actions/runs/46809031540) | Ubuntu, Temurin 21 y SDK 37. `./gradlew :app:assembleAlpha :app:assembleLabAlpha :app:assembleRelease :app:testDebugUnitTest :app:lintDebug`. | Compilación, JVM y lint aprobados. El log no lista los totales y el run carece de artefactos de pruebas. El código JVM cubre inventario, vinculaciones, visitas e identidad, entre otros (US05–US08, US14–US18, US25–US28). |
| 01/12/2026 · anitec-mobile-app-kotlin · fix/kotlin-qa-v1.0.3 · candidata en `6c1f243` y `cd3fee0`. [PR 25](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/pull/25) | Windows, Gradle/JVM, repositorios controlados. | 61 pruebas focalizadas aprobadas según el registro técnico. La cifra corresponde a la candidata, y no se traslada al CI final. |
| 01/12/2026 · Android instrumentado y revisión dirigida · v1.0.3. [PR 25](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/pull/25) | Pixel 4a, API 34. Compose con repositorio controlado y recorridos manuales de hora y navegación. | Pasó un caso instrumentado inicial de reprogramación. La tanda final quedó inconclusa por el ejecutor. Se comprobó manualmente el selector de hora y los filtros del inventario. |

##### 4.2.3.2. Comprobaciones por canal

| Canal | Evidencia y alcance |
| --- | --- |
| API histórica AV2 | S2-E01–S2-E10 fueron peticiones directas de los dos perfiles. S2-E11 y S2-E12 verificaron la barrera histórica y la falta de sesión, respectivamente. |
| Android AV2 | Figuras GAN/VET de 4.2.2.6. Acreditan estados visibles y acciones mostradas. La captura aislada no identifica SHA, backend ni la ejecución de la API que produjo el estado. |
| Android con repositorios controlados | Los casos JVM/Compose verifican manejo de errores, transiciones, filtros y lecturas posteriores a mutaciones. Los datos son sintéticos. |
| Laboratorio local V20 | QA del incremento de [visitas y atención](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/pull/19): PATCH 200 con UUID estable, lectura del horario por el ganadero, rechazo 403 por rol y 409 en el segundo cambio. Atención creada con 201, lectura por ambos perfiles y edición con incremento de versión. Estas evidencias combinan HTTP y Android según el recorrido. |
| APK firmada y Render | En v1.0.1 se comprobó la lectura del resultado por el ganadero desde la APK. En v1.0.3 se acreditó la firma, instalación y arranque de la APK en Pixel 4a. El cierre de v1.0.3 no incluyó un nuevo E2E remoto. |
| Dispositivos de integrantes | QA-006 recoge hallazgos de otros teléfonos. Queda por comprobar el retroceso predictivo en los equipos citados y registrar sus resultados con el APK final. |

Las ejecuciones anteriores corresponden a control de calidad interno. La validación con usuarios del segmento se registra por separado en 4.3.

##### 4.2.3.3. Versiones entregadas y alcance

Backend [v1.0.1](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/tree/v1.0.1), Android Kotlin [v1.0.2](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/tree/v1.0.2) y [v1.0.3](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/tree/v1.0.3) tienen etiquetas publicadas. La distribución firmada v1.0.3 (paquete `pe.novatick.anitec.tf`, código 5) coincide con la huella publicada en su [README](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/README.md) y la instalación documentada en el Pixel 4a. Flutter y Dart se prevén como un segundo cliente para Android. El apartado queda reservado hasta contar con repositorio, versión, compilación, evidencias de recorrido y pruebas.

| Hallazgo de Kotlin v1.0.3 | Resultado y límite |
| --- | --- |
| QA-001 / QA-002 | OTP centrado con edición nativa. Hora con campos inicialmente vacíos y reemplazo del valor en un toque, comprobado manualmente en Pixel. Matriz ampliada de tamaños y escalas pendiente. |
| QA-003 / QA-004 | Navegación y filtros de inventario comprobados en Pixel. La regresión JVM acredita que las ráfagas de actualización no duplican solicitudes en los casos probados. |
| QA-005 / QA-006 | JVM verifica la actualización de indicaciones al volver a Inicio. Pendientes el recorrido cruzado en dispositivos y la verificación de los gestos de retroceso en otros teléfonos. |
| QA-007 / QA-008 | Inicio distingue espera, límite y error de conexión. JVM comprueba actualización de invitaciones y ganaderos tras aceptar, con repositorio controlado. |

##### 4.2.3.4. Evidencia visual del incremento Android

Las tres figuras proceden del paquete QA Kotlin v1.0.3 conservado para el TF. En QA-02 y QA-03, los controles de la parte inferior identifican estados dirigidos de Debug. Se documenta la interfaz de espera y de error, sin atribuir los estados a una prueba de conectividad rural o a una medición de Render.

![QA-01. Bienvenida Android](../../assets/images/capitulo-4/tf/qa/00-Captura-Android-Bienvenida.png)

**QA-01.** Android, pantalla común previa a los perfiles (US25 y US27). Al abrir ANITEC se muestran las acciones de iniciar sesión y registrarse. La captura aislada no permite identificar el SHA de la compilación.

![QA-02. Preparando ANITEC](../../assets/images/capitulo-4/tf/qa/02-Preparando-ANITEC.png)

**QA-02.** Android, pantalla común (QA-007, restauración de sesión relacionada con US27). El estado de espera controlado muestra el mensaje «Preparando ANITEC».

![QA-03. Error de conexión y reintento](../../assets/images/capitulo-4/tf/qa/03-Preparando-error-red.png)

**QA-03.** Android, pantalla común (QA-007, restauración de sesión relacionada con US27). El estado de error de red controlado muestra la acción Reintentar.

Para la siguiente evidencia Android se registrará por figura: ID, rol, sprint, historia, caso, acción, resultado, versión y SHA, dispositivo, backend y archivo original sanitizado. Las nuevas capturas de laboratorio V20 podrán añadirse a este apartado con sus propios casos.
