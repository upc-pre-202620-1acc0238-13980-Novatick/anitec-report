<div align="justify">

# 2.5. Strategic-Level Domain-Driven Design

## 2.5.1. EventStorming

El modelado de ANITEC se presenta desde la exploración inicial de eventos hasta la identificación de bounded contexts candidatos. Se retoman las etapas del Big Picture EventStorming para mostrar cómo los acontecimientos del negocio dieron lugar a comandos, actores, políticas, modelos de lectura, sistemas externos y agregados.

### 2.5.1.1. Candidate Context Discovery

| Etapa | Cómo leer el tablero | Salida del análisis |
| --- | --- | --- |
| 1–2. Exploración y secuencia | Notas de eventos y alternativas temporales. | Recorridos identificados para los dos roles. |
| 3–4. Riesgos y eventos decisivos | Preguntas de modelado y cambios de estado relevantes. | Identidad, autorización, atención y vigencia del plan. |
| 5–7. Acciones, reglas y consultas | Actor, comando, evento, reacción y lectura. | Reglas y datos necesarios antes de cada operación. |
| 8–10. Integraciones, agregados y límites | Sistemas externos, invariantes y agrupación de capacidades. | Cinco contextos candidatos; Notificaciones se identifica aparte en el release. |

La identificación de contextos candidatos se desarrolló progresivamente. Primero se reconocieron los eventos y sus relaciones. Luego se incorporaron las acciones, los participantes y las reglas necesarias para delimitar responsabilidades dentro del dominio.

#### Exploración sin estructura

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/big-picture/01-unstructured-exploration.jpg" alt="Exploración sin estructura">
<figcaption>ES-01. EventStorming. Exploración sin estructura.</figcaption>
</figure>

Se identificaron acontecimientos relevantes para ANITEC mediante notas naranjas redactadas en pasado, como Animal registrado, Invitación de vinculación aceptada y Atención veterinaria registrada. Esta exploración permitió reconocer el alcance inicial del negocio sin establecer todavía un orden temporal ni límites entre contextos.

#### Líneas de tiempo

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/big-picture/02-timelines.jpg" alt="Líneas de tiempo">
<figcaption>ES-02. EventStorming. Líneas de tiempo.</figcaption>
</figure>

Los eventos se organizaron en secuencias para representar los procesos de cuentas, gestión del ganado, vinculación veterinaria, atenciones y suscripciones. Se consideraron alternativas como la aceptación o el rechazo de una invitación y la confirmación o el rechazo de un pago.

Las secuencias representan recorridos posibles. Por ejemplo, una observación del ganadero puede motivar una visita, pero su programación requiere coordinación. Asimismo, los tratamientos y las vacunaciones son registros opcionales de una atención.

#### Pain Points

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/big-picture/03-pain-points.jpg" alt="Pain Points">
<figcaption>ES-03. EventStorming. Pain Points.</figcaption>
</figure>

Se incorporaron notas rojas para registrar dudas y riesgos detectados durante el modelado. Entre ellos se encuentran la duplicidad de animales, la conservación del historial al dar de baja un registro, la revocación del acceso veterinario y el vencimiento de una suscripción.

Estos puntos orientaron la revisión de las reglas de negocio. Representan preguntas del modelado y no necesariamente problemas comprobados mediante entrevistas.

#### Pivotal Events

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/big-picture/04-pivotal-events.jpg" alt="Pivotal Events">
<figcaption>ES-04. EventStorming. Pivotal Events.</figcaption>
</figure>

Se destacaron cuatro eventos por los cambios significativos que producen en el negocio:

- Animal registrado: incorpora al animal al inventario y permite asociar información posterior.
- Invitación de vinculación aceptada: establece una relación autorizada entre ganadero y veterinario.
- Atención veterinaria registrada: conserva la información de una atención realizada y sirve de referencia para sus indicaciones.
- Suscripción premium activada: habilita los beneficios correspondientes al plan contratado.

A partir de estos eventos se identificaron las acciones que los originan y los actores responsables. Con ello se continuó el modelado mediante la incorporación de comandos y actores.

