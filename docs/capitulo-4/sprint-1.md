<div align="justify">

### 4.2. Landing Page, Services & Applications Implementation

Esta sección presenta la implementación de la landing page, los servicios del backend y la aplicación móvil de ANITEC. El trabajo se organiza por sprints e incluye planificación, desarrollo, pruebas, documentación y evidencias de ejecución y despliegue.

#### 4.2.1. Sprint 1

El primer sprint comprende la presentación pública de ANITEC, el diseño de interfaces y el desarrollo inicial de cuentas, sesiones y gestión del inventario. Las evidencias incluyen la landing page publicada, pruebas locales del backend y su despliegue en Render con una comprobación de inicio de sesión. La integración con la aplicación móvil permanece pendiente.

##### 4.2.1.1. Sprint Planning 1

| Elemento | Registro |
| --- | --- |
| Sprint | Sprint 1 |
| Fecha | Sin registro de reunión |
| Hora | Sin registro de reunión |
| Lugar | Sin registro de reunión |
| Preparado por | Equipo NOVATICK (documentación) |
| Asistentes | Sin lista histórica de asistencia |
| Review anterior | Primer sprint |
| Retrospectiva anterior | Primer sprint |
| Sprint Goal | Presentar ANITEC y habilitar el acceso del ganadero y la gestión básica de animales. Demostración: acceder y consultar la ficha de un animal. |
| Velocidad | Referencia de planificación de 31 puntos por sprint. Velocidad medida sin registro. |
| Sum of Story Points | 32 puntos planificados. US30, US01–US04, US25–US28 y TS01. |

[Registro histórico del Sprint 1](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/5948169).

##### 4.2.1.2. Aspect Leaders and Collaborators

El registro histórico concentra la API y despliegue en Jorge, la landing en Richard y el diseño y la documentación en Johan. L indica liderazgo documentado. C indica colaboración y C* colaboración propuesta.

<div class="sprint-roster">

| Team Member | GitHub Username | Landing | API e inventario | Diseño y móvil | Informe |
| --- | --- | --- | --- | --- | --- |
| Jorge Brayan Ayala Fernández | jorgeayaladev | - | L | C | - |
| Johan Yonel León Morales | TheCap213 | - | - | L | L |
| Richard Enrique Lozano León | AikoLz | L | - | - | C |
| Ghiou Justinn Mauricio Silva | Justinn2006 | - | - | C* | - |
| Edgar Alexander Mauricio Montes Zamora | Zenkit0 | - | C* | - | - |

</div>

##### 4.2.1.3. Sprint Backlog 1

El primer incremento reúne identidad, inventario, API y presentación del producto. T01–T15 y sus responsables constan en el registro del Sprint 1. Los códigos S1-R identifican la descomposición reconstruida.

Todas las horas de esta tabla son estimaciones retrospectivas para planificación. En los registros consultados no constan estimaciones originales por tarea.

<div class="sprint-backlog">

**Sprint 1 · Descomposición por tarea**

