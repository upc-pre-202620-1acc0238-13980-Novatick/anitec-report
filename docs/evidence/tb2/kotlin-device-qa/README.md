# TB2 - Kotlin Physical Device QA

## 1. Información general

| Campo | Información |
| --- | --- |
| Proyecto | ANITEC |
| Equipo | NOVATICK |
| Responsable | Ghiou Justinn Mauricio Silva |
| GitHub | Justinn2006 |
| Curso | 1ACC0238 |
| NRC | 13980 |
| Fecha de ejecución | 02/12/2026 |
| Plataforma | Android - Kotlin |
| Versión de referencia | v1.0.3 |
| Tipo de prueba | QA funcional y visual en dispositivo físico |
| Perfiles evaluados | Ganadero y veterinario |
| Rama de trabajo | `docs/tb2-kotlin-device-qa` |
| SHA base de Report | `3ebed17` (abreviado) |
| Dispositivo físico | Xiaomi Redmi Note 14 Pro+ 5G |
| Sistema operativo | Android 16 (API 36), HyperOS 3.0.307.0 |
| Conexión utilizada | Wi-Fi |
| Idioma del dispositivo | Español |
| Tamaño de fuente | Pequeño |
| Horario de ejecución | Mañana del 02/12/2026, hora de Lima |
| Fuente de versión | [Kotlin v1.0.3](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/README.md) |
| SHA-256 de referencia del APK | `2dcb0d14973ca5e0b9eaf347f84d02e065c4c6bbe5b7c85051fd1d6617cb1690` |
| Verificación local del APK | No acreditada |
| Entorno de referencia | Backend v1.0.1, Render y Neon PostgreSQL |
| URL de referencia | https://anitec-staging.onrender.com |

## 2. Objetivo

Validar el funcionamiento de la aplicación móvil ANITEC desarrollada en Kotlin mediante pruebas funcionales y visuales en un dispositivo físico Android, complementando las evidencias del Sprint 2 y del incremento clínico del Sprint 3.

## 3. Metodología

Las pruebas se realizaron manualmente utilizando cuentas de prueba y datos sintéticos identificados mediante el prefijo `QA-JUSTINN`.

Se evaluaron los recorridos correspondientes a los perfiles ganadero y veterinario, considerando la funcionalidad, navegación, consistencia visual y usabilidad de la aplicación.

Los resultados se clasifican mediante los estados `Pass`, `Fail`, `Blocked` y `Not Run`, según el cumplimiento de los criterios establecidos para cada caso de prueba.

La documentación combina capturas obtenidas durante las pruebas y confirmaciones de ejecución del responsable. Cuando una acción no dispone de una captura específica, se indica esta condición en el resultado correspondiente.

## 4. Evidencias de ejecución

### KQ-01. Autenticación y acceso por perfiles

**Historias de usuario:** US25, US26 y US27.

Se evaluó el registro de una cuenta, la recepción del código de verificación por correo electrónico y el acceso a la aplicación móvil ANITEC desde un dispositivo físico Android, utilizando cuentas correspondientes a los perfiles ganadero y veterinario.

#### Perfil ganadero

![KQ-01. Acceso al perfil ganadero](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-01-farmer.png)

**KQ-01A.** Perfil ganadero, 02/12/2026, versión de referencia Kotlin v1.0.3. La pantalla principal presenta las opciones de gestión del ganado, vinculaciones veterinarias y próximas visitas.

#### Perfil veterinario

![KQ-01. Acceso al perfil veterinario](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-01-vet.png)

**KQ-01B.** Perfil veterinario, 02/12/2026, versión de referencia Kotlin v1.0.3. La pantalla principal presenta las opciones de consulta de ganaderos vinculados, agenda y atención veterinaria.

#### Verificación mediante código OTP

![KQ-01. Correo de verificación OTP](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-01-otp-email.png)

**KQ-01C.** Correo electrónico de verificación recibido durante el proceso de registro en ANITEC. El código OTP se encuentra oculto por motivos de seguridad.

