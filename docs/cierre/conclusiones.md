<div align="justify">

## Conclusiones

- La investigación de usuarios y el análisis de requisitos permitieron orientar ANITEC hacia la gestión de información ganadera y la coordinación con veterinarios. Las historias de usuario y el Product Backlog organizaron estas necesidades para su desarrollo progresivo.

- El modelado del dominio permitió definir cinco contextos con responsabilidades diferenciadas: gestión del ganado, atención veterinaria, vinculación veterinaria, suscripciones e identidad y acceso. Este diseño sirve como referencia para revisar y mejorar la implementación.

- Durante TB1 se elaboraron wireframes, mock-ups, diagramas de navegación y un prototipo interactivo en Figma. Estos recursos permiten representar los recorridos de ganaderos y veterinarios antes de completar su implementación en la aplicación móvil.

- La landing page se implementó y publicó en GitHub Pages. Las pruebas manuales comprobaron su navegación y adaptación a distintas pantallas.

- El backend incorpora operaciones de cuentas, sesiones y gestión del ganado mediante Java, Spring Boot y PostgreSQL. Las evidencias locales muestran resultados satisfactorios en el inicio de sesión, la consulta y actualización de animales y el rechazo de solicitudes sin autenticación.

- En el avance AV2, la aplicación Android incorpora acceso, gestión del ganado, vinculación y visitas mediante los servicios de ANITEC. Las pruebas contra staging comprobaron el registro y la verificación de ambos perfiles, las operaciones de animales, la aceptación de invitaciones y la consulta de una misma visita desde las cuentas de veterinario y ganadero.

- Con las solicitudes directas a staging se comprobó que el nombre editado del animal se conservó al volver a iniciar sesión y que la baja lógica cambió su estado a inactivo. Las capturas Android muestran los recorridos de vinculación y visitas de ganadero y veterinario, así como el formulario de registro de animales.

- El TF documenta Backend v1.0.1 y Android v1.0.3. La regresión de backend incluye revocación y denegación con una sesión veterinaria vigente. Está pendiente completar la trazabilidad de ese escenario en la APK y registrar la aceptación formal de las historias del Sprint 2.

- Las pruebas con la APK, HTTP, CI y repositorios controlados cubren alcances diferentes. La validación externa con usuarios, la evaluación de conectividad en campo y el cliente Flutter requieren evidencias adicionales.

## Recomendaciones

- Contrastar las hipótesis H1–H5 en sesiones por segmento y registrar las tareas, métricas y severidades del Anexo E. Las fichas de descubrimiento y el QA técnico tienen otro propósito.
- Al evaluar el uso en campo, comparar señal estable, intermitente y modo avión. Priorizar la consulta local autorizada según los resultados y las condiciones de privacidad.
- Consolidar el acta de aceptación del Sprint 3, la evidencia de autorización de US18 en dispositivos y la trazabilidad de distribución antes del cierre definitivo.

</div>
