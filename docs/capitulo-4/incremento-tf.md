#### 4.2.3. Sprint 3

El incremento clínico amplía el vínculo veterinario del Sprint 2 hacia la atención, el historial y las indicaciones. El Product Backlog original fija el alcance planificado. La estabilización del release se registra con sus fechas y versiones.

##### 4.2.3.1. Sprint Planning 3

| Elemento | Registro |
| --- | --- |
| Sprint | Sprint 3 |
| Fecha | Sin acta disponible |
| Hora | Sin acta disponible |
| Lugar | Sin acta disponible |
| Preparado por | Equipo NOVATICK (reconstrucción documental) |
| Asistentes | Sin acta disponible |
| Review anterior | API y Android acreditan operaciones de ganado, vínculo y visitas según 4.2.2. |
| Retrospectiva anterior | Distinguir la comprobación de la API, el estado de la interfaz y la autorización de negocio con sesión vigente. |
| Sprint Goal | Registrar una atención para un animal autorizado, consultar el historial y recuperar una indicación desde el perfil del propietario. |
| Velocidad | Referencia de planificación de 31 puntos por sprint. Velocidad medida sin registro. |
| Sum of Story Points | 31 puntos planificados. US09–US13, US19–US21 y SP01. |

La reconstrucción se basa en el Product Backlog (2.4.3) y en los registros de desarrollo, pruebas y ejecución (4.2.3.4–4.2.3.6).

##### 4.2.3.2. Aspect Leaders and Collaborators

La matriz reúne las responsabilidades asignadas para la revisión del TB2. L identifica al responsable del aspecto y C a quien colabora. Las contribuciones acreditadas constan en 4.2.3.9.

<div class="sprint-roster">

| Team Member | GitHub Username | Arquitectura y release | QA REST | Landing y distribución | Kotlin en dispositivo | UXPressia y conectividad | Flutter |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Jorge Brayan Ayala Fernández | jorgeayaladev | - | L | - | - | - | L |
| Johan Yonel León Morales | TheCap213 | L | C | C | C | - | C |
| Richard Enrique Lozano León | AikoLz | C | - | L | - | - | - |
| Ghiou Justinn Mauricio Silva | Justinn2006 | - | - | - | L | C | - |
| Edgar Alexander Mauricio Montes Zamora | Zenkit0 | - | - | - | C | L | - |

</div>

| Integrante | Responsabilidad asignada |
| --- | --- |
| Jorge Brayan Ayala Fernández | Flutter inicial y validación REST de autorización, revocación (US18), aislamiento entre ganaderos y disponibilidad pública del backend. |
| Johan Yonel León Morales | Team Leader. Arquitectura, revisión de PR, consolidación de Backend y Kotlin, integración de Flutter, coordinación del release e informe. |
| Richard Enrique Lozano León | Landing page, diseño adaptable, navegación y enlaces. Distribución de aplicaciones, guía de instalación y documentación del release. |
| Ghiou Justinn Mauricio Silva | QA funcional de Kotlin v1.0.3 en dispositivo físico. Recorridos ganadero y veterinario, consistencia visual, navegación y accesibilidad. |
| Edgar Alexander Mauricio Montes Zamora | User Personas y Empathy Mapping en UXPressia. Pruebas de modo avión, recuperación de red y conservación de sesión. |

##### 4.2.3.3. Sprint Backlog 3

El incremento clínico comprende atención, historial, indicaciones e investigación de pagos. Los códigos S3-R ordenan el trabajo reconstruido a partir del Product Backlog, el historial Git y las pruebas de 4.2.3.4–4.2.3.6.

Todas las horas de esta tabla son estimaciones retrospectivas para planificación. En los registros consultados no constan estimaciones originales por tarea.

<div class="sprint-backlog">

**Sprint 3 · Descomposición por tarea**