**Resultado observado:** Se recibió correctamente el correo de verificación y se accedió a las interfaces correspondientes a ambos perfiles. El responsable de la prueba confirmó el ingreso del código OTP y la finalización satisfactoria del proceso de verificación. No se dispone de una captura específica del momento de confirmación del código dentro de la aplicación.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Pass.

### KQ-02. Registro y edición de animales

**Historias de usuario:** US01, US02, US03 y US04.

Se evaluó el recorrido de gestión del inventario desde el perfil ganadero, considerando el registro de un animal con datos sintéticos, la consulta de su ficha y la actualización de su información.

#### Registro del animal

![KQ-02. Registro del animal](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-02-animal.png)

**KQ-02A.** Perfil ganadero, 02/12/2026, Kotlin v1.0.3. Registro del animal de prueba mediante los campos de identificación y características del ganado.

#### Actualización de datos

![KQ-02. Actualización del animal](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-02-edited.png)

**KQ-02B.** Perfil ganadero, 02/12/2026, Kotlin v1.0.3. Consulta de la información del animal después de realizar la actualización de sus datos.

**Resultado observado:** Se completó el registro y la actualización de la información del animal. El responsable confirmó que el nombre modificado a QA-JUSTINN-ANIMAL-A1 se mantuvo durante las consultas posteriores y los recorridos de atención veterinaria e historial clínico.

**Estado:** Pass.

### KQ-03. Registro de observaciones del animal

**Historia de usuario:** US06.

Se realizó el registro de una observación sobre el estado del animal de prueba desde el perfil ganadero, describiendo una situación relacionada con su alimentación y comportamiento.

![KQ-03. Observación registrada](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-03-observation.png)

**KQ-03.** Perfil ganadero, 02/12/2026, Kotlin v1.0.3. La captura documenta la observación registrada para el animal de prueba, relacionada con la disminución del apetito y la solicitud de una revisión veterinaria.

**Resultado observado:** La observación registrada se encuentra disponible para su consulta en la ficha del animal.

**Estado:** Pass.

### KQ-04. Vinculación entre ganadero y veterinario

**Historias de usuario:** US14, US15, US16 y US17.

Se evaluó el proceso de vinculación entre los perfiles ganadero y veterinario mediante el envío y la aceptación de una invitación, permitiendo posteriormente la consulta del inventario ganadero autorizado.

![KQ-04. Invitación de vinculación](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-04-invitation.png)

**Figura KQ-04.1.** Envío de invitación desde el perfil ganadero.

![KQ-04. Vinculación aceptada](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-04-accepted.png)

**Figura KQ-04.2.** Vinculación entre los perfiles de prueba.

![KQ-04. Inventario autorizado](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-04-inventory.png)

**Figura KQ-04.3.** Consulta del inventario desde el perfil veterinario.

**Resultado observado:** El veterinario vinculado puede consultar los animales del ganadero de prueba.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Pass.

### KQ-05. Programación de visitas veterinarias

**Historias de usuario:** US07 y US08.

Se evaluó la programación y reprogramación de visitas veterinarias, así como su visualización desde los perfiles veterinario y ganadero.

![KQ-05. Agenda veterinaria](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-05-vet-agenda.png)

**Figura KQ-05.1.** Visualización de la visita programada en la agenda veterinaria.

![KQ-05. Próxima visita](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-05-farmer-visit.png)

**Figura KQ-05.2.** Visualización de la próxima visita desde el perfil ganadero.

**Resultado observado:** La visita programada se encuentra disponible para su consulta desde ambos perfiles. El responsable de la prueba confirmó que fue posible modificar la programación de una visita existente. Las capturas documentan la consulta de la visita, aunque no se dispone de una secuencia específica de imágenes del proceso de reprogramación.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Pass.

### KQ-06. Registro de atención veterinaria

**Historia de usuario:** US09.

Desde el perfil veterinario se registró una atención clínica para el animal de prueba QA-JUSTINN-ANIMAL-A1, indicando el motivo de consulta y la descripción de la evaluación realizada.

