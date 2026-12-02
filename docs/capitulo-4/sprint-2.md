<div align="justify">

#### 4.2.2. Sprint 2

El segundo sprint desarrolla la coordinación entre ganaderos y veterinarios mediante observaciones, vinculaciones y visitas. El incremento Android integra estos recorridos con el backend y permite al ganadero consultar las visitas programadas por su veterinario. También incorpora la baja lógica de animales y continúa la integración de cuentas e inventario iniciada en el sprint anterior.

##### 4.2.2.1. Sprint Planning 2

El objetivo es que ambos perfiles compartan la información autorizada del ganado y coordinen una visita. El alcance se relaciona con las historias asignadas al Sprint 2 en el Product Backlog.

| Elemento                       | Registro                                                                                                                                                           |
| ------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Sprint #                       | Sprint 2.                                                                                                                                                          |
| Date                           | 2026-11-06.                                                                                                                                                        |
| Time                           | 08:30 PM.                                                                                                                                                          |
| Location                       | Reunión virtual por Discord.                                                                                                                                       |
| Prepared By                    | Equipo NOVATICK.                                                                                                                                                   |
| Attendees                      | Jorge Brayan Ayala Fernández / Johan Yonel León Morales / Richard Enrique Lozano León / Ghiou Justinn Mauricio Silva / Edgar Alexander Mauricio Montes Zamora.     |
| Sprint 1 Review Summary        | El informe anterior registra la landing publicada y avances de identidad e inventario en el backend. La integración móvil figuraba pendiente.                      |
| Sprint 1 Retrospective Summary | El seguimiento del incremento requiere mantener actualizados el informe y las evidencias junto con los cambios de implementación.                                  |
| Sprint 2 Goal                  | Permitir que un ganadero autorice a un veterinario para consultar sus animales y que una visita programada por este último pueda consultarse desde ambos perfiles. |
| Métrica de cumplimiento        | Una invitación aceptada habilita el vínculo y una visita conserva el mismo identificador en la agenda veterinaria y en las próximas visitas del ganadero.          |
| Sprint 2 Velocity              | Referencia de planificación: aproximadamente 31 puntos por sprint, según el Product Backlog. No corresponde a velocidad medida.                                    |
| Sum of Story Points            | 29 puntos planificados: US05, US06, US14, US15, US16, US17, US18, US07, US08 y SP02.                                                                               |

Las comprobaciones por API respaldan el recorrido principal. Los 29 puntos corresponden al alcance planificado; el estado de cada tarea se presenta en el Sprint Backlog.

##### 4.2.2.2. Aspect Leaders and Collaborators

La coordinación del Sprint 2 se distribuye entre gestión del ganado, vinculación veterinaria, visitas, validación funcional y documentación. Cada integrante asume el liderazgo de un aspecto y colabora en los demás, para compartir la revisión del incremento y evitar que una sola persona concentre todas las responsabilidades.

| Team Member                             | GitHub Username | Gestión del ganado | Vinculación veterinaria | Visitas y agenda | Validación funcional | Documentación del sprint |
| --------------------------------------- | --------------- | ------------------ | ----------------------- | ---------------- | -------------------- | ------------------------ |
| Ayala Fernandez, Jorge Brayan           | jorgeayaladev   | L                  | C                       | C                | C                    | C                        |
| León Morales, Johan Yonel               | TheCap213       | C                  | L                       | C                | C                    | C                        |
| Lozano Leon, Richard Enrique            | AikoLz          | C                  | C                       | C                | C                    | L                        |
| Mauricio Silva, Ghiou Justinn           | Justinn2006     | C                  | C                       | L                | C                    | C                        |
| Montes Zamora, Edgar Alexander Mauricio | Zenkit0         | C                  | C                       | C                | L                    | C                        |

L identifica al responsable de coordinar el aspecto y C al colaborador. Los aportes con evidencia se documentan en 4.2.2.9. La coordinación comprende organizar las tareas, reunir las observaciones y comunicar los resultados de la revisión.

##### 4.2.2.3. Sprint Backlog 2

Las tareas permiten gestionar el ganado y coordinar la atención mediante un vínculo autorizado. Los responsables coordinan su seguimiento de acuerdo con los aspectos de la matriz de colaboración. Los estados distinguen el avance de implementación del cierre de cada historia.