#### Comandos y actores

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/strategic/05-commands-and-actors.jpg" alt="Comandos y actores">
<figcaption>ES-05. EventStorming. Comandos y actores.</figcaption>
</figure>

Se incorporaron comandos, representados mediante notas azules, para identificar las acciones que pueden producir los eventos del dominio. Las notas de actores permiten distinguir quién inicia cada operación.

El ganadero administra sus animales, registra observaciones, gestiona las vinculaciones y solicita cambios en su suscripción. El veterinario acepta o rechaza invitaciones, programa visitas y controles, y registra las atenciones realizadas, sus tratamientos, vacunaciones e indicaciones. Esta distribución diferencia las responsabilidades de ambos segmentos objetivo.

Los tratamientos y las vacunaciones se presentan como registros opcionales asociados a una atención. La programación de controles posteriores depende de la evaluación del veterinario y no implica que estos ya se hayan realizado.

#### Políticas

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/strategic/06-policies.jpg" alt="Políticas">
<figcaption>ES-06. EventStorming. Políticas.</figcaption>
</figure>

Se añadieron políticas mediante notas lilas para expresar las reacciones automáticas que corresponden ante determinados acontecimientos. Entre ellas se encuentran el envío de un código de verificación después del registro de una cuenta, el envío del correo de invitación y la notificación de nuevas indicaciones o sus modificaciones.

En las suscripciones, la confirmación de un pago inicial válido permite activar los beneficios premium. La cancelación de la renovación conserva dichos beneficios hasta finalizar el período pagado; el vencimiento se aplica cuando termina esa vigencia y no existe una nueva que la sustituya.

Estas políticas permiten diferenciar las acciones automáticas de las decisiones que requieren la intervención del ganadero o del veterinario.

#### Modelos de lectura

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/strategic/07-read-models.jpg" alt="Modelos de lectura">
<figcaption>ES-07. EventStorming. Modelos de lectura.</figcaption>
</figure>

Se incorporaron modelos de lectura, representados mediante notas verdes, para identificar la información que los usuarios necesitan consultar antes de realizar una operación.

Para la gestión del ganado se consideraron el inventario y la ficha del animal. En la vinculación veterinaria se incluyeron las invitaciones pendientes y las vinculaciones activas. Para las atenciones se definieron la agenda de visitas y controles, el historial veterinario del animal y las indicaciones de la atención. Finalmente, los planes disponibles y el estado de suscripción apoyan las decisiones relacionadas con el servicio premium.

Estas vistas presentan información para la consulta y la toma de decisiones. Su aparición en distintos puntos del tablero no implica que sean modelos independientes en cada ubicación.

#### Sistemas externos

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/strategic/08-external-systems.jpg" alt="Sistemas externos">
<figcaption>ES-08. EventStorming. Sistemas externos.</figcaption>
</figure>

Se identificaron tres servicios externos previstos para apoyar las funcionalidades de ANITEC. Resend participa en el envío de códigos de verificación e invitaciones por correo electrónico. Stripe se consideró para pagos y Firebase Cloud Messaging para avisos push. En el release se acreditan pagos simulados y avisos internos, según 2.5.2.

Su representación distingue los servicios externos de las responsabilidades propias del dominio. ANITEC mantiene las reglas de autorización, registro y vigencia de beneficios, mientras utiliza estas integraciones para ejecutar operaciones específicas. Un envío aceptado por un proveedor no garantiza que el usuario haya recibido o leído el mensaje.

#### Agregados

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/strategic/09-aggregates.jpg" alt="Agregados">
<figcaption>ES-09. EventStorming. Agregados.</figcaption>
</figure>

Se propusieron agregados para agrupar información y reglas que deben mantenerse consistentes al procesar los comandos. En esta etapa se identificaron Cuenta, Animal, Vinculación veterinaria, Cita veterinaria, Atención veterinaria y Suscripción.