| User Story ID | Title | Task ID | Title / Description | Estimation (Hours) | Assigned To | Status |
| --- | --- | --- | --- | --- | --- | --- |
| US30 | Consultar presentación de ANITEC | T01 | Implementar y publicar la landing page. | 6 | Richard | Publicación acreditada |
| US30 | Consultar presentación de ANITEC | T02 | Documentar navegación, enlaces y adaptación móvil. | 4 | Johan | Evidencia histórica. QA TB2 en 4.2.1.5 |
| US25 | Registrar cuenta | T03 | Implementar registro de cuenta. T03 también abarcaba US26. | 6 | Jorge | Código disponible |
| US26 | Verificar correo electrónico | S1-R16 | Separar verificación de correo y sus escenarios de revisión. | 6 | Jorge (propuesta) | Validación por acreditar |
| US27 | Iniciar sesión | T04 | Implementar inicio de sesión. T04 también abarcaba US28. | 5 | Jorge | Inicio comprobado |
| US28 | Cerrar sesión | S1-R17 | Revisar invalidación de sesión y reunir evidencia de cierre. | 4 | Jorge (propuesta) | Evidencia por acreditar |
| US01 | Registrar animal | T05 | Implementar formulario y persistencia de animales en la API. | 6 | Jorge | Código disponible |
| US02 | Consultar inventario de animales | T06 | Comprobar consulta del inventario. T06 también abarcaba US03. | 5 | Jorge | Prueba local documentada |
| US03 | Consultar ficha del animal | S1-R18 | Separar comprobación de la ficha de un animal en la API. | 4 | Jorge (propuesta) | Prueba local documentada |
| US04 | Actualizar datos del animal | T07 | Actualizar datos del animal y verificar el resultado persistido. | 5 | Jorge | Prueba local documentada |
| TS01 | Proveer operaciones de la API con control de acceso | T08 | Restringir acceso a operaciones y comprobar el rechazo anónimo. | 6 | Jorge | Rechazo anónimo acreditado |
| TS01 | Proveer operaciones de la API con control de acceso | T09 | Configurar la documentación Swagger y comprobar su acceso. | 4 | Jorge | Swagger disponible |
| US01–US04, US25–US28 | Inventario e identidad | T10 | Diseñar los mock-ups del acceso y la gestión del inventario. | 8 | Johan | Diseño acreditado |
| US25–US28 | Identidad y acceso | T11 | Preparar interfaces móviles para el acceso y su integración REST. | 8 | Jorge | En curso en el Sprint 1 |
| US01–US04 | Gestión de inventario | S1-R19 | Separar la integración de pantallas de inventario con la API. | 8 | Jorge (propuesta) | Integración pendiente en el Sprint 1 |
| US01–US04, US25–US28 | Inventario e identidad | T12 | Contrastar navegación móvil y pantallas con los mock-ups. | 4 | Justinn (propuesto) | Sin confirmación histórica |
| TS01 | Proveer operaciones de la API con control de acceso | T13 | Desplegar el backend y acreditar una operación de acceso. | 6 | Jorge | Despliegue e inicio acreditados |
| TS01 | Proveer operaciones de la API con control de acceso | T14 | Revisar acceso público y evidencia de despliegue. | 4 | Edgar (propuesto) | Colaboración sin confirmar |
| Transversal | Trabajo del incremento | T15 | Consolidar el registro de desarrollo y evidencias del sprint. | 6 | Johan | En curso en el Sprint 1 |

</div>

Los **32 puntos** representan el alcance planificado. La evidencia y las propuestas de colaboración corresponden al periodo del Sprint 1.

##### 4.2.1.4. Development Evidence for Sprint Review

###### Landing Page

La landing page se implementó con HTML, CSS y JavaScript. Presenta la propuesta de valor, las funciones principales, los perfiles de ganadero y veterinario y los pasos generales de uso.

El archivo `index.html` contiene la estructura, `styles.css` define la presentación y adaptación a distintas pantallas, y `script.js` controla el menú móvil y las ventanas informativas.

Repositorio: [ANITEC Website](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-website)

Los contenidos definitivos de términos de uso, política de privacidad y contacto permanecen pendientes. Actualmente, estas opciones muestran avisos informativos.

###### Backend

El backend se desarrolla con Java 21 y Spring Boot. Utiliza PostgreSQL e incluye módulos de identidad y acceso, gestión del ganado, vinculación veterinaria, atención veterinaria y suscripciones.

| Área               | Desarrollo identificado en el código                                                                    |
| ------------------ | ------------------------------------------------------------------------------------------------------- |
| Identidad y acceso | Registro de cuentas, verificación de correo, inicio de sesión, renovación de tokens y cierre de sesión. |
| Gestión del ganado | Registro de animales, consulta del inventario y de sus fichas, y actualización de datos.                |
| Control de acceso  | Validación de autenticación y permisos para ejecutar operaciones.                                       |
| Persistencia       | Almacenamiento en PostgreSQL y migraciones para crear y actualizar tablas.                              |
| Documentación      | Configuración de Swagger para consultar y probar las operaciones.                                       |

