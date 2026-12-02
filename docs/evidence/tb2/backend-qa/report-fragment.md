# Fragmento para integración en informe — TB2 (`backend-qa`)

## §4.2.2.3 US18 — Cierre de aceptación y autorización por vínculo veterinario

Durante la fase de verificación `backend-qa` de TB2 sobre el servicio en entorno de pruebas (`https://anitec-staging.onrender.com/api/v1/`, referencia Backend v1.0.1), se inició la preparación de escenarios de prueba para validar el control de acceso basado en vínculos veterinarios (US18) utilizando cuentas de prueba y datos sintéticos con los alias `GAN-A`, `GAN-B` y `VET-A`. Los endpoints consultados operan correctamente; a continuación se documentan las evidencias disponibles en `../../../../assets/images/capitulo-4/tb2/backend-qa/` para la preparación de roles y datos base, quedando pendientes de ejecución y captura formal las etapas de autorización previa al vínculo, invitación/aceptación, consulta autorizada, revocación (`DELETE /vet-links/{linkId}`), comprobación post-revocación, control de sesión de `VET-A` y aislamiento entre ganaderos.

| Caso | Alcance US18 | Acción prevista | Resultado esperado | Estado actual | 
| ----- | ----- | ----- | ----- | ----- | 
| `BQ-03` | Acceso previo al vínculo | `VET-A` consulta animal de `GAN-A` sin vínculo | `403` (sin vínculo) | Not Run | 
| `BQ-04` | Invitación y aceptación | `GAN-A` invita a `VET-A` y `VET-A` acepta | Invitación `201` y aceptación `200` (vínculo activo) | Not Run | 
| `BQ-05` | Lectura autorizada | `VET-A` consulta animal de `GAN-A` e inventario | `200` y animal visible | Not Run | 
| `BQ-06` | Aislamiento sin vínculo | `VET-A` consulta animal de `GAN-B` y listado | `403` y animal de `GAN-B` fuera del listado | Not Run | 
| `BQ-07` | Revocación de vínculo | `GAN-A` revoca vínculo vía `DELETE /vet-links/{linkId}` | `200` según contrato y vínculo revocado | Not Run | 
| `BQ-08` | Lectura post-revocación | `VET-A` reintenta lectura y listado con igual sesión | `403` y animal de `GAN-A` ausente del listado | Not Run | 
| `BQ-09` | Continuidad de sesión | `VET-A` consulta su perfil propio con igual sesión | `200` (sesión vigente sin exponer JWT) | Not Run | 
| `BQ-10` | Aislamiento de propietarios | `GAN-A` intenta consultar y editar animal de `GAN-B` | Acceso denegado y datos de `GAN-B` intactos | Not Run | 

### Evidencias de preparación de cuentas y fixtures (`GAN-A`, `GAN-B`, `VET-A`)

![Registro inicial de GAN-A](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-02-00-ganaderoA-register.png)

*Figura 4.2.2.3-1. Registro de cuenta de prueba para `GAN-A` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Muestra la ejecución operativa del endpoint de registro para crear el usuario ganadero de prueba `GAN-A` sin exponer datos sensibles.*

![Inicio de verificación de GAN-A](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-02-01-ganaderoA-verify.png)

*Figura 4.2.2.3-2. Solicitud/inicio de verificación de cuenta para `GAN-A` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Evidencia el paso previo a la validación del código de verificación para activar la cuenta de `GAN-A`.*

![Confirmación de código de verificación de GAN-A](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-02-02-ganaderoA-code.png)

*Figura 4.2.2.3-3. Confirmación de código de verificación de `GAN-A` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Confirma que el flujo de verificación de cuenta responde correctamente para habilitar la autenticación de `GAN-A`.*

![Inicio de sesión de GAN-A](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-02-03-ganaderoA-login.png)

*Figura 4.2.2.3-4. Autenticación (`login`) de `GAN-A` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Muestra la respuesta operativa del endpoint de inicio de sesión para obtener la sesión de `GAN-A` (sin mostrar tokens ni credenciales).*

![Creación de finca para GAN-A](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-02-04-ganaderoA-new-finca.png)

*Figura 4.2.2.3-5. Creación de finca asociada a `GAN-A` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Evidencia el alta de una finca de prueba para `GAN-A` como contexto previo al registro de animales.*

![Consulta de especies por GAN-A](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-02-05-ganaderoA-view-species.png)