| User Story Id | Title                                   | Task Id | Title / Description                                                 | Estimation (Hours) | Assigned To | Status    |
| ------------- | --------------------------------------- | ------- | ------------------------------------------------------------------- | ------------------ | ----------- | --------- |
| US05          | Dar de baja a un animal                 | S2-T01  | Integrar la baja lógica y consultar el estado resultante.           | —                  | Jorge       | To-Review |
| US06          | Registrar observación sobre un animal   | S2-T02  | Registrar y recuperar las observaciones del animal.                 | —                  | Jorge       | To-Review |
| US14          | Enviar invitación de vinculación        | S2-T03  | Enviar la invitación al correo del veterinario.                     | —                  | Johan Yonel | To-Review |
| US15          | Responder invitación de vinculación     | S2-T04  | Procesar la respuesta y habilitar el vínculo aceptado.              | —                  | Johan Yonel | To-Review |
| US16          | Consultar invitaciones pendientes       | S2-T05  | Recuperar las invitaciones del veterinario autenticado.             | —                  | Johan Yonel | To-Review |
| US17          | Consultar vinculaciones activas         | S2-T06  | Consultar vínculos, ganaderos y animales autorizados.               | —                  | Johan Yonel | To-Review |
| US18          | Revocar acceso del veterinario          | S2-T07  | Integrar la revocación y comprobar la pérdida de acceso.            | —                  | Johan Yonel | To-Review |
| US07          | Programar visita veterinaria            | S2-T08  | Crear la visita sobre un animal del ganadero vinculado.             | —                  | Justinn     | To-Review |
| US08          | Consultar agenda de visitas y controles | S2-T09  | Recuperar la agenda y las próximas visitas del ganadero.            | —                  | Justinn     | To-Review |
| SP02          | Validar notificaciones en Android e iOS | S2-T10  | Investigar los requisitos y límites de notificación por plataforma. | —                  | Edgar       | To-do     |

La tabla conserva los estados registrados durante el Sprint Review. Los 29 puntos corresponden a la planificación. Los resultados observados por operación se identifican con los casos S2-E01 a S2-E12 y las figuras GAN y VET de la sección 4.2.2.6.

Para US18, el criterio de aceptación se comprueba con tres consultas de animales mediante sesiones veterinarias válidas: acceso con vínculo activo, acceso después de que el ganadero revoque ese vínculo y acceso desde otra cuenta veterinaria sin vínculo. Se espera acceso solo en el primer caso. S2-E11 y S2-E12 corresponden al control de entrada de staging y de sesión.

###### Cierre de aceptación del Sprint 2

Los puntos proceden del Product Backlog. El estado histórico del tablero se conserva. Debajo se documenta el cierre retrospectivo con el alcance verificable de cada historia.

| Ítem | Criterio y caso | Resultado comprobado | Aceptación |
| --- | --- | --- | --- |
| US05 · 3 | Baja y estado persistente. S2-E06. | HTTP 200 e INACTIVO. Baja implementada. | En revisión. Falta corroborar el cierre de todos los criterios, incluidos controles y confirmación de UI. |
| US06 · 2 | Registrar y recuperar la observación. S2-E05. | HTTP 201/200. Registro implementado. | En revisión. Falta acta y respaldo del recorrido Android y sus validaciones de entrada. |
| US14 · 5 | Enviar a veterinario habilitado, rechazar destinatario no elegible y duplicados. S2-E07 y CI v1.0.1. | HTTP 201, 422 y 409 según el caso, confirmación visible GAN-02. | Verificación técnica acreditada. Aceptación formal por confirmar. |
| US15 · 3 | Aceptar o rechazar y actualizar el estado. S2-E07, VET-01 y QA Compose histórico. | HTTP 200 al aceptar. Rechazo cubierto con datos controlados. | En revisión. Falta respaldo del rechazo E2E. |
| US16 · 2 | Recuperar pendientes del veterinario autenticado. S2-E07 y VET-01. | HTTP 200 con la invitación, acceso del otro rol denegado en CI. | Verificación técnica acreditada. Aceptación formal por confirmar. |
| US17 · 2 | Mostrar los vínculos y los animales permitidos. S2-E07/E08, GAN-03, VET-02/03. | HTTP 200 y vista del vínculo activo con sus animales. | Verificación del caso positivo. Aceptación formal por confirmar. |
| US18 · 3 | Revocar y verificar denegación con sesión vigente. CI v1.0.1. | Revocación y 403 posterior verificados en integración HTTP. | Abierta hasta completar el recorrido combinado con dos ganaderos y Android. |
| US07 · 3 | Programar visita con vínculo activo y ver su detalle. S2-E09, VET-05/06 y CI v1.0.1. | HTTP 201, detalle visible y denegación por vínculo ausente en la prueba de programación. | En revisión. Falta cierre formal de criterios y variantes de agenda. |
| US08 · 3 | Recuperar visitas y controles de la agenda. S2-E09 y GAN-04/VET-04/06. | Coincidencia de la visita en ambos perfiles. | En revisión. Falta evidencia histórica de agenda con controles y cierre formal. |
| SP02 · 3 | Validar avisos en Android e iOS, en primer y segundo plano. | Investigación pendiente. | Abierta. |

**Balance.** 29 puntos planificados. Las nueve historias funcionales, equivalentes a 26 puntos previstos, tienen implementación y evidencia de al menos un escenario. Los 3 puntos de SP02 siguen pendientes. La evidencia disponible acredita 0 puntos con **aceptación formal registrada**. El total real de puntos completados queda sin determinar hasta el acta de revisión.