![KQ-06. Atención veterinaria](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-06-attention.png)

**Figura KQ-06.** Registro de atención clínica asociado al animal de prueba.

**Resultado observado:** La atención registrada se encuentra disponible en la ficha del animal y en su historial clínico.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Pass.

### KQ-07. Registro de tratamientos y vacunas

**Historias de usuario:** US10 y US11.

Se evaluó el registro de un tratamiento y una vacuna asociados a la atención clínica del animal de prueba, utilizando información sintética identificada mediante el prefijo QA-JUSTINN.

![KQ-07. Registro de tratamiento](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-07-treatment.png)

**Figura KQ-07.1.** Registro de tratamiento desde el perfil veterinario.

![KQ-07. Registro de vacuna](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-07-vaccine.png)

**Figura KQ-07.2.** Registro de vacunación desde el perfil veterinario.

**Resultado observado:** El tratamiento y la vacuna registrados se encuentran disponibles dentro del detalle de la atención clínica y pueden ser consultados desde el perfil ganadero.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Pass.

### KQ-08. Seguimiento clínico

**Historia de usuario:** US12.

Se revisaron las opciones disponibles en el detalle de la atención clínica desde el perfil veterinario para identificar la funcionalidad de seguimiento.

**Resultado observado:** No se identificó una opción específica que permitiera registrar un seguimiento clínico asociado a una atención existente.

**Limitación:** No fue posible completar la prueba funcional de seguimiento clínico desde la interfaz disponible.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Blocked.

### KQ-09. Registro y consulta de indicaciones veterinarias

**Historias de usuario:** US19, US20 y US21.

Se evaluó el registro de indicaciones veterinarias relacionadas con el cuidado del animal de prueba y su posterior consulta desde el perfil ganadero.

![KQ-09. Registro de indicaciones](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-09-instruction.png)

**Figura KQ-09.1.** Registro de indicaciones de cuidado desde el perfil veterinario.

![KQ-09. Consulta de indicaciones](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-09-farmer.png)

**Figura KQ-09.2.** Consulta de las indicaciones registradas desde el perfil ganadero.

**Resultado observado:** Las indicaciones registradas por el veterinario se encuentran disponibles para el ganadero. Asimismo, la indicación reciente se visualiza en la pantalla principal del perfil ganadero.

**Limitación:** No se identificó una opción para editar una indicación previamente registrada.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Fail. Se verificó el registro y la consulta, pero no la edición.

### KQ-10. Consulta del historial clínico

**Historia de usuario:** US13.

Se verificó la disponibilidad del historial clínico del animal de prueba desde los perfiles veterinario y ganadero, considerando las atenciones, tratamientos y vacunas registrados durante la ejecución de las pruebas.

![KQ-10. Historial clínico veterinario](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-10-vet-history.png)

**Figura KQ-10.1.** Consulta del historial clínico desde el perfil veterinario.

![KQ-10. Historial clínico ganadero](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-10-farmer-history.png)

**Figura KQ-10.2.** Consulta del historial clínico desde el perfil ganadero.

**Resultado observado:** Ambos perfiles pueden consultar la atención clínica registrada y acceder a la información correspondiente a los tratamientos y vacunas del animal de prueba.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Pass.

### KQ-11. Revocación del acceso veterinario

**Historia de usuario:** US18.

El caso de prueba contempla la revocación del acceso del veterinario al inventario ganadero, manteniendo activa la sesión veterinaria durante el proceso.

**Resultado observado:** No se completó la validación de la revocación del acceso bajo las condiciones de sesión simultánea establecidas para este caso.

**Limitación:** Se requiere comprobar el comportamiento de la aplicación después de revocar la vinculación desde el perfil ganadero, sin cerrar previamente la sesión veterinaria.

**Fecha de referencia:** 02/12/2026.

**Estado:** Not Run.

### KQ-12. Baja de animales del inventario

**Historia de usuario:** US05.

Se registró un segundo animal de prueba identificado como QA-JUSTINN-ANIMAL-B para evaluar el proceso de baja y la actualización de su estado dentro del inventario ganadero.