*Figura 4.2.2.3-6. Consulta de catálogo de especies desde la sesión de `GAN-A` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Confirma que el endpoint de consulta de especies devuelve datos operativos para seleccionar el tipo de animal.*

![Registro de animal propio de GAN-A](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-02-06-ganaderoA-new-animal.png)

*Figura 4.2.2.3-7. Creación de animal sintético de `GAN-A` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Muestra el registro exitoso de un animal propio de `GAN-A` dentro de su finca para las pruebas de autorización y vínculo.*

![Listado de animales de GAN-A](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-02-07-ganaderoA-animals.png)

*Figura 4.2.2.3-8. Listado de animales de `GAN-A` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Verifica que el animal registrado por `GAN-A` aparece en su inventario propio.*

![Registro de observación en animal de GAN-A](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-02-08-ganaderoA-animal-observation.png)

*Figura 4.2.2.3-9. Registro de observación sobre el animal de `GAN-A` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Evidencia una operación adicional sobre el recurso animal del propietario `GAN-A` con respuesta operativa del endpoint.*

![Cierre de sesión de GAN-A](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-02-09-ganaderoA-logout.png)

*Figura 4.2.2.3-10. Cierre de sesión (`logout`) de `GAN-A` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Muestra la ejecución del cierre de sesión al concluir la secuencia inicial de `GAN-A`.*

![Registro inicial de GAN-B](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-03-00-ganaderoB-register.png)

*Figura 4.2.2.3-11. Registro de cuenta de prueba para `GAN-B` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Prepara el segundo ganadero independiente (`GAN-B`) para validar aislamiento de recursos y vínculos.*

![Inicio de verificación de GAN-B](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-03-01-ganaderoB-verify.png)

*Figura 4.2.2.3-12. Inicio de verificación de cuenta para `GAN-B` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Registra el inicio del proceso de verificación de `GAN-B` con respuesta operativa.*

![Confirmación de código de verificación de GAN-B](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-03-02-ganaderoB-code.png)

*Figura 4.2.2.3-13. Confirmación de código de verificación de `GAN-B` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Confirma la validación del código para activar la cuenta de `GAN-B`.*

![Inicio de sesión de GAN-B](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-03-03-ganaderoB-login.png)

*Figura 4.2.2.3-14. Autenticación (`login`) de `GAN-B` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Muestra el inicio de sesión operativo para `GAN-B` sin exponer credenciales ni tokens.*

![Creación de finca para GAN-B](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-03-04-ganaderoB-new-finca.png)

*Figura 4.2.2.3-15. Creación de finca asociada a `GAN-B` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Evidencia la creación de la finca propia de `GAN-B` para aislar sus registros de los de `GAN-A`.*

![Registro de animal propio de GAN-B](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-03-05-ganaderoB-new-animal.png)

*Figura 4.2.2.3-16. Creación de animal sintético de `GAN-B` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Registra un animal propio de `GAN-B` utilizado como recurso de tercero en las pruebas de aislamiento.*

![Registro de observación en animal de GAN-B](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-03-06-ganaderoB-animal-observation.png)

*Figura 4.2.2.3-17. Registro de observación sobre el animal de `GAN-B` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Muestra la ejecución de una observación sobre el animal de `GAN-B` con respuesta operativa del endpoint.*

![Cierre de sesión de GAN-B](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-03-07-ganaderoB-logout.png)

*Figura 4.2.2.3-18. Cierre de sesión (`logout`) de `GAN-B` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Documenta el cierre de sesión de `GAN-B` tras completar su secuencia inicial.*

![Registro inicial de VET-A](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-04-00-veterinarioA-register.png)

*Figura 4.2.2.3-19. Registro de cuenta de prueba para `VET-A` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Crea el usuario veterinario `VET-A` que será empleado en las pruebas de invitación, aceptación y autorización de US18.*

![Inicio de verificación de VET-A](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-04-01-veterinarioA-verify.png)

*Figura 4.2.2.3-20. Inicio de verificación de cuenta para `VET-A` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Evidencia el inicio de verificación de `VET-A` con respuesta operativa.*

![Confirmación de código de verificación de VET-A](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-04-02-veterinarioA-code.png)

*Figura 4.2.2.3-21. Confirmación de código de verificación de `VET-A` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Muestra la validación del código de verificación de `VET-A` para dejar la cuenta lista para iniciar sesión y participar en los vínculos.*