Cuenta concentra el registro y la verificación del usuario. Animal reúne sus datos y observaciones. Vinculación veterinaria representa el estado de la relación autorizada entre ganadero y veterinario. Cita veterinaria organiza la programación de visitas y controles, mientras que Atención veterinaria agrupa los registros de la atención realizada y sus indicaciones. Suscripción administra el estado y la vigencia del plan contratado.

Las apariciones repetidas de un agregado muestran su participación en distintas operaciones. Estos agregados constituyen una propuesta inicial que se refina al definir las reglas y los límites del modelo.

#### Bounded contexts candidatos

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/strategic/10-candidate-bounded-contexts.jpg" alt="Bounded contexts candidatos">
<figcaption>ES-10. EventStorming. Bounded contexts candidatos.</figcaption>
</figure>

Los elementos del tablero se organizaron en cinco contextos candidatos según sus responsabilidades y conceptos del dominio:

| Bounded context         | Responsabilidad                                                                                       | Agregados candidatos                    |
| ----------------------- | ----------------------------------------------------------------------------------------------------- | --------------------------------------- |
| Identidad y acceso      | Gestionar las cuentas y la verificación del correo electrónico.                                       | Cuenta                                  |
| Gestión del ganado      | Administrar los animales, sus observaciones y el límite de animales activos permitido al ganadero.    | Animal y Capacidad del inventario       |
| Vinculación veterinaria | Gestionar las invitaciones y el estado de la autorización entre ganaderos y veterinarios.             | Vinculación veterinaria                 |
| Atención veterinaria    | Organizar visitas y controles, y registrar las atenciones, tratamientos, vacunaciones e indicaciones. | Cita veterinaria y Atención veterinaria |
| Suscripciones           | Administrar los planes, los resultados de pago y la vigencia de los beneficios premium.               | Suscripción                             |

Durante esta delimitación se incorporó el agregado candidato Capacidad del inventario. Su responsabilidad es representar el límite permitido para el inventario de un ganadero, diferenciándolo de los datos de un animal individual.

Los límites propuestos permiten separar responsabilidades sin perder las relaciones entre los procesos. Representan límites de modelos del dominio y no implican, por sí mismos, un despliegue en servicios independientes.

### 2.5.1.2. Domain Message Flows Modeling

Los siguientes diagramas muestran cómo se comunican los usuarios, la aplicación móvil, los contextos del negocio y los servicios externos de ANITEC. Se representan cinco escenarios; el tercero se divide en el envío y la aceptación de una invitación.

Las notas azules representan comandos o solicitudes de acción; las naranjas, eventos que ya ocurrieron; las verdes, consultas; las moradas, reglas del negocio; y las grises, respuestas o información de apoyo. Los números permiten seguir cada flujo.

#### Escenario 01: Activar suscripción premium

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/domain-message-flows/01-activate-premium-subscription.jpg" alt="Activación de suscripción premium">
<figcaption>DM-01. Flujo de mensajes. Activación de suscripción premium.</figcaption>
</figure>

El ganadero o veterinario solicita una suscripción premium desde la aplicación. Suscripciones solicita el procesamiento del pago a Stripe y activa el plan después de recibir una confirmación válida. A continuación, comunica el evento «Suscripción premium activada» al contexto correspondiente al perfil del usuario.

Para el ganadero, Gestión del ganado actualiza el límite de animales activos. Para el veterinario, Vinculación veterinaria actualiza el límite de ganaderos vinculados. Cada contexto aplica el límite del plan contratado y registra el cambio.

#### Escenario 02: Vencimiento de suscripción premium

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/domain-message-flows/02-premium-subscription-expiration.jpg" alt="Vencimiento de suscripción premium">
<figcaption>DM-02. Flujo de mensajes. Vencimiento de suscripción premium.</figcaption>
</figure>

Cuando termina el período pagado y se comprueba que no existe una nueva vigencia, Suscripciones finaliza premium y comunica el evento «Suscripción premium vencida». Gestión del ganado o Vinculación veterinaria recibe el mensaje y actualiza el límite según el plan gratuito del usuario.

