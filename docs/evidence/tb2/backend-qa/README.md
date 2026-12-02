# Registro de Evidencias — TB2: API REST y Seguridad (`backend-qa`)

## 1. Metadatos y entorno de ejecución

- **Responsable:** Jorge Brayan Ayala Fernández
- **Rama de trabajo:** `docs/tb2-backend-qa`
- **Fecha y hora de ejecución (Lima, UTC-5):** 2 de diciembre de 2026 (hora exacta de capturas por confirmar en metadatos locales; consulta generada a las 18:20 Lima)
- **Versión de servicio / referencia:** Backend v1.0.1 (`4aec10c7f06606b4702c6d4ed65bf377d04fde26`), OpenAPI v1.0.1 (`docs/api/openapi.yaml`), informe de referencia v0.9
- **Entorno / URL:** Swagger / API staging en `https://anitec-staging.onrender.com/api-docs/` y `https://anitec-staging.onrender.com/api/v1/` (según contrato y capturas `BQ-01-xx`)
- **Dispositivo / SO / Herramienta:** Estación Windows con carpeta de evidencias `assets/images/capitulo-4/tb2/backend-qa` (origen indicado en `tb2\backend-qa`) y cliente Swagger / API (`all endpoints working` según indicación del operador)
- **Fuente de versión:** Instrucciones de tarea `01_Jorge_Backend_QA.md` (ANITEC — NOVATICK, UPC 1ACC0238, NRC 13980) y capturas disponibles en `assets/images/capitulo-4/tb2/backend-qa`

## 2. Resumen de resultados y limitaciones

- **Estado general:** Avance parcial con flujo base de registro/verificación/login, creación de fincas/animales/observaciones y cierre de sesión capturado para `ganaderoA` y `ganaderoB`, más registro/verificación de `veterinarioA`. La matriz formal de autorización `BQ-01` a `BQ-10` requiere completar la ejecución ordenada y verificación explícita de denegaciones (`403`), revocación (`DELETE /vet-links/{linkId}`), continuidad de sesión y aislamiento entre ganaderos.
- **Conteo orientativo sobre matriz BQ-01–BQ-10:**
  - **Pass:** `0` (ningún caso de la matriz `BQ-01`–`BQ-10` está marcado como Pass sin verificar explícitamente cada condición esperada del contrato)
  - **Fail:** `0` (todos los endpoints probados responden según lo indicado)
  - **Blocked:** `0`
  - **Not Run:** `10` (pendientes de validación formal contra los criterios exactos de `BQ-01` a `BQ-10`)
- **Limitaciones y observaciones:**
  1. Se cuenta con 23 capturas (`BQ-01-00` a `BQ-04-02`), sin capturas todavía para `BQ-05` en adelante (`BQ-05` a `BQ-10`).
  2. Algunos nombres de archivo difieren de la nomenclatura sugerida en la tabla de pruebas mínimas (por ejemplo, `BQ-01-00-swagger.png` y `BQ-01-01-swagger-complete.png` frente a `BQ-01-health.png` / `BQ-01-swagger.png`, o `BQ-02-09-ganaderoA-logout.png`).
  3. Aún no se ha verificado explícitamente la continuidad de la sesión veterinaria (`VET-A`) mediante consulta de su propio perfil sin exponer JWT, ni la revocación efectiva del vínculo (`DELETE /vet-links/{linkId}`) con posterior lectura denegada (`403`) y exclusión del listado.
  4. En la estructura mostrada de `anitec-report`, los archivos están ubicados bajo `assets/images/capitulo-4/tb2/backend-qa/` (verifica que los 23 PNG estén colocados dentro de esa carpeta exacta, no solo en `assets/tb2/backend-qa/`).

## 3. Continuidad de sesión y manejo de secretos

- **Continuidad de sesión:** Para las pruebas de autorización veterinaria (`BQ-03` a `BQ-09`), se debe reutilizar una única sesión válida de `VET-A` y comprobar su vigencia consultando el perfil propio (`200`) sin exponer el token JWT ni registrar cabeceras `Authorization`, contraseñas, códigos OTP, correos reales o IDs privados. Si el token caduca durante la secuencia, debe reiniciarse el recorrido desde el inicio y registrarse como un nuevo intento.
- **Sanitización:** Todos los identificadores en documentación académica se representan mediante alias constantes (`GAN-A`, `GAN-B`, `VET-A`, `ANIMAL-A`, `ANIMAL-B`).