![Organización del código del backend](../../assets/images/capitulo-4/sprint-1/backend/backend-project-structure.png)

Repositorio: [ANITEC Platform](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform)

El repositorio también incluye avances de vinculación veterinaria, atención veterinaria y suscripciones, previstos para los siguientes sprints. Los pagos permanecen simulados y el envío de notificaciones push está pendiente de implementación.

La conexión entre el backend y las pantallas móviles permanece pendiente.

##### 4.2.1.5. Testing Suite Evidence for Sprint Review

El Sprint 1 conserva su evidencia manual contemporánea. Los resultados automatizados del TF para identidad y ganado se indican en 4.2.3.5 con sus versiones, sin trasladar esos resultados al cierre histórico del Sprint 1.

###### Landing Page

Se realizaron pruebas manuales sobre la landing page publicada, utilizando una vista de escritorio y una vista móvil simulada en el navegador.

| Código | Prueba                                    | Resultado observado                                            | Estado   |
| ------ | ----------------------------------------- | -------------------------------------------------------------- | -------- |
| LP01   | Acceder a la dirección pública            | La página carga su contenido, imágenes y estilos.              | Conforme |
| LP02   | Navegar entre secciones                   | Los enlaces permiten acceder a las secciones correspondientes. | Conforme |
| LP03   | Consultar la página en una pantalla móvil | El contenido se adapta a una distribución vertical.            | Conforme |
| LP04   | Utilizar el menú móvil                    | El menú permite abrir, cerrar y seleccionar enlaces.           | Conforme |
| LP05   | Abrir y cerrar las ventanas informativas  | Los avisos se muestran y pueden cerrarse.                      | Conforme |

LP05 comprueba el funcionamiento de las ventanas. Los contenidos definitivos de los avisos legales y de contacto permanecen pendientes.

###### Evidencia LP01 - Acceso a la página pública

![LP01 - Landing page publicada](../../assets/images/capitulo-4/sprint-1/landing/landing-desktop-deployed.png)

###### Evidencia LP02 - Navegación entre secciones

La captura muestra la sección Funciones después de seleccionar su enlace.

![LP02 - Navegación hacia Funciones](../../assets/images/capitulo-4/sprint-1/landing/landing-navigation-functions.png)

###### Evidencia LP03 - Adaptación a pantalla móvil

![LP03 - Adaptación a pantalla móvil](../../assets/images/capitulo-4/sprint-1/landing/landing-mobile-responsive.png)

###### Evidencia LP04 - Menú móvil

![LP04 - Menú móvil desplegado](../../assets/images/capitulo-4/sprint-1/landing/landing-mobile-menu.png)

###### Evidencia LP05 - Ventana informativa de contacto

![LP05 - Aviso informativo de contacto](../../assets/images/capitulo-4/sprint-1/landing/landing-contact-notice.png)

###### Backend

Se realizaron pruebas manuales mediante Swagger con datos de demostración. Las pruebas BE01 a BE05 corresponden al entorno local y BE06 al backend desplegado en Render.

| Código | Prueba                                              | Resultado observado                                                                     | Estado   |
| ------ | --------------------------------------------------- | --------------------------------------------------------------------------------------- | -------- |
| BE01   | Iniciar sesión con credenciales válidas             | Respuesta 200 y mensaje de sesión iniciada.                                             | Conforme |
| BE02   | Consultar el inventario de animales                 | Respuesta 200 con el listado de animales.                                               | Conforme |
| BE03   | Consultar la ficha de un animal                     | Respuesta 200 con sus datos y registros relacionados.                                   | Conforme |
| BE04   | Actualizar los datos de un animal                   | Respuesta 200 y mensaje de animal actualizado.                                          | Conforme |
| BE05   | Consultar el catálogo de especies sin autenticación | Respuesta 401 con mensaje de usuario no autenticado o sesión expirada.                  | Conforme |
| BE06   | Iniciar sesión desde el backend público             | Respuesta 200 y sesión iniciada para una cuenta de demostración con perfil veterinario. | Conforme |