En Gestión del ganado se conservan los animales existentes y su historial; se impiden nuevos registros mientras la cantidad de animales activos alcance o supere el límite. Para Vinculación veterinaria se propone conservar las vinculaciones existentes y restringir nuevas aceptaciones bajo la misma condición. Esta última regla queda pendiente de validación con el equipo.

#### Escenario 03A: Enviar invitación de vinculación

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/domain-message-flows/03a-send-veterinary-linking-invitation.jpg" alt="Envío de invitación de vinculación veterinaria">
<figcaption>DM-03A. Flujo de mensajes. Envío de invitación de vinculación veterinaria.</figcaption>
</figure>

El ganadero solicita invitar a un veterinario desde la aplicación. Vinculación veterinaria registra la invitación pendiente y genera el evento «Invitación de vinculación enviada». Como respuesta a este evento, solicita a Resend el envío del correo al destinatario.

Resend devuelve el resultado de la solicitud de envío. Esta respuesta no confirma que el veterinario haya leído el correo ni activa la vinculación: la autorización requiere que el destinatario acepte la invitación.

#### Escenario 03B: Aceptar invitación de vinculación

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/domain-message-flows/03b-accept-veterinary-linking-invitation.jpg" alt="Aceptación de invitación de vinculación veterinaria">
<figcaption>DM-03B. Flujo de mensajes. Aceptación de invitación de vinculación veterinaria.</figcaption>
</figure>

El veterinario acepta una invitación pendiente desde la aplicación. Vinculación veterinaria comprueba que sea el destinatario, que no exista una vinculación activa con el mismo ganadero y que tenga capacidad disponible según su plan.

Si las condiciones se cumplen, registra el evento «Invitación de vinculación aceptada», deja activa la vinculación y devuelve el resultado a la aplicación. Si alguna validación falla, la operación se rechaza y no se concede el acceso.

#### Escenario 04: Programar visita veterinaria

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/domain-message-flows/04-schedule-veterinary-visit.jpg" alt="Programación de una visita veterinaria">
<figcaption>DM-04. Flujo de mensajes. Programación de una visita veterinaria.</figcaption>
</figure>

El veterinario solicita programar una visita indicando el animal, el ganadero y la fecha y hora. Atención veterinaria consulta a Vinculación veterinaria para comprobar la autorización y, si está activa, solicita a Gestión del ganado los datos del animal y su propietario.

Tras validar la información, registra el evento «Visita veterinaria programada» y devuelve la confirmación a la aplicación. Una observación del ganadero puede motivar la visita, pero no la programa automáticamente. La programación tampoco equivale al registro de una atención realizada.

#### Escenario 05: Registrar indicaciones de cuidado y notificar al ganadero

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/domain-message-flows/05-register-care-instructions-and-notify.jpg" alt="Registro de indicaciones de cuidado y notificación al ganadero">
<figcaption>DM-05. Flujo de mensajes. Registro de indicaciones de cuidado y notificación al ganadero.</figcaption>
</figure>

A partir de una atención registrada, el veterinario ingresa las indicaciones de cuidado. Atención veterinaria comprueba que exista una vinculación activa y que la atención sea válida. Luego guarda las indicaciones y genera el evento «Indicaciones de cuidado registradas».

Este evento origina la solicitud de notificación al ganadero mediante Firebase Cloud Messaging (FCM). El servicio devuelve el resultado de la solicitud y gestiona la entrega del aviso al dispositivo. Las indicaciones permanecen disponibles en la aplicación aunque la notificación no llegue; la confirmación del registro al veterinario no depende de esa entrega.

### 2.5.1.3. Bounded Context Canvases

Los siguientes canvases describen las responsabilidades, comunicaciones y reglas de los cinco contextos candidatos de ANITEC. Las métricas representan objetivos para pruebas con datos simulados, mientras que las preguntas abiertas señalan decisiones pendientes.

#### Gestión del ganado

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/bounded-context-canvases/01-livestock-management-canvas.jpg" alt="Canvas de Gestión del ganado">
<figcaption>BC-01. Canvas histórico. Canvas de Gestión del ganado.</figcaption>
</figure>