![KQ-12. Animal dado de baja](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-12-deactivated.png)

**Figura KQ-12.** Visualización del animal de prueba después de ejecutar el proceso de baja.

**Resultado observado:** El animal cambió correctamente al estado inactivo. Los filtros del inventario permiten diferenciar los animales activos e inactivos sin eliminar el registro del animal dado de baja.

**Limitación:** No se verificó de manera independiente la conservación de un historial clínico previo para este animal.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Pass para el cambio de estado y filtrado.

### KQ-13. Verificación visual de formularios

**Alcance:** QA-001 y QA-002.

Se evaluaron los componentes relacionados con la autenticación mediante OTP y la selección de horarios dentro de los formularios de la aplicación móvil.

![KQ-13. Selector de horario](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-13-time-picker.png)

**Figura KQ-13.1.** Componente de selección de horario utilizado durante la programación de visitas veterinarias.

![KQ-13. Horario registrado](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-05-farmer-visit.png)

**Figura KQ-13.2.** Visualización de la visita programada desde el perfil ganadero.

**Resultado observado:** El responsable confirmó la introducción manual de las horas y minutos y el almacenamiento correcto del horario seleccionado. La programación de la visita y su consulta posterior se documentan mediante las capturas disponibles. Asimismo, se confirmó el funcionamiento del proceso de verificación mediante OTP descrito en KQ-01.

**Limitación:** No se dispone de evidencia específica que permita acreditar la alineación visual de los campos OTP en el dispositivo evaluado.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Blocked para la validación visual completa. El funcionamiento del selector de horario fue confirmado.

### KQ-14. Filtros y navegación entre pantallas

**Alcance:** QA-003, QA-004 y QA-006.

Se evaluaron los filtros disponibles en el inventario de animales y la navegación entre las diferentes pantallas de los perfiles ganadero y veterinario.

![KQ-14. Filtros del inventario](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-14-filters.png)

**Figura KQ-14.1.** Aplicación de filtros sobre el inventario de animales.

![KQ-14. Filtros del perfil veterinario](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-14-vet-filters.png)

**Figura KQ-14.2.** Aplicación de filtros del inventario desde el perfil veterinario.

**Resultado observado:** Los filtros permiten consultar los animales según los criterios disponibles. Asimismo, se comprobó el funcionamiento de la navegación mediante los controles de retroceso de la aplicación y del sistema Android en ambos perfiles.

**Limitación:** No se verificó específicamente el comportamiento del gesto predictivo de retroceso.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Pass para los filtros y controles de navegación evaluados.

### KQ-15. Idioma y accesibilidad visual

**Alcance:** Configuración de idioma y tamaño de texto.

Se revisaron las opciones de configuración disponibles dentro de la aplicación móvil para identificar funcionalidades relacionadas con el idioma y la accesibilidad visual.

![KQ-15. Configuración de la cuenta](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-15-account-limitation.png)

**Figura KQ-15.** Pantalla de configuración de la cuenta desde el perfil veterinario, donde no se identificó una opción para cambiar el idioma de la aplicación.

**Resultado observado:** No se identificó una opción funcional para cambiar el idioma de la aplicación desde la configuración del perfil.

**Limitación:** No se completó la prueba de cambio de idioma ni la validación de formularios con un tamaño de fuente ampliado desde la configuración de Android.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Blocked.

### KQ-16. Comparación de interfaces con el prototipo Figma

**Alcance:** Consistencia visual entre el prototipo y la aplicación Kotlin.

Durante las pruebas funcionales se obtuvieron capturas de las interfaces de autenticación, inventario ganadero, agenda veterinaria y atención clínica.

**Resultado observado:** Se dispone de capturas de las interfaces implementadas en la aplicación móvil.

**Limitación:** No se completó una comparación individual de las pantallas con sus respectivos diseños en Figma.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Not Run.

## 5. Matriz de resultados de pruebas