###### Evidencia BE01 - Inicio de sesión

![BE01 - Inicio de sesión exitoso](../../assets/images/capitulo-4/sprint-1/backend/backend-login-test.png)

###### Evidencia BE02 - Consulta del inventario

![BE02 - Consulta del inventario de animales](../../assets/images/capitulo-4/sprint-1/backend/backend-list-animals-test.png)

###### Evidencia BE03 - Consulta de la ficha del animal

![BE03 - Consulta de la ficha de un animal](../../assets/images/capitulo-4/sprint-1/backend/backend-animal-detail-test.png)

###### Evidencia BE04 - Actualización del animal

La respuesta confirma la actualización y muestra el nombre modificado.

![BE04 - Actualización de un animal](../../assets/images/capitulo-4/sprint-1/backend/backend-update-animal-test.png)

###### Evidencia BE05 - Control de acceso

La solicitud sin autenticación fue rechazada con una respuesta 401.

![BE05 - Rechazo de una consulta sin autenticación](../../assets/images/capitulo-4/sprint-1/backend/backend-access-denied-test.png)

La evidencia BE06 se presenta en el apartado 4.2.1.8. Estas pruebas comprueban las operaciones indicadas y no incluyen la integración con la aplicación móvil.

###### Revisión TB2 de la landing pública

El 2 de diciembre de 2026, Richard Lozano verificó la landing de ANITEC en Chrome de escritorio y registró vistas desde un celular. En la revisión documental se confirmó HTTP 200, contenido en español y las anclas principales.

| Caso | Estado | Alcance observado |
| --- | --- | --- |
| LD-01 | Aprobado | Carga inicial y recursos principales visibles. |
| LD-02 | Parcial | Inicio y Sobre ANITEC visibles en móvil. Quedan por comprobar las dimensiones efectivas, el desplazamiento y el menú. |
| LD-03 | Pendiente | Sin ejecución en tablet acreditada. |
| LD-04 | Fallido | Las anclas verificadas funcionan. Contacto muestra indisponibilidad y no se observó control de descarga. |
| LD-05 | Fallido | La página abre en español y carece de selector visible. La sesión original no acredita el idioma de Chrome. |
| LD-06 | Aprobado en alcance limitado | Foco en el enlace de salto y el logotipo, y activación del salto con teclado. |

<figure style="text-align:center;">
  <img src="../../assets/images/capitulo-4/tb2/landing-distribution/landing-mobile-about.webp" alt="Inicio de ANITEC en móvil" style="display:inline-block;width:auto;height:77mm;margin:0 2mm;" />
  <img src="../../assets/images/capitulo-4/tb2/landing-distribution/landing-mobile-home.webp" alt="Sección Sobre ANITEC en móvil" style="display:inline-block;width:auto;height:77mm;margin:0 2mm;" />
  <figcaption>Landing de ANITEC en móvil. Izquierda, inicio. Derecha, Sobre ANITEC. Capturas de Richard Lozano, 02/12/2026.</figcaption>
</figure>

[Registro de Richard](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/blob/14871b71ce7a6dc1b60b31661d458a5d13dfd852/docs/evidence/tb2/landing-distribution/README.md).

##### 4.2.1.6. Execution Evidence for Sprint Review

###### Landing Page

La landing page se encuentra publicada en GitHub Pages. Las capturas del apartado 4.2.1.5 muestran su ejecución en escritorio y vista móvil simulada.