## 4. Trazabilidad de capturas en `assets/images/capitulo-4/tb2/backend-qa`

| Archivo en `assets/images/capitulo-4/tb2/backend-qa` | Alcance / Flujo observado en nombre | Relación con matriz BQ |
| --- | --- | --- |
| `BQ-01-00-swagger.png` | Vista inicial de Swagger | `BQ-01` (documentación / Swagger) |
| `BQ-01-01-swagger-complete.png` | Vista completa de Swagger | `BQ-01` (documentación / Swagger) |
| `BQ-02-00-ganaderoA-register.png` | Registro de `GAN-A` | `BQ-02` (preparación de cuenta `GAN-A`) |
| `BQ-02-01-ganaderoA-verify.png` | Inicio de verificación de `GAN-A` | `BQ-02` (verificación `GAN-A`) |
| `BQ-02-02-ganaderoA-code.png` | Confirmación de código de `GAN-A` | `BQ-02` (verificación `GAN-A`) |
| `BQ-02-03-ganaderoA-login.png` | Inicio de sesión de `GAN-A` | `BQ-02` (login `GAN-A`) |
| `BQ-02-04-ganaderoA-new-finca.png` | Creación de finca de `GAN-A` | `BQ-02` (fixture de finca `GAN-A`) |
| `BQ-02-05-ganaderoA-view-species.png` | Consulta de especies por `GAN-A` | `BQ-02` (catálogo / precondición animal) |
| `BQ-02-06-ganaderoA-new-animal.png` | Registro de animal de `GAN-A` | `BQ-02` (fixture animal `GAN-A`) |
| `BQ-02-07-ganaderoA-animals.png` | Listado de animales de `GAN-A` | `BQ-02` (verificación fixture animal `GAN-A`) |
| `BQ-02-08-ganaderoA-animal-observation.png` | Registro de observación en animal de `GAN-A` | Flujo complementario de `GAN-A` |
| `BQ-02-09-ganaderoA-logout.png` | Cierre de sesión de `GAN-A` | Flujo complementario de sesión `GAN-A` |
| `BQ-03-00-ganaderoB-register.png` | Registro de `GAN-B` | `BQ-02` / `BQ-10` (preparación `GAN-B`) |
| `BQ-03-01-ganaderoB-verify.png` | Inicio de verificación de `GAN-B` | `BQ-02` / `BQ-10` (verificación `GAN-B`) |
| `BQ-03-02-ganaderoB-code.png` | Confirmación de código de `GAN-B` | `BQ-02` / `BQ-10` (verificación `GAN-B`) |
| `BQ-03-03-ganaderoB-login.png` | Inicio de sesión de `GAN-B` | `BQ-02` / `BQ-10` (login `GAN-B`) |
| `BQ-03-04-ganaderoB-new-finca.png` | Creación de finca de `GAN-B` | `BQ-02` / `BQ-10` (fixture finca `GAN-B`) |
| `BQ-03-05-ganaderoB-new-animal.png` | Registro de animal de `GAN-B` | `BQ-02` / `BQ-10` (fixture animal `GAN-B`) |
| `BQ-03-06-ganaderoB-animal-observation.png` | Registro de observación en animal de `GAN-B` | Flujo complementario de `GAN-B` |
| `BQ-03-07-ganaderoB-logout.png` | Cierre de sesión de `GAN-B` | Flujo complementario de sesión `GAN-B` |
| `BQ-04-00-veterinarioA-register.png` | Registro de `VET-A` | `BQ-02` (preparación `VET-A`) |
| `BQ-04-01-veterinarioA-verify.png` | Inicio de verificación de `VET-A` | `BQ-02` (verificación `VET-A`) |
| `BQ-04-02-veterinarioA-code.png` | Confirmación de código de `VET-A` | `BQ-02` (verificación `VET-A`) |

## 5. Matriz de pruebas mínimas (`BQ-01` a `BQ-10`)