Administra el inventario del ganadero mediante el registro, actualización y baja de animales, además de sus observaciones. Recibe cambios de Suscripciones para actualizar el límite de animales activos y proporciona datos a Atención veterinaria mediante consultas autorizadas.

Sus reglas conservan los registros y el historial al dar de baja animales o vencer premium. Las nuevas altas requieren capacidad disponible y cada ganadero solo puede modificar su inventario. Las pruebas verificarán estas condiciones; quedan pendientes los límites por plan, los datos obligatorios y la identificación de los animales.

#### Atención veterinaria

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/bounded-context-canvases/02-veterinary-care-canvas.jpg" alt="Canvas de Atención veterinaria">
<figcaption>BC-02. Canvas histórico. Canvas de Atención veterinaria.</figcaption>
</figure>

Organiza visitas y controles, y registra las atenciones presenciales con sus tratamientos, vacunaciones e indicaciones. Consulta los datos del animal en Gestión del ganado y la autorización en Vinculación veterinaria. Se propone como contexto central por su aporte a la continuidad de la atención.

Programar una cita no significa haberla realizado: cada control efectuado se registra como una nueva atención. Las indicaciones generan avisos mediante Firebase Cloud Messaging. Se verificarán la autorización y la asociación correcta de registros; quedan pendientes las cancelaciones, las correcciones del historial y el tratamiento de citas tras revocar el acceso.

#### Vinculación veterinaria

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/bounded-context-canvases/03-veterinary-linking-canvas.jpg" alt="Canvas de Vinculación veterinaria">
<figcaption>BC-03. Canvas histórico. Canvas de Vinculación veterinaria.</figcaption>
</figure>

Gestiona las invitaciones y la autorización entre ganaderos y veterinarios. El ganadero invita y puede revocar el acceso; el veterinario destinatario acepta o rechaza. Utiliza Resend para enviar invitaciones y responde a Atención veterinaria sobre el estado de la vinculación.

Las pruebas comprobarán que solo el destinatario responda y que la aceptación o revocación actualice la autorización. Quedan pendientes la vigencia y duplicidad de invitaciones. Además, este canvas requiere incorporar los cambios de Suscripciones y el control del límite de ganaderos vinculados al veterinario.

#### Suscripciones

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/bounded-context-canvases/04-subscriptions-canvas.jpg" alt="Canvas de Suscripciones">
<figcaption>BC-04. Canvas histórico. Canvas de Suscripciones.</figcaption>
</figure>

Administra los planes de ambos perfiles: el ganadero amplía su límite de animales y el veterinario su límite de vinculaciones activas. Integra Stripe para gestionar pagos y vigencias, y comunica la activación o el vencimiento al contexto responsable de aplicar cada límite.

Un pago inicial válido activa premium. Cancelar la renovación conserva los beneficios hasta finalizar el período pagado. Las pruebas verificarán estos comportamientos y sus comunicaciones; quedan por definir precios, límites, periodicidad y manejo de renovaciones fallidas. La integración del límite veterinario debe completarse en Vinculación veterinaria.

#### Identidad y acceso

<figure class="event-storming-figure">
<img src="../../assets/images/event-storming/bounded-context-canvases/05-identity-and-access-canvas.jpg" alt="Canvas de Identidad y acceso">
<figcaption>BC-05. Canvas histórico. Canvas de Identidad y acceso.</figcaption>
</figure>

Gestiona las cuentas, sus perfiles y la verificación del correo mediante códigos enviados con Resend. También proporciona información para validar la identidad del usuario. Cada contexto mantiene sus propias comprobaciones de permisos, como la propiedad del inventario o la vinculación activa.

Enviar un código no equivale a verificar el correo: debe comprobarse su validez y asociación con la cuenta. Las pruebas evaluarán el registro y la verificación. Permanecen pendientes la duración y los intentos del código, el inicio de sesión, la recuperación de acceso y la posibilidad de utilizar ambos perfiles.