Sitio publicado: [ANITEC Landing Page](https://upc-pre-202620-1acc0238-13980-novatick.github.io/anitec-website/)

###### Backend

El backend se ejecutó inicialmente en el entorno local, donde se comprobaron las operaciones descritas en el apartado 4.2.1.5. Posteriormente, se desplegó en Render y se verificó el inicio de sesión desde su dirección pública.

Las evidencias del entorno desplegado se presentan en el apartado 4.2.1.8.

##### 4.2.1.7. Services Documentation Evidence for Sprint Review

El backend utiliza Swagger para documentar sus servicios. Esta interfaz permite consultar métodos HTTP, rutas, datos requeridos y respuestas, además de ejecutar solicitudes de prueba.

Las operaciones se agrupan en autenticación, cuentas, animales, fincas, especies, vinculaciones, invitaciones, visitas, atenciones, suscripciones, notificaciones y administración.

Para el Sprint 1 se consideran principalmente las operaciones de cuentas, sesiones y gestión del inventario. La documentación también incluye operaciones adelantadas de otros sprints.

![Documentación de los servicios del backend en Swagger](../../assets/images/capitulo-4/sprint-1/backend/backend-swagger-overview.png)

Documentación pública: [Swagger UI de ANITEC](https://anitec-platform.onrender.com/swagger-ui/index.html)

##### 4.2.1.8. Software Deployment Evidence for Sprint Review

###### Landing Page

La landing page se publicó en GitHub Pages mediante archivos estáticos de HTML, CSS, JavaScript e imágenes. La evidencia LP01 del apartado 4.2.1.5 muestra su acceso desde la dirección pública.

Sitio desplegado: [ANITEC Landing Page](https://upc-pre-202620-1acc0238-13980-novatick.github.io/anitec-website/)

###### Backend

El backend se desplegó en Render. La siguiente captura muestra el estado de despliegue exitoso y el inicio de la aplicación.

![Despliegue exitoso del backend en Render](../../assets/images/capitulo-4/sprint-1/backend/backend-render-deployment.png)

###### Evidencia BE06 - Inicio de sesión en Render

Se ejecutó una solicitud de inicio de sesión desde Swagger con una cuenta de demostración de perfil veterinario.

![Solicitud de inicio de sesión en el backend público](../../assets/images/capitulo-4/sprint-1/backend/backend-public-login-request.png)

La operación devolvió una respuesta HTTP 200 y el mensaje de sesión iniciada, comprobando esta operación en el entorno desplegado.

![Respuesta exitosa del inicio de sesión en Render](../../assets/images/capitulo-4/sprint-1/backend/backend-public-swagger.png)

- Servicio desplegado: [ANITEC Backend](https://anitec-platform.onrender.com)
- Documentación pública: [Swagger UI](https://anitec-platform.onrender.com/swagger-ui/index.html)

##### 4.2.1.9. Team Collaboration Insights during Sprint

El equipo utiliza GitHub para registrar los cambios del informe y organizar su integración mediante ramas. Las capturas presentan la actividad del repositorio, las contribuciones registradas y la relación entre las ramas.

###### Actividad del repositorio

![Actividad del repositorio del informe](../../assets/images/capitulo-4/sprint-1/collaboration/report-contributions-overview.png)

###### Contribuciones por integrante

![Contribuciones registradas por integrante](../../assets/images/capitulo-4/sprint-1/collaboration/report-contributors.png)

Las estadísticas corresponden a los commits incluidos en main durante el periodo mostrado y excluyen los commits de merge. No reflejan todos los cambios pendientes de integrar desde develop ni las contribuciones de los repositorios de la landing page y el backend.

###### Ramas e integración

![Historial de ramas e integraciones](../../assets/images/capitulo-4/sprint-1/collaboration/report-network-graph.png)

El gráfico vincula las ramas de trabajo con las ramas de integración. Los commits del informe respaldan la documentación de la landing y del incremento inicial. [Evidencia de la landing](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/efcb540) · [Registro del Sprint 1](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/commit/5948169).

</div>