| User Story ID | Title | Task ID | Title / Description | Estimation (Hours) | Assigned To | Status |
| --- | --- | --- | --- | --- | --- | --- |
| US09 | Registrar atención veterinaria | S3-R01 | Persistir atención y vincularla a una visita cuando corresponda. | 8 | Johan | Backend acreditado |
| US09 | Registrar atención veterinaria | S3-R02 | Integrar el registro y la apertura desde la visita en Kotlin. | 8 | Johan | Caso de laboratorio acreditado |
| US09 | Registrar atención veterinaria | S3-R03 | Validar el recorrido veterinario de registro desde la APK. | 6 | Justinn (cierre TB2) | Registro observado (KQ-06) |
| US10 | Registrar tratamiento realizado | S3-R04 | Persistir tratamiento y controlar fecha y vínculo. | 6 | Johan | Contrato y regresión acreditados |
| US10 | Registrar tratamiento realizado | S3-R05 | Contrastar registro de tratamiento y su lectura en la APK. | 5 | Justinn (cierre TB2) | Tratamiento observado (KQ-07/10) |
| US11 | Registrar vacunación aplicada | S3-R06 | Persistir vacunación aplicada y comprobar restricciones de entrada. | 6 | Johan | Contrato y regresión acreditados |
| US11 | Registrar vacunación aplicada | S3-R07 | Revisar pantalla y resultado de una vacuna en dispositivo. | 5 | Justinn (cierre TB2) | Vacuna observada (KQ-07/10) |
| US12 | Programar control veterinario | S3-R08 | Crear control desde atención y exponerlo en agenda. | 6 | Johan | Integración Backend acreditada |
| US12 | Programar control veterinario | S3-R09 | Contrastar los permisos de programación y la consulta de agenda por API. | 5 | Jorge (cierre TB2) | Asignada |
| US13 | Consultar historial veterinario del animal | S3-R10 | Implementar historial y detalle en el ámbito autorizado. | 8 | Johan | Lecturas de laboratorio acreditadas |
| US13 | Consultar historial veterinario del animal | S3-R11 | Revisar la denegación en historial tras revocar y el aislamiento. | 6 | Jorge (cierre TB2) | CI previo cubre revocación |
| US13 | Consultar historial veterinario del animal | S3-R12 | Contrastar historial y detalle en las pantallas de ambos perfiles. | 6 | Justinn (cierre TB2) | Ambos perfiles observados (KQ-10) |
| US19 | Registrar indicaciones de cuidado | S3-R13 | Registrar indicación asociada a la atención y verificar persistencia. | 6 | Johan | Backend acreditado |
| US19 | Registrar indicaciones de cuidado | S3-R14 | Revisar captura y recuperación de una indicación en el recorrido móvil. | 5 | Justinn (cierre TB2) | Creación y consulta (KQ-09) |
| US20 | Modificar indicaciones de cuidado | S3-R15 | Actualizar indicación por autor y conservar su trazabilidad. | 6 | Johan | Backend acreditado |
| US20 | Modificar indicaciones de cuidado | S3-R16 | Contrastar edición de indicación y su lectura por el ganadero. | 5 | Justinn (cierre TB2) | Fallido en Android (KQ-09) |
| US21 | Consultar indicaciones de cuidado | S3-R17 | Exponer indicaciones por animal y recuperar las recientes. | 6 | Johan | Contrato y prueba JVM acreditados |
| US21 | Consultar indicaciones de cuidado | S3-R18 | Revisar recuperación de sesión y mensajes al volver a conectar. | 5 | Edgar (cierre TB2) | Asignada |
| SP01 | Validar integración de pagos y suscripciones | S3-R19 | Delimitar proveedor, modo de prueba y condiciones de publicación. | 5 | Sin registro histórico | Sin cierre registrado |
| SP01 | Validar integración de pagos y suscripciones | S3-R20 | Contrastar el caso simulado y los criterios de integración de pagos. | 4 | Sin registro histórico | Simulación disponible |
| Transversal | Trabajo del incremento | S3-R21 | Consolidar enlaces de pruebas, versión y alcance por canal. | 6 | Johan | Evidencia documental acreditada |
| Transversal | Trabajo del incremento | S3-R22 | Contrastar la distribución e identificar la APK en la guía de instalación. | 5 | Richard (cierre TB2) | Distribución interna documentada |
| Transversal | Trabajo del incremento | S3-R23 | Revisar la integración del cliente Flutter inicial para preparar su estabilización. | 6 | Johan (cierre TB2) | Asignada |

