# Evidencias de pruebas del Release Review

<div id="tb2-ld"></div>

## Anexo 6. Casos LD de landing y distribución Kotlin

Richard Enrique Lozano León probó la landing pública de ANITEC desde una pestaña nueva de Chrome, el 2 de diciembre de 2026 de 10:47 a 10:48 (Lima). La ventana de escritorio midió 1348 × 936 px CSS. La meta para móvil simulado fue 390 × 844 px CSS. Las capturas de móvil carecen de una medición registrada. El modo incógnito, el idioma de Chrome y el identificador de compilación de la página quedaron sin verificar. [Landing pública](https://upc-pre-202620-1acc0238-13980-novatick.github.io/anitec-website/).

La comprobación del archivo oficial de Android ocurrió a las 10:52 (Lima), en Linux. Para los casos de distribución, se utilizó como referencia Kotlin v1.0.3, commit `d8eea35192cea4290b191511425c2b34ae254ee8`.

| ID | Procedimiento | Resultado esperado | Resultado obtenido | Estado |
| --- | --- | --- | --- | --- |
| LD-01 | Abrir la URL en Chrome e inspeccionar el título, contenido y recursos visibles. Consultar HTTP por separado. | Página accesible y recursos principales visibles. | HTTP 200 en la consulta directa. Chrome mostró el título, el contenido y la imagen principal. | Aprobado |
| LD-02 | Abrir la vista de móvil y revisar menú, textos, botones y desplazamiento. | Controles visibles, contenido completo y sin desplazamiento horizontal involuntario. | Las capturas muestran Inicio, el menú compacto, el CTA y Sobre ANITEC. La medida efectiva, el desplazamiento y la apertura del menú quedaron sin verificar. | Parcial |
| LD-03 | Abrir la vista de tablet y comprobar la adaptación del contenido. | Texto y controles legibles en tablet. | La entrega carece de registro de ejecución en tablet. | Pendiente |
| LD-04 | Activar las anclas de cabecera y los CTA. Activar el botón de contacto e inspeccionar los controles visibles. | Enlaces internos operativos y acceso a las acciones ofrecidas. | Seis controles navegaron a las anclas esperadas. El contacto mostró un aviso de indisponibilidad. No se observó un control de descarga. | Fallido |
| LD-05 | Abrir una pestaña nueva, inspeccionar el idioma declarado y buscar selector. | Inglés predeterminado y cambio a español si se ofrece. | Documento `lang="es"`, contenido en español y sin selector visible. El idioma del navegador no se pudo confirmar. | Fallido |
| LD-06 | Recorrer el enlace de salto y el logotipo con Tab y Shift+Tab. Activar el salto con Enter. | Foco visible y activación con teclado. | El foco llegó al logotipo y volvió al enlace de salto. Ambos coincidieron con `:focus-visible`. Enter activó `#inicio`. Alcance limitado a esos dos controles. | Aprobado |
| LD-07 | Calcular SHA-256 y leer el manifiesto del APK adjunto. | Coincidencia del APK firmado con la huella y la versión registradas. | Huella idéntica a la oficial: `2dcb0d14973ca5e0b9eaf347f84d02e065c4c6bbe5b7c85051fd1d6617cb1690`. Manifiesto: `pe.novatick.anitec.tf`, versión `1.0.3`, código 5, minSdk 24. | Aprobado |
| LD-08 | Verificar la publicación y distribución del APK en el proyecto autorizado. | Identificar el release y su disponibilidad para los probadores. | Richard registró el release 1.0.3 (5). Johan Yonel León Morales confirmó su publicación en Firebase. | Acreditado por confirmación |
| LD-09 | Aceptar la invitación, descargar el release e instalarlo como probador autorizado. | Acreditar una instalación desde el canal utilizado. | Richard registró una aceptación y descarga y adjuntó el arranque en su POCO F5. Johan Yonel León Morales confirmó su instalación desde Firebase. | Acreditado por confirmación |
| LD-10 | Abrir la aplicación instalada y registrar dispositivo y sistema. | La aplicación inicia y presenta la pantalla inicial. | En un POCO F5 con Android 15 se observaron bienvenida, registro e inicio de sesión. | Aprobado para apertura |

### Navegación, idioma y teclado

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

Las figuras LD-01, LD-04, LD-05 y LD-06 muestran la vista de escritorio. LD-02 documenta dos estados de la vista móvil. La navegación con teclado se probó en el enlace de salto y el logotipo.

<div class="tb2-evidence-row">
<figure class="tb2-desktop"><img src="assets/images/capitulo-4/tb2/landing-distribution/LD-01-desktop.png" alt="LD-01. Carga inicial en la vista de escritorio."><figcaption>LD-01. Carga inicial en la vista de escritorio.</figcaption></figure>
</div>

<div class="tb2-evidence-row">
<figure class="tb2-desktop"><img src="assets/images/capitulo-4/tb2/landing-distribution/LD-04-navigation.png" alt="LD-04. Resultado de la acción de contacto."><figcaption>LD-04. Resultado de la acción de contacto.</figcaption></figure>
</div>

<div class="tb2-evidence-row">
<figure class="tb2-desktop"><img src="assets/images/capitulo-4/tb2/landing-distribution/LD-05-language.png" alt="LD-05. Contenido en español en la sesión evaluada."><figcaption>LD-05. Contenido en español en la sesión evaluada.</figcaption></figure>
</div>

<div class="tb2-evidence-row">
<figure class="tb2-desktop"><img src="assets/images/capitulo-4/tb2/landing-distribution/LD-06-keyboard.png" alt="LD-06. Foco en el enlace de salto durante el recorrido con teclado."><figcaption>LD-06. Foco en el enlace de salto durante el recorrido con teclado.</figcaption></figure>
</div>

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/landing-distribution/landing-mobile-about.webp" alt="LD-02A. Vista móvil de Inicio y su llamada a la acción."><figcaption>LD-02A. Vista móvil de Inicio y su llamada a la acción.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/landing-distribution/landing-mobile-home.webp" alt="LD-02B. Vista móvil de Sobre ANITEC."><figcaption>LD-02B. Vista móvil de Sobre ANITEC.</figcaption></figure>
</div>

[Registro de ejecución de Richard](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/blob/14871b71ce7a6dc1b60b31661d458a5d13dfd852/docs/evidence/tb2/landing-distribution/README.md) · [Pruebas FD y guía de instalación](#tb2-fd).

<div class="page-break"></div>

<div id="tb2-kq"></div>

## Anexo 7. Ejecución de pruebas KQ en dispositivo físico

Ghiou Justinn Mauricio Silva ejecutó pruebas manuales el 2 de diciembre de 2026, en horario de Lima, en un Xiaomi Redmi Note 14 Pro+ 5G con Android 16 (API 36), HyperOS 3.0.307.0, Wi-Fi, interfaz en español y tamaño de fuente pequeño. Se usaron cuentas de prueba de ganadero y veterinario y datos sintéticos con el prefijo `QA-JUSTINN`. Kotlin v1.0.3 y Backend v1.0.1 son las versiones de referencia. El autor no acreditó el SHA-256 del binario instalado en ese teléfono. El SHA-256 de la APK oficial figura en la [verificación del archivo distribuido](#tb2-fd).

Las figuras documentan lo que se observó en el dispositivo. Se identifican por separado las acciones confirmadas por el ejecutor y las variantes pendientes.

<div id="tb2-kq-01"></div>

### KQ-01. Autenticación y acceso por perfiles

**Objetivo.** Autenticación y acceso por perfiles. **Historia o criterio.** US25, US26 y US27.

**Precondiciones.** Cuentas de prueba para ambos perfiles y acceso al correo de verificación.

**Procedimiento.** Registrar la cuenta, verificar el código y abrir una sesión por perfil.

**Resultado esperado.** Autenticación y acceso correctos. **Resultado observado.** Correo OTP recibido, verificación confirmada y acceso correcto. **Estado.** Aprobado.

El responsable confirmó que ingresó el código y completó la verificación. Las imágenes muestran el correo con el código oculto y el acceso por rol. La confirmación en pantalla no se documentó.

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-01-farmer.png" alt="KQ-01.1. Pantalla inicial ganadera."><figcaption>KQ-01.1. Pantalla inicial ganadera.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-01-vet.png" alt="KQ-01.2. Pantalla inicial veterinaria."><figcaption>KQ-01.2. Pantalla inicial veterinaria.</figcaption></figure>
</div>

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-01-otp-email.png" alt="KQ-01.3. Correo de verificación con el código oculto."><figcaption>KQ-01.3. Correo de verificación con el código oculto.</figcaption></figure>
</div>

<div id="tb2-kq-02"></div>

### KQ-02. Registro y edición de animales

**Objetivo.** Registro y edición de animales. **Historia o criterio.** US01, US02, US03 y US04.

**Precondiciones.** Sesión ganadera y datos sintéticos de identificación del animal A.

**Procedimiento.** Registrar, consultar y editar el animal. Reabrir su ficha y reutilizarla en los recorridos clínicos.

**Resultado esperado.** Datos registrados y persistentes. **Resultado observado.** Registro, edición y permanencia de los datos confirmados. **Estado.** Aprobado.

El responsable confirmó la persistencia del nombre QA-JUSTINN-ANIMAL-A1. Las capturas clínicas posteriores muestran la misma identificación.

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-02-animal.png" alt="KQ-02.1. Registro del animal de prueba."><figcaption>KQ-02.1. Registro del animal de prueba.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-02-edited.png" alt="KQ-02.2. Ficha tras la actualización."><figcaption>KQ-02.2. Ficha tras la actualización.</figcaption></figure>
</div>

<div id="tb2-kq-03"></div>

### KQ-03. Registro de observaciones del animal

**Objetivo.** Registro de observaciones del animal. **Historia o criterio.** US06.

**Precondiciones.** Sesión ganadera y animal A disponible en el inventario.

**Procedimiento.** Registrar la observación sintética sobre apetito y solicitar revisión. Consultar la ficha del animal.

**Resultado esperado.** Observación disponible. **Resultado observado.** Observación registrada y consultable. **Estado.** Aprobado.

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-03-observation.png" alt="KQ-03.1. Observación de prueba visible en la ficha."><figcaption>KQ-03.1. Observación de prueba visible en la ficha.</figcaption></figure>
</div>

<div id="tb2-kq-04"></div>

### KQ-04. Vinculación entre ganadero y veterinario

**Objetivo.** Vinculación entre ganadero y veterinario. **Historia o criterio.** US14, US15, US16 y US17.

**Precondiciones.** Cuentas ganadera y veterinaria de prueba con inventario disponible.

**Procedimiento.** Enviar la invitación, comprobar su estado, aceptarla desde el perfil destinatario y abrir el inventario autorizado desde el perfil veterinario.

**Resultado esperado.** Acceso al inventario autorizado. **Resultado observado.** Vinculación y consulta del inventario. **Estado.** Aprobado.

Se acredita el camino de aceptación, vínculo y consulta. El rechazo de una invitación y la revocación se evalúan en recorridos distintos.

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-04-invitation.png" alt="KQ-04.1. Envío de invitación."><figcaption>KQ-04.1. Envío de invitación.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-04-pending.png" alt="KQ-04.2. Invitación pendiente."><figcaption>KQ-04.2. Invitación pendiente.</figcaption></figure>
</div>

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-04-accepted.png" alt="KQ-04.3. Vinculación activa."><figcaption>KQ-04.3. Vinculación activa.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-04-inventory.png" alt="KQ-04.4. Inventario disponible para el veterinario vinculado."><figcaption>KQ-04.4. Inventario disponible para el veterinario vinculado.</figcaption></figure>
</div>

<div id="tb2-kq-05"></div>

### KQ-05. Programación de visitas veterinarias

**Objetivo.** Programación de visitas veterinarias. **Historia o criterio.** US07 y US08.

**Precondiciones.** Perfiles vinculados y un horario futuro disponible.

**Procedimiento.** Programar una visita, consultar agenda y detalle desde ambos perfiles e intentar la reprogramación de la visita existente.

**Resultado esperado.** Visita disponible y actualizable. **Resultado observado.** Visita consultable y reprogramación confirmada. **Estado.** Aprobado.

Ambos perfiles muestran la visita del 3 de diciembre a las 10:30. La reprogramación fue informada por el responsable. Falta una secuencia antes y después del cambio.

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-05-vet-agenda.png" alt="KQ-05.1. Agenda veterinaria con la visita programada."><figcaption>KQ-05.1. Agenda veterinaria con la visita programada.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-05-vet-detail.png" alt="KQ-05.2. Detalle de la visita en el perfil veterinario."><figcaption>KQ-05.2. Detalle de la visita en el perfil veterinario.</figcaption></figure>
</div>

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-05-farmer-visit.png" alt="KQ-05.3. Próxima visita en el perfil ganadero."><figcaption>KQ-05.3. Próxima visita en el perfil ganadero.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-05-farmer-detail.png" alt="KQ-05.4. Detalle de la visita en el perfil ganadero."><figcaption>KQ-05.4. Detalle de la visita en el perfil ganadero.</figcaption></figure>
</div>

<div id="tb2-kq-06"></div>

### KQ-06. Registro de atención veterinaria

**Objetivo.** Registro de atención veterinaria. **Historia o criterio.** US09.

**Precondiciones.** Sesión veterinaria con acceso autorizado al animal A.

**Procedimiento.** Registrar motivo y descripción de la atención y consultar el historial clínico.

**Resultado esperado.** Atención disponible. **Resultado observado.** Atención registrada y consultable. **Estado.** Aprobado.

El detalle documenta la atención registrada. Falta evidencia que vincule el origen de esa atención con la visita de [KQ-05](#tb2-kq-05).

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-06-attention.png" alt="KQ-06.1. Atención clínica del animal de prueba."><figcaption>KQ-06.1. Atención clínica del animal de prueba.</figcaption></figure>
</div>

<div id="tb2-kq-07"></div>

### KQ-07. Registro de tratamientos y vacunas

**Objetivo.** Registro de tratamientos y vacunas. **Historia o criterio.** US10 y US11.

**Precondiciones.** Atención registrada para el animal A y acceso veterinario autorizado.

**Procedimiento.** Registrar un tratamiento y una vacuna de prueba, y verificar su consulta en el detalle de la atención.

**Resultado esperado.** Información clínica disponible. **Resultado observado.** Tratamiento y vacuna registrados. **Estado.** Aprobado.

Las figuras muestran los formularios. El detalle de [la prueba de historial KQ-10](#tb2-kq-10) acredita la disponibilidad del tratamiento y la vacuna desde el perfil ganadero.

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-07-treatment.png" alt="KQ-07.1. Formulario de tratamiento con datos de prueba."><figcaption>KQ-07.1. Formulario de tratamiento con datos de prueba.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-07-vaccine.png" alt="KQ-07.2. Formulario de vacunación con datos de prueba."><figcaption>KQ-07.2. Formulario de vacunación con datos de prueba.</figcaption></figure>
</div>

<div id="tb2-kq-08"></div>

### KQ-08. Seguimiento clínico

**Objetivo.** Seguimiento clínico. **Historia o criterio.** US12.

**Precondiciones.** Atención existente accesible para el veterinario vinculado.

**Procedimiento.** Abrir el detalle y buscar la acción de programar un control asociado.

**Resultado esperado.** Seguimiento asociado a atención. **Resultado observado.** Opción no identificada. **Estado.** Bloqueado.

Backend v1.0.1 contempla la programación de un control desde una atención. Kotlin v1.0.3 permite consultar los controles recibidos y programar visitas. El cliente REST evaluado carece de la operación de alta de ese control.


<div id="tb2-kq-09"></div>

### KQ-09. Registro y consulta de indicaciones veterinarias

**Objetivo.** Registro y consulta de indicaciones veterinarias. **Historia o criterio.** US19, US20 y US21.

**Precondiciones.** Atención y acceso de autor veterinario. Sesión ganadera para verificar lectura.

**Procedimiento.** Crear la indicación, abrirla desde el perfil ganadero y buscar la acción de edición en el perfil veterinario.

**Resultado esperado.** Operaciones disponibles. **Resultado observado.** Registro y consulta correctos. Edición no disponible. **Estado.** Fallido.

Backend permite modificar la indicación al autor. Kotlin v1.0.3 ofrece alta y consulta. El criterio de edición de US20 queda abierto.

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-09-create-form.png" alt="KQ-09.1. Formulario de alta de indicaciones."><figcaption>KQ-09.1. Formulario de alta de indicaciones.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-09-instruction.png" alt="KQ-09.2. Indicación de cuidado ingresada."><figcaption>KQ-09.2. Indicación de cuidado ingresada.</figcaption></figure>
</div>

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-09-added.png" alt="KQ-09.3. Resultado visible tras crear la indicación."><figcaption>KQ-09.3. Resultado visible tras crear la indicación.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-09-farmer.png" alt="KQ-09.4. Indicación en la vista ganadera."><figcaption>KQ-09.4. Indicación en la vista ganadera.</figcaption></figure>
</div>

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-09-farmer-home.png" alt="KQ-09.5. Indicación reciente en la pantalla principal ganadera."><figcaption>KQ-09.5. Indicación reciente en la pantalla principal ganadera.</figcaption></figure>
</div>

<div id="tb2-kq-10"></div>

### KQ-10. Consulta del historial clínico

**Objetivo.** Consulta del historial clínico. **Historia o criterio.** US13.

**Precondiciones.** Atención, tratamiento y vacuna del animal A disponibles.

**Procedimiento.** Abrir historial y detalle desde los perfiles ganadero y veterinario y contrastar los datos.

**Resultado esperado.** Información consistente entre perfiles. **Resultado observado.** Historial disponible en ambos perfiles. **Estado.** Aprobado.

Ambos perfiles muestran la atención. El detalle ganadero presenta tratamiento y vacuna.

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-10-vet-history.png" alt="KQ-10.1. Historial clínico veterinario."><figcaption>KQ-10.1. Historial clínico veterinario.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-10-farmer-history.png" alt="KQ-10.2. Historial clínico ganadero."><figcaption>KQ-10.2. Historial clínico ganadero.</figcaption></figure>
</div>

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-10-farmer-detail.png" alt="KQ-10.3. Detalle de la atención en la vista ganadera."><figcaption>KQ-10.3. Detalle de la atención en la vista ganadera.</figcaption></figure>
</div>

<div id="tb2-kq-11"></div>

### KQ-11. Revocación del acceso veterinario

**Objetivo.** Revocación del acceso veterinario. **Historia o criterio.** US18.

**Precondiciones.** Para ejecutar el caso se necesitan dos sesiones simultáneas con una vinculación activa.

**Procedimiento.** Revocar la vinculación desde el perfil ganadero y volver a consultar el inventario desde la misma sesión veterinaria.

**Resultado esperado.** Acceso revocado sin cerrar sesión. **Resultado observado.** Prueba simultánea pendiente. **Estado.** Sin ejecutar.

[KQ-04](#tb2-kq-04) acredita el flujo previo de aceptación.


<div id="tb2-kq-12"></div>

### KQ-12. Baja de animales del inventario

**Objetivo.** Baja de animales del inventario. **Historia o criterio.** US05.

**Precondiciones.** Sesión ganadera y segundo animal activo de prueba.

**Procedimiento.** Abrir el animal B, confirmar la baja y consultar los estados con filtros de activos, inactivos y todos.

**Resultado esperado.** Cambio de estado y filtrado correcto. **Resultado observado.** Animal inactivo y filtros operativos. **Estado.** Aprobado.

La observación acredita baja lógica y filtros. La conservación de un historial previo queda fuera del alcance observado.

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-12-active.png" alt="KQ-12.1. Animal B activo antes de la baja."><figcaption>KQ-12.1. Animal B activo antes de la baja.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-12-confirmation.png" alt="KQ-12.2. Confirmación de la baja."><figcaption>KQ-12.2. Confirmación de la baja.</figcaption></figure>
</div>

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-12-deactivated.png" alt="KQ-12.3. Ficha del animal que pasó a inactivo."><figcaption>KQ-12.3. Ficha del animal que pasó a inactivo.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-12-active-filter.png" alt="KQ-12.4. Vista del filtro Activos."><figcaption>KQ-12.4. Vista del filtro Activos.</figcaption></figure>
</div>

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-12-inactive-filter.png" alt="KQ-12.5. Animal B en el filtro Inactivos."><figcaption>KQ-12.5. Animal B en el filtro Inactivos.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-12-all-states.png" alt="KQ-12.6. Inventario con los estados combinados."><figcaption>KQ-12.6. Inventario con los estados combinados.</figcaption></figure>
</div>

<div id="tb2-kq-13"></div>

### KQ-13. Verificación visual de formularios

**Objetivo.** Verificación visual de formularios. **Historia o criterio.** QA-001 y QA-002.

**Precondiciones.** Formularios de autenticación y agenda accesibles en el teléfono evaluado.

**Procedimiento.** Revisar la alineación de los campos OTP, introducir hora y minutos y comprobar el horario guardado.

**Resultado esperado.** Campos utilizables y sin desbordes. **Resultado observado.** Horario validado. alineación visual OTP pendiente. **Estado.** Bloqueado.

El responsable confirmó el ingreso manual de hora y minutos. [KQ-05](#tb2-kq-05) muestra el horario almacenado. La alineación de los campos OTP quedó sin evidencia visual.

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-13-time-picker.png" alt="KQ-13.1. Selector de horario de la agenda."><figcaption>KQ-13.1. Selector de horario de la agenda.</figcaption></figure>
</div>

<div id="tb2-kq-14"></div>

### KQ-14. Filtros y navegación entre pantallas

**Objetivo.** Filtros y navegación entre pantallas. **Historia o criterio.** QA-003, QA-004 y QA-006.

**Precondiciones.** Inventario ganadero disponible desde ambos perfiles.

**Procedimiento.** Aplicar filtros y recorrer pantallas usando el retroceso de la app y del sistema.

**Resultado esperado.** Navegación y filtros correctos. **Resultado observado.** Filtros y controles de retroceso operativos. **Estado.** Aprobado.

El responsable informó que funcionaron los controles de retroceso en ambos perfiles. El recorrido observado cubrió los controles convencionales de retroceso.

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-14-filters.png" alt="KQ-14.1. Filtros en el perfil ganadero."><figcaption>KQ-14.1. Filtros en el perfil ganadero.</figcaption></figure>
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-14-vet-filters.png" alt="KQ-14.2. Filtros en el perfil veterinario."><figcaption>KQ-14.2. Filtros en el perfil veterinario.</figcaption></figure>
</div>

<div id="tb2-kq-15"></div>

### KQ-15. Idioma y accesibilidad visual

**Objetivo.** Idioma y accesibilidad visual. **Historia o criterio.** Idioma y accesibilidad visual.

**Precondiciones.** Configuración de cuenta y ajustes de idioma y tamaño de fuente de Android.

**Procedimiento.** Buscar selector de idioma. Cambiar el tamaño de fuente de Android y revisar la legibilidad de formularios.

**Resultado esperado.** Configuración disponible y legible. **Resultado observado.** Cambio de idioma no disponible. fuente ampliada no evaluada. **Estado.** Bloqueado.

La pantalla de cuenta permite documentar las opciones visibles. Falta ejecutar la ampliación de fuente de Android y revisar formularios.

<div class="tb2-evidence-row">
<figure class="tb2-device"><img src="assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-15-account-limitation.png" alt="KQ-15.1. Ajustes evaluados en la cuenta veterinaria."><figcaption>KQ-15.1. Ajustes evaluados en la cuenta veterinaria.</figcaption></figure>
</div>

<div id="tb2-kq-16"></div>

### KQ-16. Comparación de interfaces con el prototipo Figma

**Objetivo.** Comparación de interfaces con el prototipo Figma. **Historia o criterio.** Comparación con Figma.

**Precondiciones.** Para ejecutar el caso se necesitan el prototipo aplicable y las vistas Android correspondientes.

**Procedimiento.** Comparar por pantalla autenticación, inventario, agenda y atención y registrar diferencias.

**Resultado esperado.** Diferencias visuales identificadas. **Resultado observado.** Comparación pendiente. **Estado.** Sin ejecutar.

Las capturas disponibles documentan las pantallas implementadas. La comparación pantalla a pantalla con Figma está pendiente.


[Registro original de Justinn](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/blob/c1b67f1452e0c0552200c19d89699f0451cd938b/docs/evidence/tb2/kotlin-device-qa/README.md) · [Resultados de la suite](#tb2-kq-matriz).

<div class="page-break"></div>

<div id="tb2-bq"></div>

## Anexo 8. Pruebas REST y autorización por vínculo

Jorge Brayan Ayala Fernández documentó comprobaciones con Swagger y Postman en staging el 2 de diciembre de 2026. La matriz toma como referencia el contrato OpenAPI de Backend v1.0.1. La interfaz Swagger se observó accesible. Las operaciones iniciales establecieron datos de prueba para dos ganaderos (GAN-A y GAN-B) y una cuenta veterinaria (VET-A). El conteo formal del autor registra diez casos sin ejecutar. Los pasos parciales de BQ-01 y BQ-02 se mantuvieron como observaciones y las respuestas de autorización de BQ-03 a BQ-10 corresponden a criterios esperados.

| Caso | Acción | Resultado esperado | Resultado observado | Estado formal |
| --- | --- | --- | --- | --- |
| BQ-01 | Abrir Health y la documentación Swagger. | Health 200 y documentación visible. | Vista inicial y catálogo Swagger capturados. La entrega BQ carece de una respuesta de Health. | Sin ejecutar como caso completo |
| BQ-02 | Registrar, verificar y autenticar los perfiles; preparar animales y fincas propios. | Dos ganaderos con animales propios y sesión veterinaria válida. | Registro, verificación, inicio de sesión y altas en GAN-A y GAN-B. Registro y verificación en VET-A. | Sin ejecutar como caso completo |
| BQ-03 | Consultar desde VET-A el animal de GAN-A antes del vínculo. | HTTP 403. | Sin respuesta observada. | Sin ejecutar |
| BQ-04 | Enviar y aceptar invitación entre GAN-A y VET-A. | HTTP 201 y 200, respectivamente, y vínculo activo. | Sin respuesta observada. | Sin ejecutar |
| BQ-05 | Leer el animal de GAN-A y su inventario autorizado como VET-A. | HTTP 200 y animal visible. | Sin respuesta observada. | Sin ejecutar |
| BQ-06 | Consultar desde VET-A el animal de GAN-B y el listado. | HTTP 403 y exclusión del animal del listado. | Sin respuesta observada. | Sin ejecutar |
| BQ-07 | Revocar el vínculo desde GAN-A. | HTTP 200 y vínculo revocado. | Sin respuesta observada. | Sin ejecutar |
| BQ-08 | Repetir la lectura y la consulta de listado con la misma sesión de VET-A. | HTTP 403 y exclusión del animal de GAN-A. | Sin respuesta observada. | Sin ejecutar |
| BQ-09 | Consultar el perfil propio de VET-A con la misma sesión. | HTTP 200, sesión vigente. | Sin respuesta observada. | Sin ejecutar |
| BQ-10 | Intentar leer o editar el animal de GAN-B desde GAN-A. | Acceso denegado y animal sin cambios. | Sin respuesta observada. | Sin ejecutar |

La regresión automatizada de Backend tiene evidencia independiente de autorización, revocación y conservación de sesión. La serie BQ acredita la preparación manual en staging y permite distinguir una respuesta contractual esperada de una realmente registrada.

### Operaciones observadas en staging

| Perfil | Resultado observado en las capturas |
| --- | --- |
| GAN-A | Registro 201 con entrega de correo sin confirmar en la respuesta HTTP. El correo se recibió y la verificación respondió 200. Inicio de sesión 200, finca 201, especies 200, animal 201, inventario 200 y observación 201. Para el cierre de sesión se ve una solicitud sin respuesta registrada. |
| GAN-B | Registro 201, recepción de correo y verificación 200. Inicio de sesión 200, finca 201, animal 201, observación 201 y cierre de sesión 200. |
| VET-A | Registro 201, recepción de correo y verificación 200. El ingreso y la autorización sobre recursos ganaderos no se acreditaron en esta serie. |

Las figuras conservan los estados HTTP y las vistas de Swagger, con los datos de autenticación y los identificadores de prueba excluidos de los recortes.

<figure class="tb2-desktop"><img src="assets/images/capitulo-4/tb2/consolidacion/BQ-01-00.png" alt="BQ-01-00. Operaciones de vinculación visibles en Swagger."><figcaption>BQ-01-00. Operaciones de vinculación visibles en Swagger.</figcaption></figure>

<figure class="tb2-desktop"><img src="assets/images/capitulo-4/tb2/consolidacion/BQ-01-01.png" alt="BQ-01-01. Catálogo de contextos y esquemas de la API."><figcaption>BQ-01-01. Catálogo de contextos y esquemas de la API.</figcaption></figure>

| Evidencia | Operación | Recorte |
| --- | --- | --- |
| BQ-02-00 | GAN-A, registro. HTTP 201. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-02-00.png" alt="GAN-A, registro. HTTP 201."> |
| BQ-02-01 | GAN-A, verificación. HTTP 200. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-02-01.png" alt="GAN-A, verificación. HTTP 200."> |
| BQ-02-02 | GAN-A, correo de verificación recibido. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-02-02.png" alt="GAN-A, correo de verificación recibido."> |
| BQ-02-03 | GAN-A, inicio de sesión. HTTP 200. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-02-03.png" alt="GAN-A, inicio de sesión. HTTP 200."> |
| BQ-02-04 | GAN-A, alta de finca. HTTP 201. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-02-04.png" alt="GAN-A, alta de finca. HTTP 201."> |
| BQ-02-05 | GAN-A, consulta de especies. HTTP 200. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-02-05.png" alt="GAN-A, consulta de especies. HTTP 200."> |
| BQ-02-06 | GAN-A, alta de animal. HTTP 201. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-02-06.png" alt="GAN-A, alta de animal. HTTP 201."> |
| BQ-02-07 | GAN-A, inventario propio. HTTP 200. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-02-07.png" alt="GAN-A, inventario propio. HTTP 200."> |
| BQ-02-08 | GAN-A, registro de observación. HTTP 201. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-02-08.png" alt="GAN-A, registro de observación. HTTP 201."> |
| BQ-03-00 | GAN-B, registro. HTTP 201. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-03-00.png" alt="GAN-B, registro. HTTP 201."> |
| BQ-03-01 | GAN-B, verificación. HTTP 200. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-03-01.png" alt="GAN-B, verificación. HTTP 200."> |
| BQ-03-02 | GAN-B, correo de verificación recibido. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-03-02.png" alt="GAN-B, correo de verificación recibido."> |
| BQ-03-03 | GAN-B, inicio de sesión. HTTP 200. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-03-03.png" alt="GAN-B, inicio de sesión. HTTP 200."> |
| BQ-03-04 | GAN-B, alta de finca. HTTP 201. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-03-04.png" alt="GAN-B, alta de finca. HTTP 201."> |
| BQ-03-05 | GAN-B, alta de animal. HTTP 201. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-03-05.png" alt="GAN-B, alta de animal. HTTP 201."> |
| BQ-03-06 | GAN-B, registro de observación. HTTP 201. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-03-06.png" alt="GAN-B, registro de observación. HTTP 201."> |
| BQ-03-07 | GAN-B, cierre de sesión. HTTP 200. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-03-07.png" alt="GAN-B, cierre de sesión. HTTP 200."> |
| BQ-04-00 | VET-A, registro. HTTP 201. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-04-00.png" alt="VET-A, registro. HTTP 201."> |
| BQ-04-01 | VET-A, verificación. HTTP 200. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-04-01.png" alt="VET-A, verificación. HTTP 200."> |
| BQ-04-02 | VET-A, correo de verificación recibido. | <img class="tb2-rest-strip" src="assets/images/capitulo-4/tb2/consolidacion/BQ-04-02.png" alt="VET-A, correo de verificación recibido."> |

[Contrato OpenAPI v1.0.1](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/docs/api/openapi.yaml).