**Correspondencia con el release.** Los Bounded Context Canvases anteriores son artefactos de descubrimiento. El módulo Notification se añadió a la lectura del release a partir de su persistencia y de sus suscripciones a eventos. La comparación por responsabilidades se presenta en el diseño táctico, con los nombres comprobados en Backend v1.0.1.

## 2.5.2. Context Mapping

El mapa identifica seis contextos en Backend v1.0.1. **U** (upstream) designa al proveedor de una capacidad o contrato y **D** (downstream), a su consumidor. En las figuras la flecha apunta del proveedor al consumidor; el texto del enlace indica qué se proporciona. Las dependencias invocadas en sentido contrario se registran por separado. Los contextos forman parte del mismo backend desplegado.

### Consultas y autorización

![Context Mapping del release: consultas y autorización](../../assets/images/context-mapping/release-queries.svg)

| U · Proveedor | D · Consumidor | Contrato de integración y evidencia |
| --- | --- | --- |
| Identidad y acceso | Ganado, Vinculación, Atención y Notificaciones | Consultas de cuenta o identidad. [IdentityQueries](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/application/IdentityQueries.java). |
| Ganado | Atención | Datos y propiedad del animal. [CareService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/care/application/CareService.java) y [CareQueries](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/care/application/CareQueries.java). |
| Atención | Ganado | El controlador de animales compone el acceso al historial clínico mediante `CareQueries`. [AnimalController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/interfaceapi/AnimalController.java). |
| Vinculación | Ganado y Atención | La consulta del vínculo vigente delimita las lecturas ganaderas y el acceso clínico. [LinkingQueryService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/application/LinkingQueryService.java). |
| Ganado | Vinculación | La vista de ganaderos vinculados incorpora fincas y conteos. [VetLinkController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/interfaceapi/VetLinkController.java). |
| Ganado | Notificaciones | Los datos del animal ayudan a construir mensajes desde eventos clínicos. [NotificationService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/notification/application/NotificationService.java). |

### Eventos y correo transaccional

![Context Mapping del release: eventos y correo](../../assets/images/context-mapping/release-events.svg)

