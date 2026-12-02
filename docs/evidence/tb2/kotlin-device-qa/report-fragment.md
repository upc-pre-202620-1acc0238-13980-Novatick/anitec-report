# TB2 - Kotlin Physical Device QA - Report Fragment

## 4.2.2.3. Sprint Backlog 2 - Evidencia de aceptación de US18

La validación funcional en dispositivo físico permitió comprobar el proceso de vinculación entre los perfiles ganadero y veterinario, así como la consulta del inventario autorizado.

La revocación del acceso veterinario manteniendo activa la misma sesión quedó pendiente de ejecución. Por tanto, no se acredita el cumplimiento completo de los criterios de aceptación de US18 mediante la aplicación móvil.

## 4.2.2.6. Execution Evidence for Sprint Review

### Pruebas adicionales en dispositivo físico Android

El 2 de diciembre de 2026 se realizaron pruebas funcionales y visuales de ANITEC en un dispositivo Xiaomi Redmi Note 14 Pro+ 5G, con Android 16, HyperOS 3.0.307.0 y conexión Wi-Fi.

Se utilizaron cuentas de prueba correspondientes a los perfiles ganadero y veterinario, con datos sintéticos identificados mediante el prefijo QA-JUSTINN. La versión de referencia fue Kotlin v1.0.3, cuya huella local no fue verificada de manera independiente.

Los resultados se sustentan mediante capturas obtenidas durante las pruebas y confirmaciones de ejecución del responsable, diferenciando las acciones que no disponen de una captura específica.

| Caso | Historias de usuario | Resultado observado | Estado |
| --- | --- | --- | --- |
| KQ-01 | US25-US27 | Recepción del correo OTP, verificación confirmada y acceso correcto a ambos perfiles. | Pass |
| KQ-02 | US01-US04 | Registro, edición y permanencia de los datos modificados del animal confirmados. | Pass |
| KQ-03 | US06 | Registro y consulta de observaciones. | Pass |
| KQ-04 | US14-US17 | Vinculación y consulta del inventario autorizado. | Pass |
| KQ-05 | US07-US08 | Programación y consulta de visitas desde ambos perfiles; reprogramación confirmada por el responsable. | Pass |
| KQ-11 | US18 | Revocación con sesión veterinaria activa pendiente. | Not Run |
| KQ-12 | US05 | Cambio de estado del animal y filtrado del inventario. | Pass |

![Correo de verificación OTP](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-01-otp-email.png)

**Figura KQ-01.** Correo electrónico recibido durante el proceso de verificación de la cuenta en ANITEC. El código OTP se encuentra oculto por motivos de seguridad. Fecha: 02/12/2026. Versión de referencia: Kotlin v1.0.3.

![Actualización de información del animal](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-02-edited.png)

**Figura KQ-02.** Consulta de la información actualizada del animal desde el perfil ganadero. Fecha: 02/12/2026. Versión de referencia: Kotlin v1.0.3.

![Vinculación veterinaria](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-04-accepted.png)

**Figura KQ-04.** Vinculación entre los perfiles ganadero y veterinario. Fecha: 02/12/2026. Versión de referencia: Kotlin v1.0.3.

![Agenda veterinaria](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-05-vet-agenda.png)

**Figura KQ-05A.** Consulta de la visita programada desde el perfil veterinario. Fecha: 02/12/2026. Versión de referencia: Kotlin v1.0.3.

![Próxima visita del ganadero](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-05-farmer-visit.png)

**Figura KQ-05B.** Consulta de la próxima visita desde el perfil ganadero. Fecha: 02/12/2026. Versión de referencia: Kotlin v1.0.3.

El responsable confirmó la finalización del proceso de verificación OTP, la permanencia de los datos modificados del animal y la reprogramación de una visita existente. Las capturas disponibles complementan estas confirmaciones, aunque no documentan individualmente todos los pasos de dichos recorridos.

## 4.2.3.6. Execution Evidence for Sprint Review

### Validación del incremento clínico en Android

Las pruebas funcionales del incremento clínico permitieron evaluar el registro de atenciones, tratamientos, vacunas e indicaciones veterinarias, así como la consulta de información clínica desde ambos perfiles.

| Caso | Historias de usuario | Resultado observado | Estado |
| --- | --- | --- | --- |
| KQ-06 | US09 | Atención veterinaria registrada y disponible para consulta. | Pass |
| KQ-07 | US10-US11 | Tratamiento y vacuna registrados y consultables. | Pass |
| KQ-08 | US12 | No se identificó una opción específica para registrar un seguimiento clínico. | Blocked |
| KQ-09 | US19-US21 | Creación y consulta de indicaciones correctas; edición no disponible en el recorrido evaluado. | Fail |
| KQ-10 | US13 | Historial clínico disponible desde ambos perfiles. | Pass |