| ID | US o alcance | Método / Ruta relativa | Rol | Acción | Esperado | Obtenido real | Estado | Evidencia |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `BQ-01` | Health y Swagger / API v1 | `GET /api-docs/` y Health del contrato | Público / QA | Abrir Health del contrato y Swagger público; registrar URL, respuesta y fecha | Health `200` y documentación accesible (endpoints operativos) | Swagger capturado en `BQ-01-00-swagger.png` y `BQ-01-01-swagger-complete.png`; endpoints operativos; falta registrar respuesta explícita de Health | Not Run | `BQ-01-00-swagger.png`, `BQ-01-01-swagger-complete.png` (pendiente Health) |
| `BQ-02` | US18 / Fixtures (`GAN-A`, `GAN-B`, `VET-A`) | Rutas de auth, fincas, especies y animales según OpenAPI | `GAN-A`, `GAN-B`, `VET-A` | Registrar, verificar, autenticar y preparar animales propios para `GAN-A` y `GAN-B`, más registro/verificación de `VET-A` | Cuentas y animales sintéticos creados con códigos según contrato (sin exponer secretos) | Capturas de registro, verificación, login, fincas y animales de `GAN-A` y `GAN-B`, más registro/verificación de `VET-A`; pendiente confirmar login de `VET-A` y consolidar `BQ-02` | Not Run | `BQ-02-00` a `BQ-02-07`, `BQ-03-00` a `BQ-03-05`, `BQ-04-00` a `BQ-04-02` |
| `BQ-03` | US18 — Autorización previa al vínculo | `GET /animals/{animalId}` | `VET-A` | Consultar animal de `GAN-A` con sesión de `VET-A` antes de aceptar invitación | `403` (sin vínculo activo) | Pendiente de ejecutar y capturar con sesión activa de `VET-A` | Not Run | — |
| `BQ-04` | US18 — Invitación y aceptación | Rutas de invitación y aceptación según OpenAPI | `GAN-A`, `VET-A` | `GAN-A` invita a `VET-A` y `VET-A` acepta según contrato | Invitación `201` y aceptación `200` según contrato; vínculo activo | Pendiente de ejecutar y capturar invitación y aceptación | Not Run | — |
| `BQ-05` | US18 — Lectura autorizada | `GET /animals/{animalId}` e inventario autorizado | `VET-A` | Consultar animal de `GAN-A` e inventario autorizado con sesión de `VET-A` | `200` y animal de `GAN-A` visible | Pendiente de ejecutar y capturar | Not Run | — |
| `BQ-06` | US18 — Aislamiento de tercero sin vínculo | `GET /animals/{animalId}` y listado autorizado | `VET-A` | Con la misma sesión de `VET-A`, consultar animal de `GAN-B` y listar animales autorizados | `403` en animal de `GAN-B`; animal de `GAN-B` ausente del listado | Pendiente de ejecutar y capturar | Not Run | — |
| `BQ-07` | US18 — Revocación de vínculo | `DELETE /vet-links/{linkId}` | `GAN-A` | `GAN-A` revoca el vínculo con su JWT de propietario | `200` según contrato; vínculo revocado | Pendiente de ejecutar y capturar | Not Run | — |
| `BQ-08` | US18 — Verificación post-revocación | `GET /animals/{animalId}` y listado autorizado | `VET-A` | Repetir lectura de animal de `GAN-A` y listado usando la misma sesión de `VET-A` | `403` y animal de `GAN-A` ausente del listado | Pendiente de ejecutar y capturar | Not Run | — |
| `BQ-09` | US18 / Continuidad de sesión | Ruta de perfil propio según OpenAPI | `VET-A` | Consultar perfil propio de `VET-A` con la misma sesión | `200` (acredita sesión vigente sin exponer JWT) | Pendiente de ejecutar y capturar | Not Run | — |
| `BQ-10` | US18 / Aislamiento entre ganaderos | Lectura y edición de animal de `GAN-B` según OpenAPI | `GAN-A` | `GAN-A` intenta consultar y editar el animal creado por `GAN-B` | Denegación de acceso según contrato; datos del animal de `GAN-B` sin cambios | Pendiente de ejecutar y capturar | Not Run | — |