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

## 2. Objetivo

Validar el funcionamiento de la aplicación móvil ANITEC desarrollada en Kotlin mediante pruebas funcionales y visuales en un dispositivo físico Android, complementando las evidencias del Sprint 2 y del incremento clínico del Sprint 3.

## 3. Metodología

Las pruebas se realizaron manualmente utilizando cuentas de prueba y datos sintéticos identificados mediante el prefijo `QA-JUSTINN`.

Se evaluaron los recorridos correspondientes a los perfiles ganadero y veterinario, considerando la funcionalidad, navegación, consistencia visual y usabilidad de la aplicación.

Los resultados se clasifican mediante los estados `Pass`, `Fail`, `Blocked` y `Not Run`, según el cumplimiento de los criterios establecidos para cada caso de prueba.

## 4. Evidencias de ejecución

### KQ-01. Autenticación y acceso por perfiles

**Historias de usuario:** US25, US26 y US27.

Se verificó el acceso a la aplicación móvil ANITEC desde un dispositivo físico Android, utilizando cuentas de prueba correspondientes a los perfiles ganadero y veterinario.

#### Perfil ganadero

![KQ-01. Acceso al perfil ganadero](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-01-farmer.png)

**KQ-01A.** Perfil ganadero, 02/12/2026, versión de referencia Kotlin v1.0.3. La pantalla principal presenta las opciones de gestión del ganado, vinculaciones veterinarias y próximas visitas.

#### Perfil veterinario

![KQ-01. Acceso al perfil veterinario](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-01-vet.png)

**KQ-01B.** Perfil veterinario, 02/12/2026, versión de referencia Kotlin v1.0.3. La pantalla principal presenta las opciones de consulta de ganaderos vinculados, agenda y atención veterinaria.

**Resultado observado:** Acceso correcto a las interfaces correspondientes a ambos perfiles.

### KQ-02. Registro y edición de animales

**Historias de usuario:** US01, US02, US03 y US04.

Se evaluó el recorrido de gestión del inventario desde el perfil ganadero, considerando el registro de un animal con datos sintéticos, la consulta de su ficha y la actualización de su información.

#### Registro del animal

![KQ-02. Registro del animal](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-02-animal.png)

**KQ-02A.** Perfil ganadero, 02/12/2026, Kotlin v1.0.3. Registro del animal de prueba mediante los campos de identificación y características del ganado.

#### Actualización de datos

![KQ-02. Actualización del animal](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-02-edited.png)

**KQ-02B.** Perfil ganadero, 02/12/2026, Kotlin v1.0.3. Consulta de la información del animal después de realizar la actualización de sus datos.

**Resultado observado:** Registro y actualización de información del animal documentados mediante las capturas del recorrido.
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
### KQ-05. Programación de visitas veterinarias

**Historias de usuario:** US07 y US08.

Se evaluó la programación de una visita veterinaria para una fecha posterior y su visualización desde los perfiles veterinario y ganadero.

![KQ-05. Agenda veterinaria](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-05-vet-agenda.png)

**Figura KQ-05.1.** Visualización de la visita programada en la agenda veterinaria.

![KQ-05. Próxima visita](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-05-farmer-visit.png)

**Figura KQ-05.2.** Visualización de la próxima visita desde el perfil ganadero.

**Resultado observado:** La visita programada se encuentra disponible para su consulta desde ambos perfiles. La reprogramación requiere una verificación independiente.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.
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

Se consideró la revisión de los componentes visuales relacionados con la autenticación y la selección de horarios dentro de los formularios de la aplicación móvil.

![KQ-13. Selector de horario](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-13-time-picker.png)

**Figura KQ-13.** Componente de selección de horario utilizado durante la programación de visitas veterinarias.

**Resultado observado:** Se utilizó la funcionalidad de programación de visitas durante las pruebas funcionales.

**Limitación:** La evidencia disponible no permite confirmar todos los criterios específicos de distribución visual del formulario OTP y edición manual de horas y minutos.

**Fecha y versión de referencia:** 02/12/2026, Kotlin v1.0.3.

**Estado:** Blocked para la validación completa de los criterios visuales.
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