![Registro de atención veterinaria](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-06-attention.png)

**Figura KQ-06.** Atención clínica registrada desde el perfil veterinario. Fecha: 02/12/2026. Versión de referencia: Kotlin v1.0.3.

![Indicaciones veterinarias](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-09-instruction.png)

**Figura KQ-09A.** Registro de indicaciones desde el perfil veterinario. Fecha: 02/12/2026. Versión de referencia: Kotlin v1.0.3.

![Consulta de indicaciones](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-09-farmer.png)

**Figura KQ-09B.** Consulta de indicaciones desde el perfil ganadero. Fecha: 02/12/2026. Versión de referencia: Kotlin v1.0.3.

![Historial clínico veterinario](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-10-vet-history.png)

**Figura KQ-10A.** Consulta del historial clínico desde el perfil veterinario. Fecha: 02/12/2026. Versión de referencia: Kotlin v1.0.3.

![Historial clínico ganadero](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-10-farmer-history.png)

**Figura KQ-10B.** Consulta del historial clínico desde el perfil ganadero. Fecha: 02/12/2026. Versión de referencia: Kotlin v1.0.3.

### Resultados generales de las pruebas

| Estado | Cantidad |
| --- | ---: |
| Pass | 10 |
| Fail | 1 |
| Blocked | 3 |
| Not Run | 2 |
| Total | 16 |

Las pruebas permitieron comprobar el funcionamiento de la autenticación, la gestión del inventario ganadero, la vinculación veterinaria, la programación de visitas y las principales operaciones de registro y consulta de información clínica.

Los principales problemas funcionales observados corresponden al registro de seguimientos clínicos y a la edición de indicaciones veterinarias existentes.

Los casos bloqueados incluyen la funcionalidad de seguimiento clínico, la validación visual completa de los campos OTP y la evaluación de idioma y accesibilidad. Asimismo, quedaron pendientes las pruebas específicas de revocación de acceso con sesión activa y comparación de interfaces con los prototipos Figma.

Los resultados corresponden al control de calidad interno realizado manualmente en un dispositivo físico. No constituyen una certificación integral de la aplicación ni una validación con usuarios externos.

El registro detallado de los casos, las condiciones de ejecución y las limitaciones se encuentra en el [README de evidencias](./README.md).

## 4.2.3.9. Team Collaboration Insights during Sprint

| Integrante | Aporte acreditado | Evidencia |
| --- | --- | --- |
| Ghiou Justinn Mauricio Silva | Ejecución y documentación de pruebas funcionales y visuales de Kotlin en dispositivo físico Android, evaluación de los perfiles ganadero y veterinario, validación de recorridos de autenticación, gestión ganadera, visitas e incremento clínico, registro de resultados y limitaciones. | Casos KQ-01 a KQ-16, capturas de pantalla y matriz de resultados. |

## 3.1.4. Mobile Applications UX/UI Design

### Evaluación visual y de usabilidad

Se revisaron los componentes de navegación, filtros de inventario, selección de horarios y opciones de configuración disponibles en la aplicación móvil.

| Caso | Alcance | Resultado observado | Estado |
| --- | --- | --- | --- |
| KQ-13 | Formularios y selector de horario | Introducción manual y almacenamiento del horario confirmados; alineación visual de los campos OTP pendiente de acreditación. | Blocked |
| KQ-14 | Filtros y navegación | Filtros y controles de retroceso operativos en ambos perfiles; gesto predictivo no verificado. | Pass |
| KQ-15 | Idioma y accesibilidad | Cambio de idioma no identificado; tamaño de fuente ampliado no evaluado. | Blocked |
| KQ-16 | Comparación con Figma | Comparación individual con los prototipos pendiente. | Not Run |

![Selector de horario](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-13-time-picker.png)

**Figura KQ-13.** Componente de selección de horario utilizado durante la programación de visitas veterinarias. Fecha: 02/12/2026. Versión de referencia: Kotlin v1.0.3.

![Filtros del inventario ganadero](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-14-filters.png)

**Figura KQ-14A.** Filtros del inventario desde el perfil ganadero. Fecha: 02/12/2026. Versión de referencia: Kotlin v1.0.3.

![Filtros del inventario veterinario](../../../../assets/images/capitulo-4/tb2/kotlin-device-qa/KQ-14-vet-filters.png)

**Figura KQ-14B.** Filtros del inventario desde el perfil veterinario. Fecha: 02/12/2026. Versión de referencia: Kotlin v1.0.3.

La evaluación permitió comprobar los controles de navegación y filtrado utilizados durante las pruebas. Asimismo, se confirmó el funcionamiento del selector de horario durante la programación de visitas veterinarias.

Sin embargo, no se acredita una validación completa de la alineación visual de los campos OTP, la accesibilidad ni la correspondencia visual con los prototipos Figma.