| ID | US o alcance | Acción | Resultado esperado | Resultado obtenido | Estado | Evidencia |
| --- | --- | --- | --- | --- | --- | --- |
| KQ-01 | Autenticación | Registrar cuenta, verificar OTP y acceder con ambos perfiles | Autenticación y acceso correctos | Correo OTP recibido, verificación confirmada y acceso correcto | Pass | KQ-01 |
| KQ-02 | Inventario | Registrar y editar animal | Datos registrados y persistentes | Registro, edición y permanencia de los datos confirmados | Pass | KQ-02 |
| KQ-03 | US06 | Registrar observación | Observación disponible | Observación registrada y consultable | Pass | KQ-03 |
| KQ-04 | US14-US17 | Vincular perfiles | Acceso al inventario autorizado | Vinculación y consulta del inventario | Pass | KQ-04 |
| KQ-05 | US07-US08 | Programar y reprogramar visita | Visita disponible y actualizable | Visita consultable y reprogramación confirmada | Pass | KQ-05 |
| KQ-06 | US09 | Registrar atención | Atención disponible | Atención registrada y consultable | Pass | KQ-06 |
| KQ-07 | US10-US11 | Registrar tratamiento y vacuna | Información clínica disponible | Tratamiento y vacuna registrados | Pass | KQ-07 |
| KQ-08 | US12 | Registrar seguimiento | Seguimiento asociado a atención | Opción no identificada | Blocked | Registro textual |
| KQ-09 | US19-US21 | Crear, editar y consultar indicaciones | Operaciones disponibles | Registro y consulta correctos; edición no disponible | Fail | KQ-09 |
| KQ-10 | US13 | Consultar historial | Información consistente entre perfiles | Historial disponible en ambos perfiles | Pass | KQ-10 |
| KQ-11 | US18 | Revocar acceso con sesión activa | Acceso revocado sin cerrar sesión | Prueba simultánea pendiente | Not Run | Registro textual |
| KQ-12 | US05 | Dar de baja un animal | Cambio de estado y filtrado correcto | Animal inactivo y filtros operativos | Pass | KQ-12 |
| KQ-13 | QA-001/002 | Revisar formularios | Campos utilizables y sin desbordes | Horario validado; alineación visual OTP pendiente | Blocked | KQ-13 y KQ-05 |
| KQ-14 | QA-003/004/006 | Aplicar filtros y navegar | Navegación y filtros correctos | Filtros y controles de retroceso operativos | Pass | KQ-14 |
| KQ-15 | Accesibilidad | Cambiar idioma y tamaño de texto | Configuración disponible y legible | Cambio de idioma no disponible; fuente ampliada no evaluada | Blocked | KQ-15 |
| KQ-16 | Figma | Comparar interfaces | Diferencias visuales identificadas | Comparación pendiente | Not Run | Registro textual |

## 6. Resumen de resultados

| Estado | Cantidad |
| --- | ---: |
| Pass | 10 |
| Fail | 1 |
| Blocked | 3 |
| Not Run | 2 |
| Total | 16 |

Las pruebas realizadas permitieron verificar funcionalidades de autenticación, gestión ganadera, vinculación veterinaria, programación de visitas y registro de información clínica desde un dispositivo físico Android.

Los principales problemas funcionales observados corresponden al registro de seguimientos clínicos y a la edición de indicaciones veterinarias existentes.

El selector de horario presentó un funcionamiento satisfactorio según la ejecución confirmada. La clasificación de KQ-13 como Blocked corresponde exclusivamente a la validación visual pendiente de los campos OTP.

Los resultados corresponden a pruebas manuales y no constituyen una certificación integral de todas las funcionalidades de la aplicación.

## 7. Limitaciones y pruebas pendientes

- Registro de seguimientos clínicos asociados a una atención existente.
- Edición de indicaciones veterinarias existentes.
- Revocación de acceso veterinario manteniendo la sesión activa.
- Validación de la alineación visual de los campos OTP.
- Cambio de idioma y validación de formularios con tamaño de fuente ampliado.
- Comparación de interfaces con los prototipos Figma.
- Verificación local de la huella SHA-256 del APK.