**Retrospectiva técnica.** Las verificaciones de API se registraron con resultados concretos. Faltó vincular la evidencia móvil con versión y entorno, y documentar la aceptación por criterio. En el siguiente cierre, cada historia deberá acompañarse de identificador de ejecución, canal de prueba, resultado y decisión del equipo.

###### US18 · Revocación y autorización veterinaria

El contrato define `GET /animals/{animalId}` y `DELETE /vet-links/{linkId}` bajo `/api/v1`. Se documenta el acceso a datos, manteniendo una sesión veterinaria válida. [OpenAPI v1.0.1](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/docs/api/openapi.yaml) · [Prueba de integración ejecutada](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/test/java/com/anitec/backend/SmokeTests.java#L413).

| Paso | Evidencia disponible o por obtener |
| --- | --- |
| 1. Veterinario inicia sesión antes de vincularse. | El fixture autenticado de CI proporciona una sesión válida y se reutiliza en el mismo recorrido. |
| 2. Consulta un animal del ganadero sin vínculo. | Debe devolver 403. Pendiente adjuntar el resultado específico de lectura **antes** de aceptar la invitación. |
| 3. Ganadero envía y veterinario acepta. | POST 201 y PUT 200 en CI y S2-E07. VET-01 da contexto de la interfaz. |
| 4. Veterinario consulta el animal permitido. | GET 200 y el inventario contiene el animal vinculado en CI. S2-E08 y VET-03 respaldan el caso positivo. |
| 5. Consulta el animal de un segundo ganadero sin vínculo. | Debe devolver 403 y no figurar en el listado. Pendiente el resultado explícito para este par durante el recorrido. |
| 6. Ganadero revoca el vínculo. | DELETE 200, repetición idempotente y liberación de cupo en CI. Hay cobertura Compose del diálogo con repositorio controlado. |
| 7. Veterinario vuelve a consultar con la misma sesión. | GET del animal devuelve 403 y el inventario queda vacío en CI. Falta el recorrido equivalente en la APK y acreditar que la sesión sigue operativa con una lectura de perfil 200. |

Para Backend queda pendiente adjuntar una traza sanitizada con dos ganaderos, un veterinario, los pasos 2 y 5 y el control de sesión al final. Para Kotlin queda pendiente la secuencia de envío, aceptación, lectura, revocación y recarga con la APK identificada y evidencia del laboratorio autorizado. Los 401 sin JWT y los 403 de la antigua barrera staging no verifican la pérdida de permisos de negocio.

##### 4.2.2.4. Development Evidence for Sprint Review

La implementación Android incorpora edición y baja de animales, observaciones, invitaciones, vinculaciones y visitas. El backend dispone de los servicios utilizados por estos recorridos. Los siguientes commits permiten localizar los cambios; las fechas corresponden a sus registros Git.

| Repository               | Branch  | Commit Id                                                                                                    | Commit Message                                                           | Commit Message Body | Committed on |
| ------------------------ | ------- | ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------ | ------------------- | ------------ |
| anitec-mobile-app-kotlin | main    | [0bd45fd](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/0bd45fd) | feat(livestock): edit and deactivate animals in Kotlin                   | —                   | 10/11/2026   |
| anitec-mobile-app-kotlin | main    | [4426451](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/4426451) | feat(livestock): add rancher animal observations                         | —                   | 11/11/2026   |
| anitec-mobile-app-kotlin | main    | [a4a74cf](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/a4a74cf) | feat(linking): integrate invitations and veterinary links for both roles | —                   | 11/11/2026   |
| anitec-mobile-app-kotlin | main    | [9c92f5f](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/9c92f5f) | feat(visits): implement veterinary scheduling agenda and visit details   | —                   | 12/11/2026   |
| anitec-mobile-app-kotlin | main    | [47a29fd](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/47a29fd) | feat(visits): connect rancher upcoming visits and read-only details      | —                   | 12/11/2026   |
| anitec-platform          | develop | [1bb9787](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/1bb9787)          | feat(care): expose farmer upcoming visits                                | —                   | 12/11/2026   |

La revisión Android toma como referencia `main`, commit `7492073`. Las funciones clínicas en desarrollo fuera de esa referencia no forman parte del incremento evaluado.

##### 4.2.2.5. Testing Suite Evidence for Sprint Review

El repositorio Android contiene tests JVM de repositorios y ViewModels, junto con pruebas instrumentadas de Compose. El backend contiene pruebas de aceptación integral sobre PostgreSQL temporal. Se distinguen estas pruebas versionadas de las solicitudes ejecutadas contra Render durante la evaluación.

| Relación               | Archivos de pruebas                                               | Comportamientos cubiertos por el código de test                                                   |
| ---------------------- | ----------------------------------------------------------------- | ------------------------------------------------------------------------------------------------- |
| US05                   | AnimalMutationTest.kt                                             | Edición y baja de animales, validaciones y tratamiento de errores.                                |
| US06                   | AnimalObservationTest.kt, ObservationDateTest.kt                  | Registro de observaciones y tratamiento de fechas.                                                |
| US14-US18              | LinkingRepositoryTest.kt, LinkingViewModelTest.kt                 | Invitaciones, respuestas, vínculos, permisos y aislamiento de cuentas.                            |
| US07-US08              | VisitRepositoryTest.kt, VisitsViewModelTest.kt, VisitInputTest.kt | Programación, agenda, validación de entrada y respuestas del servicio.                            |
| Próximas visitas       | FarmerVisitRepositoryTest.kt, FarmerVisitsViewModelTest.kt        | Consulta de visitas del ganadero y actualización de estado de presentación.                       |
| Aceptación del backend | MvpFunctionalAcceptanceTests.java                                 | Recorridos integrados con componentes reales y base temporal, según la documentación del backend. |

Pruebas Android: [src/test](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/tree/main/app/src/test) y [src/androidTest](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/tree/main/app/src/androidTest). Pruebas del backend: [src/test](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/tree/develop/src/test).

| Repository               | Branch  | Commit Id                                                                                                    | Commit Message                                                                | Commit Message Body | Committed on |
| ------------------------ | ------- | ------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------- | ------------------- | ------------ |
| anitec-mobile-app-kotlin | main    | [53777cb](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/53777cb) | test(linking): cover contracts, account isolation and bilingual Compose flows | —                   | 11/11/2026   |
| anitec-platform          | develop | [bcc31f9](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/bcc31f9)          | test(mvp): validate integrated backend acceptance flows                       | —                   | 06/11/2026   |

El inventario identifica el código de pruebas versionado. Los conteos de ejecución verificables para las versiones del TF están en 4.2.3.1. Los casos HTTP y las capturas AV2 de la sección siguiente se registran por separado.

##### 4.2.2.6. Execution Evidence for Sprint Review

Se realizaron solicitudes contra `https://anitec-staging.onrender.com/api/v1/` con dos cuentas nuevas y datos identificados como QA. La verificación utilizó los códigos recibidos en los buzones de prueba. No se incluyen credenciales ni identificadores privados en las evidencias.

| Caso   | Operación                                                   | Resultado observado                                                                                            |
| ------ | ----------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------- |
| S2-E01 | Registrar y verificar ganadero y veterinario.               | Registro 201, verificación 200 y correos recibidos para ambos perfiles.                                        |
| S2-E02 | Iniciar y cerrar sesión en ambas cuentas.                   | Respuestas 200 en ambos recorridos.                                                                            |
| S2-E03 | Crear y consultar finca.                                    | Creación 201 y recuperación de la finca en la lista.                                                           |
| S2-E04 | Registrar, consultar y editar animal.                       | Creación 201 y consultas y actualización 200; se recuperó el nombre editado.                                   |
| S2-E05 | Registrar y consultar observación.                          | Creación 201 y consulta 200.                                                                                   |
| S2-E06 | Dar de baja un segundo animal de prueba.                    | Respuesta 200 y consulta posterior con estado INACTIVO.                                                        |
| S2-E07 | Enviar, consultar y aceptar invitación.                     | Creación 201, consulta 200 y aceptación 200; vínculo activo.                                                   |
| S2-E08 | Consultar ganaderos y animales desde la cuenta veterinaria. | Respuestas 200 con el ganadero vinculado y su animal.                                                          |
| S2-E09 | Programar y consultar visita.                               | Creación 201; el mismo identificador apareció en la agenda veterinaria y en las próximas visitas del ganadero. |
| S2-E10 | Volver a iniciar sesión y consultar el animal.              | El nombre editado se conservó.                                                                                 |
| S2-E11 | Consultar sin clave staging o con una clave incorrecta.     | Rechazo 403.                                                                                                   |
| S2-E12 | Consultar recursos privados con clave staging y sin sesión. | Rechazo 401.                                                                                                   |

En el registro, `emailDelivery: UNCONFIRMED` indicó que el servidor no confirmaba la entrega en esa respuesta. Posteriormente se recibieron ambos correos y se completó la verificación. El reenvío solicitado antes del plazo permitido respondió 429 con `RESEND_COOLDOWN`.

Los casos S2-E01 a S2-E12 corresponden a solicitudes directas a la API. Las capturas siguientes documentan las pantallas observadas en Android.

###### Android Execution Evidence

Fuente GAN-01 a VET-06: capturas del AV2 incorporadas al informe en los commits 03f0094 y b6a83e1. El SHA de la APK, su variante y el destino del backend no quedaron registrados en cada figura. Se conservan las capturas originales y se cubre únicamente el correo personal visible en GAN-02. Los casos S2-E citados son correlaciones funcionales con la API registrada por separado.

###### Perfil Ganadero

![GAN-01 Registro de animal: Registro de un nuevo animal, con finca, código, especie, sexo, nombre, raza y fecha de nacimiento.](../../assets/images/capitulo-4/sprint-2/execution_evidence/Rancher/animalRegister.png)

**GAN-01.** Registro de animal (US01, S2-E04). La pantalla muestra los campos del formulario de alta.

![GAN-02 Invitación al veterinario: Formulario para enviar una invitación al veterinario.](../../assets/images/capitulo-4/sprint-2/execution_evidence/Rancher/invitation.png)

**GAN-02.** Envío de invitación (US14, S2-E07). El formulario muestra que la invitación se registró y que el vínculo queda por aceptar. S2-E07 acredita la creación por API.

![GAN-03 Veterinario vinculado: Veterinario vinculado a la cuenta del ganadero.](../../assets/images/capitulo-4/sprint-2/execution_evidence/Rancher/vinculation.png)

**GAN-03.** Consulta del vínculo (US17, S2-E07). La pantalla del ganadero muestra al veterinario vinculado.

![GAN-04 Consulta de próximas visitas: Pantalla principal del ganadero, mostrando un animal activo y una próxima visita programada.](../../assets/images/capitulo-4/sprint-2/execution_evidence/Rancher/scheduled_appointment.png)

**GAN-04.** Próximas visitas (US08, S2-E09). El inicio del ganadero muestra una visita programada.

###### Perfil Veterinario

![VET-01 Recepción de invitación: Recepción de la invitación enviada por el ganadero y opciones para aceptarla o rechazarla.](../../assets/images/capitulo-4/sprint-2/execution_evidence/Veterinarian/receiptOfInvitation.png)

**VET-01.** Consulta de invitación (US16 y US15, S2-E07). Se muestran la invitación recibida y las acciones de aceptar y rechazar.

![VET-02 Consulta de ganaderos vinculados: Consulta de ganaderos vinculados.](../../assets/images/capitulo-4/sprint-2/execution_evidence/Veterinarian/consultLinkeds.png)

**VET-02.** Consulta de ganaderos vinculados (US17, S2-E08). El listado muestra un ganadero vinculado.

![VET-03 Consulta de animales autorizados: Consulta de los animales autorizados del ganadero.](../../assets/images/capitulo-4/sprint-2/execution_evidence/Veterinarian/authorizedAnimals.png)

**VET-03.** Consulta de animales autorizados (US17, S2-E08). Se muestran los animales del ganadero vinculado.

![VET-04 Panel principal: Panel principal del veterinario con un ganadero vinculado y una visita programada.](../../assets/images/capitulo-4/sprint-2/execution_evidence/Veterinarian/principalPanel.png)

**VET-04.** Resumen veterinario (US08 y US17, S2-E08 y S2-E09). El panel muestra un ganadero vinculado y una visita programada.

![VET-05 Programación de visita: Formulario para programar una visita, seleccionando ganadero, animal, motivo, fecha y hora.](../../assets/images/capitulo-4/sprint-2/execution_evidence/Veterinarian/formularyToProgram.png)

**VET-05.** Programación de visita (US07, S2-E09). El formulario muestra ganadero, animal, motivo, fecha y hora.

![VET-06 Detalle de visita: Detalle de la visita programada, con información del animal, ganadero y veterinario.](../../assets/images/capitulo-4/sprint-2/execution_evidence/Veterinarian/detailsAndInfo.png)

**VET-06.** Detalle de visita (US07 y US08, S2-E09). La vista muestra los datos de la visita programada y los perfiles asociados.

##### 4.2.2.7. Services Documentation Evidence for Sprint Review

El contrato OpenAPI del backend documenta las operaciones y respuestas del incremento. La documentación técnica se encuentra en [openapi.yaml](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/develop/docs/api/openapi.yaml), acompañada por la [guía de integración móvil](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/develop/docs/api/mobile-integration.md).

Las rutas siguientes son relativas a `/api/v1`. Las operaciones requieren JWT y, en staging, la clave de acceso privada.

| Historia              | Acción                     | Solicitud y parámetros                                                             | Respuesta de éxito                            |
| --------------------- | -------------------------- | ---------------------------------------------------------------------------------- | --------------------------------------------- |
| US05                  | Dar de baja                | DELETE `/animals/{animalId}`; UUID del animal en la ruta.                          | 200; identificador y estado resultante.       |
| US06                  | Registrar observación      | POST `/animals/{animalId}/observations`; cuerpo con `text`.                        | 201; observación creada.                      |
| US06                  | Consultar observaciones    | GET `/animals/{animalId}/observations`.                                            | 200; lista de observaciones.                  |
| US14                  | Invitar al veterinario     | POST `/invitations`; cuerpo con `vetEmail` y cabecera `Accept-Language`.           | 201; identificador y estado de la invitación. |
| US15                  | Responder invitación       | PUT `/invitations/{invitationId}/respond`; cuerpo con `action: ACCEPT` o `REJECT`. | 200; resultado de la respuesta.               |
| US16                  | Consultar pendientes       | GET `/invitations/pending`.                                                        | 200; invitaciones del veterinario.            |
| US17                  | Consultar vínculos         | GET `/vet-links` y GET `/vet-links/my-farmers`.                                    | 200; vínculos o ganaderos autorizados.        |
| US18                  | Revocar vínculo            | DELETE `/vet-links/{linkId}`.                                                      | 200; vínculo en estado REVOCADA.              |
| US07                  | Programar visita           | POST `/visits/schedule`; cuerpo con `animalId`, `scheduledAt` y `reason`.          | 201; visita creada.                           |
| US08                  | Consultar agenda           | GET `/visits?from={inicio}&to={fin}`; instantes ISO-8601 UTC.                      | 200; visitas del intervalo.                   |
| Consulta del ganadero | Consultar próximas visitas | GET `/visits/upcoming`.                                                            | 200; próximas visitas programadas.            |

Ejemplo de programación con datos ficticios:

```json
{
  "animalId": "11111111-1111-4111-8111-111111111111",
  "scheduledAt": "2030-06-01T15:30:00Z",
  "reason": "Control del animal"
}
```

La respuesta 201 contiene un sobre con `success`, `message`, `timestamp` y `data`. En `data` se recuperan el identificador de la visita, el animal, el ganadero, el tipo, la fecha programada, el estado y el motivo. Las consultas de agenda utilizan fecha y hora UTC; enviar únicamente una fecha no satisface ese contrato.

El commit [3b41173](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/3b41173), del 06/11/2026, incorpora la documentación MVP y su referencia Swagger. El commit [1bb9787](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/1bb9787) incorpora las próximas visitas del ganadero al contrato. La referencia de servicios presenta los modelos, parámetros y ejemplos de las operaciones.

###### Ejemplos de solicitudes y respuestas

Las siguientes capturas presentan los parámetros, cuerpos de solicitud y ejemplos de respuesta documentados para las operaciones del sprint.

**DS01. Baja de un animal**

Parámetro animalId y ejemplo de respuesta 200 para la baja lógica del animal.

![DS01. Baja de un animal: solicitud y respuesta de ejemplo](../../assets/images/capitulo-4/sprint-2/services/01-baja-animal.jpg)

**DS02. Registro de observaciones**

Cuerpo de la solicitud y ejemplo de respuesta 201 de una observación.

![DS02. Registro de observaciones: solicitud y respuesta de ejemplo](../../assets/images/capitulo-4/sprint-2/services/02-registrar-observacion.jpg)

**DS03. Consulta de observaciones**

Identificador del animal y ejemplo de respuesta 200 con la lista de observaciones.

![DS03. Consulta de observaciones: solicitud y respuesta de ejemplo](../../assets/images/capitulo-4/sprint-2/services/03-consultar-observaciones.jpg)

**DS04. Envío de invitación**

Correo del veterinario en la solicitud y ejemplo de respuesta 201 de la invitación.

![DS04. Envío de invitación: solicitud y respuesta de ejemplo](../../assets/images/capitulo-4/sprint-2/services/04-enviar-invitacion.jpg)

**DS05. Respuesta a una invitación**

Identificador y acción de respuesta a la invitación, junto con el ejemplo de respuesta 200.

![DS05. Respuesta a una invitación: solicitud y respuesta de ejemplo](../../assets/images/capitulo-4/sprint-2/services/05-responder-invitacion.jpg)

**DS06. Consulta de invitaciones pendientes**

Ejemplo de respuesta 200 con las invitaciones del veterinario.

![DS06. Consulta de invitaciones pendientes: solicitud y respuesta de ejemplo](../../assets/images/capitulo-4/sprint-2/services/06-invitaciones-pendientes.jpg)

**DS07. Consulta de vinculaciones activas**

Ejemplo de respuesta 200 con el recuento y los datos de las vinculaciones.

![DS07. Consulta de vinculaciones activas: solicitud y respuesta de ejemplo](../../assets/images/capitulo-4/sprint-2/services/07-vinculaciones-activas.jpg)

**DS08. Consulta de ganaderos vinculados**

Ejemplo de respuesta 200 con los ganaderos vinculados y sus fincas.

![DS08. Consulta de ganaderos vinculados: solicitud y respuesta de ejemplo](../../assets/images/capitulo-4/sprint-2/services/08-ganaderos-vinculados.jpg)

**DS09. Revocación de una vinculación**

Identificador del vínculo y ejemplo de respuesta 200 de la revocación.

![DS09. Revocación de una vinculación: solicitud y respuesta de ejemplo](../../assets/images/capitulo-4/sprint-2/services/09-revocar-vinculacion.jpg)

**DS10. Programación de una visita**

Cuerpo de la solicitud y ejemplo de respuesta 201 con los datos de la visita.

![DS10. Programación de una visita: solicitud y respuesta de ejemplo](../../assets/images/capitulo-4/sprint-2/services/10-programar-visita.jpg)

**DS11. Consulta de la agenda veterinaria**

Parámetros del intervalo y ejemplo de respuesta 200 de la agenda.

![DS11. Consulta de la agenda veterinaria: solicitud y respuesta de ejemplo](../../assets/images/capitulo-4/sprint-2/services/11-agenda-visitas.jpg)

##### 4.2.2.8. Software Deployment Evidence for Sprint Review

La aplicación Android se evalúa desde `main` con la variante `alpha`, conectada al backend de staging. El README móvil describe la configuración y ejecución; la landing page conserva su publicación en GitHub Pages.

| Producto                           | Referencia                                                                                                           | Alcance de la evidencia                                                |
| ---------------------------------- | -------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------- |
| Landing page                       | [ANITEC](https://upc-pre-202620-1acc0238-13980-novatick.github.io/anitec-website/)                                   | Publicación documentada en el Sprint 1.                                |
| Backend de evaluación              | [Render staging](https://anitec-staging.onrender.com)                                                                | Respuestas HTTPS y operaciones del recorrido comprobadas mediante API. |
| Android                            | [main](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/tree/main)                 | Código integrado y guía de ejecución de la variante alpha.             |
| Contrato y referencia de servicios | [Documentación API](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/tree/develop/docs/api) | Contrato, modelos y ejemplos documentados.                             |

La URL raíz de staging devuelve un rechazo de acceso cuando se consulta sin la cabecera privada. Ese resultado no implica que el servicio esté apagado. En las operaciones protegidas, la clave staging y la sesión cumplen funciones distintas. La clave de acceso al entorno staging se adjunta en el entregable de evaluación.

###### Despliegue del backend ANITEC en Render

Durante el Sprint 2, se consolidó el despliegue del backend de ANITEC en la plataforma Render, utilizando Java 21, Spring Boot y Docker. El entorno de staging permite que la aplicación móvil Android consuma los servicios REST mediante conexiones HTTPS, sin requerir la ejecución local del servidor.

El servicio `anitec-staging` se encuentra vinculado al repositorio `anitec-platform`, específicamente a la rama `develop`. Se realizó un despliegue manual del commit `4eb5018c51b6cc7df903e84ae9168b9a25e59708`, correspondiente a la integración de las funcionalidades de consulta de próximas visitas para el ganadero. El resultado fue satisfactorio y el servicio alcanzó el estado `Live`.

**DR01. Servicio backend desplegado en Render**

La siguiente captura evidencia la publicación del servicio `anitec-staging`, su vinculación con GitHub, la rama `develop`, el commit desplegado y la URL HTTPS asignada. Asimismo, permite verificar el estado operativo del backend.

![DR01. Servicio backend ANITEC desplegado en Render, vinculado a GitHub y con estado Live.](../../assets/images/capitulo-4/sprint-2/deployment/01-render-service-live.png)

**DR02. Verificación del despliegue y ejecución del backend**

Para comprobar la ejecución del servicio, se revisó el historial del despliegue y los registros generados por Render. La plataforma confirmó que el despliegue manual finalizó correctamente el 12 de noviembre de 2026.

Los registros muestran el inicio de Spring Boot, la inicialización de los componentes de persistencia y la disponibilidad del servicio en su dirección pública. Esta evidencia confirma que el backend pudo iniciar satisfactoriamente en el entorno remoto.

![DR02. Despliegue manual exitoso y registros de inicialización del backend ANITEC en Render.](../../assets/images/capitulo-4/sprint-2/deployment/02-render-deploy-logs.png)

###### Persistencia de datos mediante PostgreSQL

El backend utiliza una instancia administrada de PostgreSQL denominada `anitec-staging-db`, alojada en Render. Esta base de datos permite almacenar la información generada durante las operaciones de autenticación, gestión ganadera, vinculaciones veterinarias y programación de visitas.

La instancia utiliza PostgreSQL 16 y se encuentra ubicada en la región Oregon (US West). Durante la revisión del entorno se verificó que su estado era `Available`, lo que evidencia la disponibilidad del servicio de base de datos para el entorno de staging.

**DR03. Disponibilidad de PostgreSQL en Render**

La siguiente captura presenta la configuración general y el estado de disponibilidad de la instancia PostgreSQL utilizada por el backend de ANITEC.

![DR03. Instancia PostgreSQL 16 de ANITEC en Render, identificada como anitec-staging-db y con estado Available.](../../assets/images/capitulo-4/sprint-2/deployment/03-render-postgresql.png)

###### Monitoreo de recursos del entorno de staging

Render proporciona herramientas de monitoreo que permiten observar el comportamiento de los recursos utilizados por la base de datos. Durante el Sprint 2, se revisaron las métricas de memoria y CPU de PostgreSQL, con el propósito de contar con información sobre su utilización durante las pruebas realizadas.

Estas métricas permiten identificar tendencias de consumo y sirven como referencia para evaluar futuras necesidades de capacidad y optimización del entorno.

**DR04. Monitoreo de recursos de PostgreSQL**

La siguiente captura muestra los gráficos de utilización de memoria y CPU correspondientes a la instancia `anitec-staging-db`.

![DR04. Métricas de utilización de memoria y CPU de PostgreSQL en el entorno de staging de ANITEC.](../../assets/images/capitulo-4/sprint-2/deployment/04-render-database-metrics.png)

###### Validación del despliegue con la aplicación móvil

Las solicitudes a la API en staging cubrieron el acceso de las dos cuentas, las operaciones sobre animales, la aceptación de una invitación y la consulta de una misma visita en ambos perfiles (S2-E01–S2-E10). Las figuras GAN-01–GAN-04 y VET-01–VET-06 muestran el alcance observado desde Android: formularios y pantallas de vinculación y visitas en ambos perfiles.

El frontend Android fue publicado en la rama `main` del repositorio `anitec-mobile-app-kotlin`, bajo la etiqueta `v0.2.0-tb2`. Su variante `alpha` utiliza el backend desplegado en Render, manteniendo los mecanismos de autenticación y protección del entorno de staging.

En conclusión, el despliegue realizado permitió disponer de un entorno remoto de evaluación para ANITEC, integrando la aplicación móvil, los servicios del backend y la persistencia de información mediante PostgreSQL. Las figuras DR01–DR03 respaldan el despliegue. Los casos S2-E01–S2-E12 y las capturas Android documentan los resultados por canal.

##### 4.2.2.9. Team Collaboration Insights during Sprint

El historial distingue cambios funcionales, pruebas, documentación y operaciones de integración. Los nombres de la tabla corresponden a la autoría registrada en GitHub.

| Integrante y cuenta verificada | Repositorio · aporte | Historia o alcance | Evidencia y resultado |
| --- | --- | --- | --- |
| Jorge Brayan Ayala Fernández · jorgeayaladev | Report · autoría documental. | Backlog, estimación e Impact Mapping. | [a0e1cf0](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/a0e1cf0), [890db99](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/890db99). Se registraron historias y estimaciones. |
| Johan Yonel León Morales · TheCap213 | Kotlin · desarrollo y pruebas. | US05, US06, US07, US08 y US14–US18. | [a4a74cf](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/a4a74cf), [53777cb](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/53777cb), [9c92f5f](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/commit/9c92f5f). Vinculación, navegación, programación y cobertura automatizada. |
| Johan Yonel León Morales · TheCap213 | Platform · pruebas. | US07 y US08; aceptación integrada del MVP. | [bcc31f9](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/bcc31f9), [1bb9787](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/commit/1bb9787). Pruebas y consulta de próximas visitas. |
| Johan Yonel León Morales · TheCap213 | Report · consolidación documental. | Despliegue y resultados del Sprint 2. | [4ab3556](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/4ab3556), [dc37aeb](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/dc37aeb). Evidencias de Render y ajustes al Student Outcome. |
| Richard Enrique Lozano León · Richard Lozano | Report · documentación y recopilación. | US05–US08, US14–US18 y colaboración. | [c7cb511](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/c7cb511), [4473d98](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/4473d98), [ac0262c](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/ac0262c). Casos y capturas de servicios, registro del video de equipo. |
| Ghiou Justinn Mauricio Silva · Justinn2006 | Report · implementación del flujo documental. | Portada y generación de PDF. | [ff9b6dc](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/ff9b6dc), [77b790d](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/77b790d). Ajustes al generador y presentación. |
| Edgar Alexander Mauricio Montes Zamora · Zenkit0 | Report · aporte de capturas e integración. | US07, US08, US14–US17. | [03f0094](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/03f0094), [b6a83e1](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/b6a83e1), [PR 37](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/pull/37). Se incorporaron capturas de ambos roles. La integración se registra por separado de la autoría. |

Las responsabilidades de 4.2.2.2 documentan la coordinación prevista. Para acreditar actividades adicionales, Jorge aportará evidencia de revisiones de servicios; Johan, registros de ejecución o coordinación que falten; Richard, fuentes de las capturas y de su revisión; Justinn, pruebas de agenda o contraste con Figma; Edgar, constancias de revisión de Render y PostgreSQL. Los registros deben identificar actividad, fecha, versión y resultado.

###### Video About-the-Team

**Duración:** 00:03:44.

El video reúne cinco intervenciones ante cámara de los integrantes del Equipo NOVATICK. La secuencia presenta los testimonios individuales del equipo sobre su participación en el proyecto ANITEC.

| Inicio (hh:mm:ss) | Sección |
| --- | --- |
| 00:00:00 | Primera intervención del equipo. |
| 00:00:37 | Segunda intervención del equipo. |
| 00:01:47 | Tercera intervención del equipo. |
| 00:02:33 | Cuarta intervención del equipo. |
| 00:03:08 | Quinta intervención del equipo. |

**Cuadro representativo del video**

![Intervención ante cámara en el video About-the-Team](../../assets/images/capitulo-4/sprint-2/about-the-team.jpg)

**Microsoft Stream**

**Video About-the-Team**

</div>