</div>

De los **31 puntos planificados**, las ocho historias funcionales (28 puntos) tienen respaldo técnico con alcance por escenario. SP01 (3 puntos) sigue en investigación. La aceptación formal queda sujeta al registro de revisión.

##### 4.2.3.4. Development Evidence for Sprint Review

| Repositorio | Rama de publicación | Commit | Mensaje y alcance | Fecha |
| --- | --- | --- | --- | --- |
| Backend | main · v1.0.1 | [058fe8d](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/058fe8d) | Completa registros clínicos y contratos de consulta del propietario. | 27/11/2026 |
| Backend | main · v1.0.1 | [ec8bafc](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/ec8bafc) | Cierra contratos clínicos y reprogramación del release académico. | 01/12/2026 |
| Backend | main · v1.0.1 | [87444a8](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/87444a8) | Contrasta las migraciones efectivas hasta V20. | 01/12/2026 |
| Backend | main · v1.0.1 | [19e9bf5](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/19e9bf5) | Mejora los correos transaccionales de verificación e invitación. | 01/12/2026 |
| Informe | develop · TB2 | [PR #44](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/pull/44) · [PR #46](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/pull/46) | Richard Lozano documentó landing y distribución. Ghiou Justinn Mauricio registró QA manual en dispositivo. | 02/12/2026 |
| Android | main · v1.0.3 | [PR 19](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/pull/19) | Consolida la consistencia visual del recorrido de visitas. | 01/12/2026 |
| Android | main · v1.0.3 | [6c1f243](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/6c1f243) y [8d48d69](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/8d48d69) | Estabilización posterior al incremento: QA dirigido, navegación y selector de hora. | 01/12/2026 |

###### Cliente Flutter

El primer commit [03a1f91](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-flutter/commit/03a1f911c41f772e3584111143e637c9301ad300) corresponde a Jorge Brayan Ayala Fernández (jorgeayaladev). Contiene un cliente Dart con pantallas, modelos, servicios REST y repositorios de autenticación, ganado y vinculación. [Código en lib/](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-flutter/tree/03a1f911c41f772e3584111143e637c9301ad300/lib) · [pubspec.yaml](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-flutter/blob/03a1f911c41f772e3584111143e637c9301ad300/pubspec.yaml).

##### 4.2.3.5. Testing Suite Evidence for Sprint Review

La interpretación de QA separa automatización, contexto del flujo y escenarios de dispositivo (Mahmud et al., 2025). Los casos de usuario también sirven para contrastar comportamientos que una compilación satisfactoria no detecta por sí sola (Fan et al., 2025).

El flujo Android CI ejecuta `assembleAlpha`, `assembleLabAlpha`, `assembleRelease`, `testDebugUnitTest` y `lintDebug`. En Backend, JUnit cubre invariantes de dominio y los escenarios HTTP con Testcontainers PostgreSQL comprueban integración y aceptación técnica. Las suites y sus fines se identifican por entorno.

Fechas en hora de Lima. Los conteos se atribuyen al SHA y al alcance de cada ejecución.

| Ejecución y repositorio | Entorno y comando | Resultado y alcance |
| --- | --- | --- |
| 01/12/2026 · anitec-platform · develop · `90c41e1e698ebe7751025eeb5aa79542c244b52a` · árbol idéntico a v1.0.1 (`4aec10c7f06606b4702c6d4ed65bf377d04fde26`). [Backend CI](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/actions/runs/46741833250) | Ubuntu 24.04, Temurin 21, JUnit y Testcontainers PostgreSQL 16.16. `./mvnw -B test`. | 577 ejecutadas, 577 aprobadas, 0 fallos, 0 errores, 0 omitidas. Agregado de pruebas unitarias y de integración. Incluye US05–US08, US14–US18 y atención veterinaria US09–US13. |
| 01/12/2026 · anitec-mobile-app-kotlin · main · v1.0.2 · `e5ca25a17a7f067152780da77ee81a42a7d2174c`. [Android CI](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/actions/runs/46757196668) | Ubuntu, JDK 21, Android SDK. Android CI compila variantes, corre JVM y ejecuta lint. | Éxito del workflow. El registro consultado no acredita el desglose numérico. |
| 01/12/2026 · anitec-mobile-app-kotlin · main · v1.0.3 · `d8eea35192cea4290b191511425c2b34ae254ee8`. [Android CI](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/actions/runs/46809031540) | Ubuntu, Temurin 21 y SDK 37. Tareas Gradle de Android CI. | Compilación, JVM y lint aprobados. El log no lista los totales y el run carece de artefactos de pruebas. El código JVM cubre inventario, vinculaciones, visitas e identidad, entre otros (US05–US08, US14–US18, US25–US28). |
| 01/12/2026 · anitec-mobile-app-kotlin · fix/kotlin-qa-v1.0.3 · candidata en `6c1f243` y `cd3fee0`. [PR 25](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/pull/25) | Windows, Gradle/JVM, repositorios controlados. | 61 pruebas focalizadas aprobadas según el registro técnico. La cifra corresponde a la candidata, y no se traslada al CI final. |
| 01/12/2026 · Android instrumentado y revisión dirigida · v1.0.3. [PR 25](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/pull/25) | Pixel 4a, API 34. Compose con repositorio controlado y recorridos manuales de hora y navegación. | Pasó un caso instrumentado inicial de reprogramación. La tanda final quedó inconclusa por el ejecutor. Se comprobó manualmente el selector de hora y los filtros del inventario. |

###### Cliente Flutter

Las ejecuciones acreditadas en esta sección corresponden a Backend y Kotlin. El repositorio Flutter aporta evidencia de código fuente inicial.

La revisión manual de Justinn aportó comprobaciones en un segundo dispositivo. El selector de hora y los filtros se observaron en el recorrido. La prueba de alineación OTP de QA-001, los límites de hora de QA-002 y el gesto predictivo de QA-006 no se acreditaron en esa ejecución. Los resultados manuales figuran en 4.2.3.6, separados de las cifras de CI.

##### 4.2.3.6. Execution Evidence for Sprint Review

###### Comprobaciones por canal

| Canal | Evidencia y alcance |
| --- | --- |
| API histórica AV2 | S2-E01–S2-E10 fueron peticiones directas de los dos perfiles. S2-E11 y S2-E12 verificaron la barrera histórica y la falta de sesión, respectivamente. |
| Android AV2 | Figuras GAN/VET de 4.2.2.6. Acreditan estados visibles y acciones mostradas. La captura aislada no identifica SHA, backend ni la ejecución de la API que produjo el estado. |
| Android con repositorios controlados | Los casos JVM/Compose verifican manejo de errores, transiciones, filtros y lecturas posteriores a mutaciones. Los datos son sintéticos. |
| Laboratorio local V20 | QA del incremento de [visitas y atención](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/pull/19): PATCH 200 con UUID estable, lectura del horario por el ganadero, rechazo 403 por rol y 409 en el segundo cambio. Atención creada con 201, lectura por ambos perfiles y edición con incremento de versión. Estas evidencias combinan HTTP y Android según el recorrido. |
| APK firmada y Render | En v1.0.1 se comprobó la lectura del resultado por el ganadero desde la APK. En v1.0.3 se acreditó la firma, instalación y arranque de la APK en Pixel 4a. El cierre de v1.0.3 no incluyó un nuevo E2E remoto. |
| Dispositivos de integrantes | QA-006 recoge hallazgos de otros teléfonos. Queda por comprobar el retroceso predictivo en los equipos citados y registrar sus resultados con el APK final. |

Las ejecuciones anteriores corresponden a control de calidad interno. La validación con usuarios del segmento se registra por separado en 4.3.

| Hallazgo de Kotlin v1.0.3 | Resultado y límite |
| --- | --- |
| QA-001 / QA-002 | OTP centrado con edición nativa. Hora con campos inicialmente vacíos y reemplazo del valor en un toque, comprobado manualmente en Pixel. Matriz ampliada de tamaños y escalas pendiente. |
| QA-003 / QA-004 | Navegación y filtros de inventario comprobados en Pixel. La regresión JVM acredita que las ráfagas de actualización no duplican solicitudes en los casos probados. |
| QA-005 / QA-006 | JVM verifica la actualización de indicaciones al volver a Inicio. Pendientes el recorrido cruzado en dispositivos y la verificación de los gestos de retroceso en otros teléfonos. |
| QA-007 / QA-008 | Inicio distingue espera, límite y error de conexión. JVM comprueba actualización de invitaciones y ganaderos tras aceptar, con repositorio controlado. |

###### Evidencia visual del incremento Android

Las tres figuras proceden del paquete QA Kotlin v1.0.3 conservado para el TF. En QA-02 y QA-03, los controles de la parte inferior identifican estados dirigidos de Debug. Se documenta la interfaz de espera y de error, sin atribuir los estados a una prueba de conectividad rural o a una medición de Render.

![QA-01. Bienvenida Android](../../assets/images/capitulo-4/tf/qa/00-Captura-Android-Bienvenida.png)

**QA-01.** Android, pantalla común previa a los perfiles (US25 y US27). Al abrir ANITEC se muestran las acciones de iniciar sesión y registrarse. La captura aislada no permite identificar el SHA de la compilación.

![QA-02. Preparando ANITEC](../../assets/images/capitulo-4/tf/qa/02-Preparando-ANITEC.png)

**QA-02.** Android, pantalla común (QA-007, restauración de sesión relacionada con US27). El estado de espera controlado muestra el mensaje «Preparando ANITEC».

![QA-03. Error de conexión y reintento](../../assets/images/capitulo-4/tf/qa/03-Preparando-error-red.png)

**QA-03.** Android, pantalla común (QA-007, restauración de sesión relacionada con US27). El estado de error de red controlado muestra la acción Reintentar.


###### Cliente Flutter

Los recorridos Android de la sección se realizaron con Kotlin. La versión y el entorno constan en cada caso.

###### QA manual en dispositivo físico (KQ-01 a KQ-16)

Ghiou Justinn Mauricio Silva probó ambos perfiles el 2 de diciembre de 2026 en un Xiaomi Redmi Note 14 Pro+ 5G, Android 16, HyperOS 3.0.307.0, por Wi-Fi. Usó cuentas y datos de prueba. Kotlin v1.0.3 es la versión de referencia. La huella de la instalación de ese dispositivo quedó sin cotejo independiente.

La matriz del responsable registra **10 casos aprobados, 1 fallido, 3 bloqueados y 2 pendientes**. Corresponde a QA manual interno.

<div class="report-device-qa">

| Casos | Resultado | Alcance y límites |
| --- | --- | --- |
| KQ-01 a KQ-04 | Aprobados | Acceso de ambos perfiles, edición del inventario, observación y vínculo activo. El ingreso del OTP y la reapertura de la ficha se completan con el registro del responsable. |
| KQ-05 y KQ-13 | Visita aprobada. Regresión visual bloqueada | Ambos perfiles muestran la visita del 3 de diciembre a las 10:30. El ejecutor reportó reprogramación. Se observó el selector de hora. Quedan la evidencia antes/después de reprogramar y la revisión visual completa del formulario OTP. |
| KQ-06, KQ-07 y KQ-10 | Aprobados | Atención registrada, tratamiento y vacuna en el detalle, e historial visible en ambos perfiles. Las capturas no permiten establecer que la atención se originara desde la visita programada. |
| KQ-08 · US12 | Bloqueado en Kotlin | Backend permite programar un control desde una atención. Kotlin consulta controles devueltos y programa visitas. Su cliente REST carece de la operación para crear ese control. |
| KQ-09 · US19–US21 | Fallido en edición | Se verificaron creación y consulta de indicaciones. Backend contempla modificaciones por el autor. El cliente evaluado ofrece alta y consulta. US20 queda abierto en móvil. |
| KQ-11 · US18 | Pendiente | Se comprobó el vínculo inicial. Falta el recorrido de revocación, denegación posterior y continuidad de la sesión veterinaria. |
| KQ-12 y KQ-14 | Aprobados en alcance probado | Baja, filtros y controles de retroceso observados. Falta comprobar el gesto predictivo en el dispositivo. |
| KQ-15 y KQ-16 | Idioma y accesibilidad bloqueados. Figma pendiente | No se identificó selector interno. Hay recursos en inglés. Quedaron sin ejecutar el cambio desde Ajustes de Android, la fuente ampliada y la comparación con Figma. |

</div>

La API exige un horario futuro para visitas y controles y acepta fecha actual o anterior para atención, tratamiento y vacunación. Si una solicitud incumple esas reglas o carece de vínculo válido, el rechazo esperado acredita el control correspondiente cuando se captura la ejecución. [Matriz y capturas de Justinn](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/blob/c1b67f1452e0c0552200c19d89699f0451cd938b/docs/evidence/tb2/kotlin-device-qa/README.md) · [OpenAPI Backend v1.0.1](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/docs/api/openapi.yaml) · [Cliente REST Kotlin v1.0.3](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/infrastructure/LinkingApi.kt).

<figure style="text-align:center;">
  <img src="../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-10-vet-history.png" alt="Detalle clínico visto por el veterinario" style="display:inline-block;width:auto;height:77mm;margin:0 2mm;" />
  <img src="../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-10-farmer-detail.png" alt="Detalle clínico visto por el ganadero" style="display:inline-block;width:auto;height:77mm;margin:0 2mm;" />
  <figcaption>KQ-07 y KQ-10. Tratamiento y vacuna de prueba en el historial de ambos perfiles, 02/12/2026.</figcaption>
</figure>

##### 4.2.3.7. Services Documentation Evidence for Sprint Review

Rutas relativas a `/api/v1`. Las operaciones clínicas usan sesión Bearer y el backend aplica rol, propiedad, autoría y vínculo según el recurso. Los identificadores de los ejemplos son variables documentales.

| Método y ruta | Entrada o filtro | Respuesta y criterio |
| --- | --- | --- |
| POST `/attentions` | `animalId`, título, fecha y datos clínicos. `visitId` opcional. | 201 con atención registrada. US09. |
| GET `/attentions/{attentionId}` | UUID de atención. | 200 con detalle autorizado. US13. |
| PUT `/attentions/{attentionId}` | UUID, versión y datos editables. | 200 con nueva versión; 409 ante versión obsoleta. |
| POST `/attentions/{attentionId}/treatments` | UUID y datos del tratamiento aplicado. | Registro del tratamiento para el historial. US10. |
| POST `/attentions/{attentionId}/vaccinations` | UUID y datos de vacuna y fecha aplicada. | Registro de la vacuna para el historial. US11. |
| POST, PUT y GET `/attentions/{attentionId}/instructions` | UUID y `content` al escribir. | Creación, modificación y consulta según autorización. US19–US21. |
| GET `/attentions/recent-care` | Paginación según contrato. | Indicaciones recientes del perfil ganadero. US21. |
| POST `/visits/follow-up` | Atención de origen y fecha de seguimiento. | Control vinculado a la atención de origen. US12. |
| GET `/visits` y GET `/visits/upcoming` | Rango en agenda veterinaria o próxima visita del ganadero. | Listados según rol. `attentionId` indica una atención asociada a la cita cuando corresponde. |
| PATCH `/visits/{visitId}/schedule` | UUID y `scheduledAt` futuro. | 200, conserva UUID. Se verificaron 403 por rol y 409 al repetir la reprogramación. |

Ejemplo de solicitud de reprogramación con fecha ficticia.

```http
PATCH /api/v1/visits/{visitId}/schedule
Content-Type: application/json

{"scheduledAt":"2027-01-14T15:30:00Z"}
```

El contrato incluye parámetros, estados y límites de los DTO. [OpenAPI v1.0.1](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/docs/api/openapi.yaml) · [Swagger UI](https://anitec-staging.onrender.com/api-docs/).

##### 4.2.3.8. Software Deployment Evidence for Sprint Review

Backend v1.0.1 se publicó en Render con Neon PostgreSQL 18.7 y Flyway V20. En la comprobación registrada, Health devolvió 200 y Swagger presentó el contrato. Resend entregó los correos de prueba personalizados de OTP e invitación. Los ensayos clínicos del laboratorio no se atribuyen al entorno público.

La distribución Android v1.0.3 utiliza la APK firmada con paquete `pe.novatick.anitec.tf` y código 5. La instalación y arranque se acreditaron en Pixel 4a. El manifiesto y la huella del binario de entrega coinciden con el README etiquetado. SHA-256: `2dcb0d14973ca5e0b9eaf347f84d02e065c4c6bbe5b7c85051fd1d6617cb1690`. El paso de firma e instalación tiene un alcance distinto del registro de distribución a probadores. [Backend v1.0.1](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/tree/v1.0.1) · [Kotlin v1.0.3](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/README.md) · [Landing en GitHub Pages](https://upc-pre-202620-1acc0238-13980-novatick.github.io/anitec-website/).

###### Distribución interna de Android

Richard Lozano registró una invitación aceptada y una descarga de Kotlin 1.0.3 (código 5) en Firebase App Distribution, proyecto `anitec-19a87`. Sus capturas muestran el arranque y formularios iniciales en un POCO F5 con Android 15. La APK cotejada en la guía coincide, por huella, paquete y versión, con el binario oficial de entrega.

El Team Leader confirmó posteriormente el acceso al proyecto, la publicación de la versión, su propia descarga e instalación desde Firebase en el celular y dos probadores con invitación aceptada y descarga confirmada. Se incorporan progresivamente los demás integrantes. Los estados de descarga se distinguen de la instalación confirmada. [Guía de instalación](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/blob/14871b71ce7a6dc1b60b31661d458a5d13dfd852/docs/evidence/tb2/landing-distribution/installation-guide.md) · [Registro de Richard](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/blob/14871b71ce7a6dc1b60b31661d458a5d13dfd852/docs/evidence/tb2/landing-distribution/README.md) · [Estados de Firebase App Distribution](https://firebase.google.com/docs/app-distribution/android/distribute-console).

###### Cliente Flutter

La distribución móvil identificada en esta revisión corresponde a Android Kotlin. El repositorio Flutter aporta el código inicial del cliente multiplataforma.

##### 4.2.3.9. Team Collaboration Insights during Sprint

Los commits de Backend y Kotlin de 4.2.3.4 acreditan el incremento clínico y el QA dirigido. La matriz 4.2.3.2 documenta la distribución de la revisión del release.

| Integrante | Aporte acreditado | Evidencia |
| --- | --- | --- |
| Jorge Brayan Ayala Fernández | Desarrollo inicial de Flutter y antecedentes de backlog. | [03a1f91](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-flutter/commit/03a1f911c41f772e3584111143e637c9301ad300) · 4.2.2.9 |
| Johan Yonel León Morales | Consolidación clínica, QA dirigido de Kotlin y revisión del release. | [8d48d69](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/8d48d69b1db50717d7d29530ff06ea54e32f8dc2) · [PR #26](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/pull/26) |
| Richard Enrique Lozano León | QA de landing, guía de instalación y distribución interna documentadas en la [PR #44](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/pull/44). | [c7cb511](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/c7cb511) · [4473d98](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/4473d98) |
| Ghiou Justinn Mauricio Silva | Pruebas funcionales y visuales en dispositivo Android, con resultados y límites en la [PR #46](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/pull/46). | [ff9b6dc](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/ff9b6dc) · [77b790d](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/77b790d) |
| Edgar Alexander Mauricio Montes Zamora | Capturas veterinarias e integración de evidencias históricas. | [03f0094](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/03f0094) · [PR #37](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/pull/37) |

El Participant Performance Report del Anexo B del enunciado documenta la evaluación de cada integrante. Las confirmaciones de cumplimiento y la calificación corresponden al Team Leader.
