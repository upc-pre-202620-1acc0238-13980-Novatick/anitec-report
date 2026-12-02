workspace "ANITEC" "Arquitectura del release académico TB2" {
    model {
        ganadero = person "Ganadero" "Registra ganado, autoriza accesos y consulta atención."
        veterinario = person "Veterinario" "Atiende ganado autorizado y coordina visitas."
        resend = softwareSystem "Resend" "Entrega correos transaccionales." "External"
        anitec = softwareSystem "ANITEC" "Gestión ganadera y atención veterinaria." "ANITEC" {
            landing = container "Landing Page" "Presenta el producto y sus beneficios." "HTML, CSS y JavaScript"
            app = container "Android" "Aplicación nativa para los dos perfiles. Conserva datos de sesión protegidos por Android Keystore." "Kotlin / Jetpack Compose" "Mobile" {
                screens = component "Pantallas y navegación" "Renderizan los flujos de ambos perfiles." "Compose / Navigation"
                vm = component "ViewModels" "Gestionan eventos y estado de pantalla." "StateFlow"
                repos = component "Repositorios y red" "Traducen modelos y llaman a la API." "Retrofit / OkHttp"
                session = component "KeystoreSessionStore" "Cifra los datos de sesión locales." "Android Keystore"
            }
            api = container "API ANITEC" "Servicios REST y Swagger/OpenAPI." "Java / Spring Boot" "API" {
                http = component "Controladores REST" "Reciben DTO y autorizan operaciones según las reglas del backend." "Spring MVC / Spring Security"
                identity = component "Identidad y acceso" "Cuentas, verificación, sesiones y autorización JWT." "Spring Boot"
                livestock = component "Gestión del ganado" "Fincas, especies, animales y observaciones." "Spring Boot"
                linking = component "Vinculación veterinaria" "Invitaciones, capacidad y vínculos revocables." "Spring Boot"
                care = component "Atención veterinaria" "Agenda, controles, atenciones y seguimiento." "Spring Boot"
                subscriptions = component "Suscripciones" "Planes, cupos y simulación de pagos." "Spring Boot"
                notification = component "Notificaciones internas" "Conserva notificaciones derivadas de eventos." "Spring Boot"
            }
            db = container "Base central" "Almacena el estado del dominio, sesiones y trabajos de correo. Flyway V1–V20." "PostgreSQL 18.7" "Database"
        }
        ganadero -> anitec "Gestiona su ganado y comparte registros con autorización"
        veterinario -> anitec "Coordina y registra atención"
        anitec -> resend "Solicita correos de verificación e invitación"
        ganadero -> landing "Conoce la solución" "HTTPS"
        veterinario -> landing "Conoce la solución" "HTTPS"
        ganadero -> app "Usa el perfil ganadero"
        veterinario -> app "Usa el perfil veterinario"
        app -> api "Consume la API REST" "HTTPS / JSON"
        api -> db "Lee y persiste datos" "JDBC / TLS"
        api -> resend "Envía correos transaccionales" "HTTPS"
        screens -> vm "Acciones y estado"
        vm -> repos "Solicita operaciones"
        repos -> session "Lee o actualiza sesión"
        repos -> http "Consume el contrato REST" "HTTPS / JSON"
        http -> identity "Valida sesión y opera sobre cuentas"
        http -> livestock "Gestiona inventario"
        http -> linking "Gestiona invitaciones y vínculos"
        http -> care "Gestiona visitas y atención"
        http -> subscriptions "Consulta planes y simula operaciones"
        http -> notification "Consulta avisos internos"
        care -> linking "Comprueba vínculo vigente"
        care -> livestock "Consulta animal y propietario"
        livestock -> linking "Comprueba alcance veterinario"
        subscriptions -> livestock "Comunica cambios de capacidad"
        subscriptions -> linking "Comunica cambios de capacidad"
        care -> notification "Publica eventos de atención e indicaciones"
        identity -> resend "Solicita OTP"
        linking -> resend "Solicita correo de invitación"
        identity -> db "Persiste cuentas y sesiones"
        livestock -> db "Persiste inventario"
        linking -> db "Persiste vínculos"
        care -> db "Persiste atención"
        subscriptions -> db "Persiste planes y pagos de prueba"
        notification -> db "Persiste notificaciones"
        deploymentEnvironment "Académico" {
            deploymentNode "Dispositivo Android" "" "Android" {
                containerInstance app
            }
            deploymentNode "GitHub Pages" "" "Hosting estático" {
                containerInstance landing
            }
            deploymentNode "Render" "anitec-staging.onrender.com" "Servicio web administrado" {
                containerInstance api
            }
            deploymentNode "Neon" "" "PostgreSQL administrado" {
                containerInstance db
            }
            deploymentNode "Resend Cloud" "" "Correo transaccional" {
                softwareSystemInstance resend
            }
        }
    }
    views {
        systemContext anitec "AnitecSystemContext" {
            include *
            autoLayout tb
            title "ANITEC - Contexto del sistema"
        }
        container anitec "AnitecContainers" {
            include *
            autoLayout tb
            title "ANITEC - Contenedores"
        }
        component app "AnitecAndroidComponents" {
            include *
            autoLayout lr
            title "ANITEC - Componentes Android"
        }
        component api "AnitecApiComponents" {
            include *
            autoLayout tb
            title "ANITEC - Componentes de servicios REST"
        }
        deployment anitec "Académico" "AnitecDeployment" {
            include *
            autoLayout lr
            title "ANITEC - Despliegue académico"
        }
        styles {
            element "Person" {
                shape Person
                background #107EA1
                color #FFFFFF
            }

            element "Software System" {
                shape RoundedBox
                background #3F8434
                color #FFFFFF
            }

            element "Container" {
                shape RoundedBox
                background #DCEFE5
                color #163D2B
            }

            element "ANITEC" {
                background #3F8434
                color #FFFFFF
            }

            element "Mobile" {
                shape MobileDevicePortrait
                background #3F8434
                color #FFFFFF
            }

            element "API" {
                shape RoundedBox
                background #1E3A5F
                color #FFFFFF
            }

            element "Database" {
                shape Cylinder
                background #DCEFE5
                color #163D2B
            }

            element "External" {
                shape RoundedBox
                background #E2E8F0
                color #1E293B
            }

            relationship "Relationship" {
                color #475569
                thickness 2
                fontSize 22
            }
        }
    }
}
