#### 4.2.3. Sprint 3

El incremento clínico amplía el vínculo veterinario del Sprint 2 hacia la atención, el historial y las indicaciones. El Product Backlog original fija el alcance planificado. La estabilización del release se registra con sus fechas y versiones.

##### 4.2.3.1. Sprint Planning 3

| Elemento | Registro |
| --- | --- |
| Sprint | Sprint 3 |
| Fecha | |
| Hora | |
| Lugar | |
| Preparado por | |
| Asistentes | |
| Sprint 2 Review Summary | API y Android acreditan operaciones de ganado, vinculación y visitas según §4.2.2. La aceptación formal se registra por separado. |
| Sprint 2 Retrospective Summary | La evidencia técnica de §4.2.2 identifica la necesidad de distinguir API, interfaz y autorización con sesión vigente. |
| Sprint 3 Goal | Consolidar los antecedentes, resultados y cuidados del animal para ambos roles autorizados. El criterio de demostración es registrar una atención, consultar su historial y recuperar la indicación desde el perfil propietario. |
| Sprint 3 Velocity | |
| Sum of Story Points | 31 planificados según §2.4.3. |

##### 4.2.3.2. Aspect Leaders and Collaborators

La propuesta de responsabilidades para la revisión del release se registra separada de las contribuciones acreditadas en §4.2.3.9. L indica liderazgo propuesto y C colaboración propuesta.

| Integrante | Arquitectura e integración | Backend y contratos | Android y diagramas | Landing y distribución | QA y despliegue |
| --- | --- | --- | --- | --- | --- |
| Johan Yonel León Morales | L | C | C | | C |
| Jorge Brayan Ayala Fernández | C | L | | | C |
| Richard Enrique Lozano León | | | | L | C |
| Ghiou Justinn Mauricio Silva | C | | L | C | |
| Edgar Alexander Mauricio Montes Zamora | | C | C | | L |

##### 4.2.3.3. Sprint Backlog 3

La tabla relaciona los ítems planificados con el trabajo técnico identificable. Las columnas de gestión del tablero se reservan al registro original del equipo.

| ID · SP | Historia | Task ID | Descripción de trabajo | Horas | Asignado | Estado del tablero | Resultado verificable |
| --- | --- | --- | --- | --- | --- | --- | --- |
| US09 · 5 | Registrar atención | | Registrar atención con vínculo y animal visible; asociarla a visita si corresponde. | | | | Integración HTTP 201 y apertura desde visita asociada en el laboratorio V20. |
| US10 · 3 | Registrar tratamiento | | Registrar tratamiento con fecha en una atención autorizada. | | | | Contrato y regresiones clínicas acreditan persistencia; consultar el caso de APK aplicable por versión. |
| US11 · 3 | Registrar vacunación | | Registrar vacunación aplicada con sus datos y fecha. | | | | Contrato y regresiones clínicas; la UI forma parte del incremento Kotlin. |
| US12 · 3 | Programar control | | Programar control desde la atención y comprobar agenda y permisos. | | | | Contrato de seguimiento y suite backend. La prueba de reprogramación aporta evidencia de alcance complementario. |
| US13 · 5 | Consultar historial | | Consultar historial y detalle en el ámbito del propietario o veterinario autorizado. | | | | Contrato y recorridos de lectura V20. Backend cubre denegación con vínculo revocado. |
| US19 · 3 | Registrar indicación | | Registrar indicación asociada a una atención autorizada. | | | | Operación e integración backend; Compose documenta la interfaz del incremento. |
| US20 · 3 | Modificar indicación | | Modificar la indicación por el autor y conservar trazabilidad. | | | | Contrato y cobertura backend. La edición general de atención con versión se verifica por separado de la indicación. |
| US21 · 3 | Consultar indicaciones | | Consultar indicaciones del animal en el ámbito autorizado. | | | | Contrato de indicaciones y consulta de recientes. JVM respalda la actualización al volver a Inicio. |
| SP01 · 3 | Investigar pagos | | Investigar el proveedor, modo de prueba y condiciones de publicación. | | | | El backend simula pagos. No se acredita el cierre de la investigación ni integración Stripe. |

**Balance.** Los 31 puntos son planificados. Ocho historias funcionales equivalen a 28 puntos del backlog y tienen respaldo técnico, con alcance distinto por caso. No se acredita un total de puntos formalmente aceptados. SP01 permanece sin cierre. Las historias asignadas al Sprint 4 conservan su planificación original.

##### 4.2.3.4. Development Evidence for Sprint Review

| Repositorio | Rama de publicación | Commit | Mensaje y alcance | Fecha |
| --- | --- | --- | --- | --- |
| Backend | main · v1.0.1 | [058fe8d](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/058fe8d) | Completa registros clínicos y contratos de consulta del propietario. | 27/11/2026 |
| Backend | main · v1.0.1 | [ec8bafc](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/ec8bafc) | Cierra contratos clínicos y reprogramación del release académico. | 01/12/2026 |
| Backend | main · v1.0.1 | [87444a8](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/87444a8) | Contrasta las migraciones efectivas hasta V20. | 01/12/2026 |
| Backend | main · v1.0.1 | [19e9bf5](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/19e9bf5) | Mejora los correos transaccionales de verificación e invitación. | 01/12/2026 |
| Android | main · v1.0.3 | [PR 19](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/pull/19) | Consolida la consistencia visual del recorrido de visitas. | 01/12/2026 |
| Android | main · v1.0.3 | [6c1f243](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/6c1f243) y [8d48d69](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/8d48d69) | Estabilización posterior al incremento: QA dirigido, navegación y selector de hora. | 01/12/2026 |

###### Flutter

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

###### Flutter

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


###### Flutter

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

La distribución Android v1.0.3 utiliza la APK firmada con paquete `pe.novatick.anitec.tf` y código 5. La instalación y arranque se acreditaron en Pixel 4a. El paso de firma e instalación tiene un alcance distinto del registro de distribución a probadores. [Backend v1.0.1](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/tree/v1.0.1) · [Kotlin v1.0.3](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/README.md) · [Landing en GitHub Pages](https://upc-pre-202620-1acc0238-13980-novatick.github.io/anitec-website/).

###### Flutter

##### 4.2.3.9. Team Collaboration Insights during Sprint

La autoría verificable de los cambios clínicos y del QA final de la tabla §4.2.3.4 corresponde a TheCap213. Las contribuciones históricas de los cinco integrantes se documentan en §4.2.2.9. Las filas de liderazgo propuesto de §4.2.3.2 expresan la distribución de la revisión. La evaluación individual se realiza en el Participant Performance Report del Team Leader.

###### Flutter
