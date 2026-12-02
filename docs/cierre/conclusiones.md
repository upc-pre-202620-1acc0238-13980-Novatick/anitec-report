<div align="justify">

## Conclusiones

- La investigación con ganaderos y veterinarios orientó ANITEC al registro sanitario, el seguimiento de animales y la coordinación de visitas. Las personas, el mapa de empatía y las historias de usuario documentan necesidades de cada perfil.
- La implementación se organizó en seis contextos delimitados. El modelo relacional reconstruido a partir de Flyway V20 permitió contrastar las restricciones de PostgreSQL con el modelo de dominio y distinguir claves físicas de referencias lógicas.
- Backend v1.0.1 y Kotlin v1.0.3 permiten registrar animales, vincular perfiles y consultar información clínica. La suite de Backend registró 577 pruebas aprobadas. La preparación REST en staging confirmó las operaciones base de cuentas e inventario que se detallan en el [Anexo 8](#tb2-bq).
- La revisión manual de Kotlin en un dispositivo físico registró diez casos aprobados, uno fallido, tres bloqueados y dos sin ejecutar. Las pruebas de conectividad mostraron avisos ante la pérdida de red y retorno a la pantalla ganadera al recuperar el acceso. El arranque en modo avión no restauró la sesión en el caso documentado.
- La landing se publicó en GitHub Pages y la APK Kotlin se distribuyó internamente por Firebase. Las pruebas distinguen disponibilidad de la página, registro de descarga y apertura de la aplicación instalada.

## Alcance y mejoras futuras

La matriz de staging no acredita la secuencia completa de autorización, revocación y aislamiento con una misma sesión. Kotlin mantiene brechas en el alta de controles, la edición de indicaciones y la validación de accesibilidad. La evaluación de conectividad describe condiciones controladas y no acredita sincronización sin red. La validación externa del producto requiere ampliar las sesiones por segmento. El alcance de distribución probado corresponde a Kotlin. Las confirmaciones de Firebase documentan la publicación y descargas, con apertura observada en POCO F5 e instalación confirmada por separado.

</div>