## §4.2.3.5 Pruebas CI

No se incorporan nuevas ejecuciones de workflows de CI en este corte; se mantiene como referencia el reporte de aprobación previa del backend (577 pruebas aprobadas según el informe v0.9) y se deja constancia de que la verificación de desglose final de pruebas en Kotlin y nuevas ejecuciones CI quedan pendientes de consolidar en los registros correspondientes.

## §4.2.3.6 Ejecución API

Se avanzó en la preparación de datos de prueba y ejecución de operaciones sobre los endpoints del entorno de staging (`https://anitec-staging.onrender.com/api/v1/`), confirmando la disponibilidad operativa de los endpoints probados hasta el momento. Las capturas disponibles corresponden a los flujos de registro, verificación, inicio de sesión, gestión de fincas/especies/animales y registro de observaciones de `GAN-A` y `GAN-B`, junto con el registro y verificación inicial de `VET-A`, restando completar y documentar los casos de autorización y denegación de `BQ-03` a `BQ-10`.

| ID | Operación / Alcance | Resultado esperado | Estado actual | 
| ----- | ----- | ----- | ----- | 
| `BQ-02` | Preparación de cuentas y fixtures (`GAN-A`, `GAN-B`, `VET-A`) | Cuentas y animales sintéticos creados según contrato | Not Run (evidencia parcial en captura) | 
| `BQ-03`–`BQ-06` | Autorización veterinaria previa, vínculo, lectura y listado | `403` inicial, `201`/`200` en vínculo, `200` en lectura y `403`/exclusión en tercero | Not Run | 
| `BQ-07`–`BQ-09` | Revocación, verificación posterior y control de sesión | `200` en revocación, `403`/exclusión posterior y `200` en perfil | Not Run | 
| `BQ-10` | Aislamiento entre ganaderos sobre animal de `GAN-B` | Denegación de acceso y preservación de datos | Not Run | 

## §4.2.3.7 Contratos

Las pruebas se alinean con los contratos oficiales de la versión `v1.0.1` (`openapi.yaml` y `mobile-integration.md`), verificando métodos, rutas relativas, estructuras de solicitud/respuesta y códigos HTTP esperados para autenticación, fincas, especies, animales, vínculos veterinarios y perfil de usuario, manteniendo los identificadores sanitizados mediante alias (`GAN-A`, `GAN-B`, `VET-A`) y sin exponer credenciales ni tokens.

## §4.2.3.8 Health/Swagger

Se cuenta con capturas de la documentación interactiva en Swagger (`https://anitec-staging.onrender.com/api-docs/`), con los endpoints operativos en el entorno consultado; queda pendiente registrar formalmente la respuesta `200` del endpoint de Health especificado en el contrato junto con la fecha y hora exacta de dicha comprobación.

![Vista inicial de Swagger en entorno de pruebas](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-01-00-swagger.png)

*Figura 4.2.3.8-1. Vista inicial de Swagger en `backend-qa` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Muestra la interfaz de documentación de la API accesible y los endpoints disponibles en el entorno consultado.*

![Vista completa de Swagger en entorno de pruebas](../../../../assets/images/capitulo-4/tb2/backend-qa/BQ-01-01-swagger-complete.png)

*Figura 4.2.3.8-2. Vista completa de Swagger en `backend-qa` (2 de diciembre de 2026, Backend v1.0.1, rol QA). Evidencia el despliegue completo de operaciones documentadas en Swagger para el servicio bajo prueba.*

## §4.2.3.9 Colaboración

El aporte realizado en esta etapa consiste en estructurar el registro de evidencias `backend-qa` y el fragmento académico para TB2, documentar la preparación de cuentas y fixtures de `GAN-A`, `GAN-B` y `VET-A` con los endpoints operativos, y dejar trazabilidad explícita de los casos de autorización (`BQ-03` a `BQ-10`) y comprobaciones pendientes para su posterior consolidación en la rama `docs/tb2-backend-qa` y el informe general.

## Referencias

* Especificación OpenAPI oficial v1.0.1 (`docs/api/openapi.yaml`) y guía de integración móvil (`docs/api/mobile-integration.md`), repositorio `anitec-platform`.

* Informe de revisión v0.9 y lineamientos de tarea TB2 (`01_Jorge_Backend_QA.md`), proyecto ANITEC — NOVATICK (UPC 1ACC0238, NRC 13980).