| U · Proveedor | D · Consumidor | Contrato de integración y evidencia |
| --- | --- | --- |
| Identidad y acceso | Suscripciones | `AccountRegistered` activa el plan base. [SubscriptionService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/subscriptions/application/SubscriptionService.java). |
| Suscripciones | Ganado y Vinculación | `PremiumActivated`, `SubscriptionLimitChanged` y `PremiumExpired` actualizan capacidad. [LivestockService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/application/LivestockService.java) y [LinkingService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/application/LinkingService.java). |
| Atención | Notificaciones | Eventos de visitas e indicaciones se transforman en avisos internos persistidos. [NotificationService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/notification/application/NotificationService.java). |
| Vinculación | Notificaciones | Eventos de invitación y respuesta generan avisos. [NotificationService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/notification/application/NotificationService.java). |
| Suscripciones | Notificaciones | Eventos premium de activación y vencimiento generan avisos. [NotificationService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/notification/application/NotificationService.java). |
| Identidad y acceso | Vinculación | Vinculación invoca el puerto `EmailSender` para enviar invitaciones. [LinkingService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/application/LinkingService.java). |
| Resend (externo) | Identidad y acceso | Interfaz REST pública de correo (OHS) y contrato documentado de mensajes JSON (Published Language). El adaptador `ResendEmailSender` transforma la petición y la respuesta del proveedor para el puerto interno. [ResendEmailSender](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/infrastructure/ResendEmailSender.java) y [contrato de Resend](https://resend.com/docs/api-reference/emails/send-email). |

Las consultas Java y los eventos tipados son contratos internos U/D. El código no acredita acuerdos Customer/Supplier, un Shared Kernel gobernado en conjunto ni una ACL independiente dentro del backend. Se identifica el adaptador de correo por su función efectiva. Stripe y Firebase Cloud Messaging aparecen como alternativas del diseño histórico.

**Fuentes editables.** Se conservan `docs/architecture/context-mapping-queries.puml` y `context-mapping-events.puml`. Los [mapas internos de diseño](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/blob/c0957f17217bc853a62d4825a3aeecf134dc4546/assets/images/context-mapping/01-anitec-internal-context-map.png) y de [integraciones externas](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/blob/c0957f17217bc853a62d4825a3aeecf134dc4546/assets/images/context-mapping/02-anitec-external-context-map.png) preservan las decisiones originales. [Convenciones de DDD Crew](https://github.com/ddd-crew/context-mapping).

## 2.5.3. Software Architecture

#### Arquitectura implementada para el TF

El incremento publicado utiliza Android nativo con Kotlin y Jetpack Compose, API REST en Java 21 y Spring Boot, y PostgreSQL 18.7 en Neon. Render aloja la API académica. Flyway conserva veinte migraciones aplicadas (V1–V20). Resend entrega correos de verificación e invitación. La aplicación consume JSON por HTTPS y el servidor verifica JWT, sesión, rol, propiedad y vinculación vigente. GitHub Actions ejecuta los flujos de compilación y pruebas.

Las figuras de EventStorming conservan el diseño histórico. El Context Mapping de 2.5.2 identifica dependencias verificadas en el release. En el incremento publicado, los pagos son simulados y las indicaciones se consultan en la aplicación. Stripe, Firebase Cloud Messaging, la consulta offline y un cliente iOS permanecen como propuestas históricas. El módulo Notification del backend recibe eventos y persiste avisos internos. Su puerto de notificaciones no acredita entrega mediante FCM. Los contextos de identidad, ganado, vinculación, atención y suscripciones se mantienen como módulos con límites y dependencias explícitos.

### 2.5.3.1. Software Architecture Context Level Diagram

![C4. Contexto implementado de ANITEC](../../assets/images/software-architecture/AnitecSystemContext.png)

El ganadero gestiona su inventario y sus vínculos. El veterinario consulta animales autorizados, organiza visitas y registra atención. Resend opera como proveedor externo de correo transaccional. La landing presenta el producto y conserva su canal web en GitHub Pages.

### 2.5.3.2. Software Architecture Container Level Diagrams

![C4. Contenedores implementados de ANITEC](../../assets/images/software-architecture/AnitecContainers.png)

Android conserva los datos de sesión por separado y usa Retrofit y OkHttp para solicitudes HTTPS. La API aplica las reglas de negocio y persiste el estado mediante Spring Data JPA y PostgreSQL. La consulta sin conexión de fichas no tiene almacenamiento local implementado. Swagger UI y OpenAPI describen la API desplegada.

### 2.5.3.3. Software Architecture Deployment Diagrams

![C4. Despliegue académico implementado de ANITEC](../../assets/images/software-architecture/AnitecDeployment.png)

La APK firmada se ejecuta en un dispositivo Android. El identificador histórico `anitec-staging` corresponde al backend académico actualmente desplegado en Render. La base de este incremento está en Neon. Las capturas de PostgreSQL en Render del Sprint 2 corresponden al avance histórico. [API v1](https://anitec-staging.onrender.com/api/v1/) · [Swagger](https://anitec-staging.onrender.com/api-docs/) · [OpenAPI publicado](https://anitec-staging.onrender.com/v3/api-docs).

### 2.5.3.4. Software Architecture Component Diagrams

![C4. Componentes implementados de Android y API](../../assets/images/software-architecture/AnitecAndroidComponents.png)

![C4. Componentes de la API](../../assets/images/software-architecture/AnitecApiComponents.png)

Las pantallas Compose llaman a ViewModels y repositorios. El servidor organiza responsabilidad funcional por contexto y separa interfaces, aplicación, dominio e infraestructura. En operaciones veterinarias, el permiso se comprueba en el backend. Las referencias del diseño táctico amplían el modelo y pueden incluir componentes propuestos.

Las vistas y sus leyendas se exportaron con Structurizr desde `docs/architecture/tb2-workspace.dsl`, con la paleta original del proyecto. Los modelos Structurizr de AV2 documentan el diseño histórico.

</div>
