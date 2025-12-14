# Documentación del Proyecto

## Módulos y Servicios

### 1. Sistema de Notificaciones Discord

#### Descripción
Este sistema permite enviar notificaciones en tiempo real a un canal de Discord cuando ocurren eventos específicos en el juego (actualmente, tocar una parte física).

#### Componentes
*   **DiscordService (`ModuleScript`)**:
    *   **Responsabilidad**: Manejar la comunicación HTTP con Discord utilizando el proxy de Lewisakura (anteriormente Hyra).
    *   **Características**: Saneamiento de URL y reintentos automáticos (3 intentos).
    *   **Métodos**: `SendMessage(webhookUrl, content)`
    *   **Ubicación**: `ServerScriptService/DiscordService`

*   **GameManager (`ModuleScript`)**:
    *   **Responsabilidad**: Proveer funciones de utilidad comunes, como validar si un objeto es un jugador (`GetIfIsAPlayer`).
    *   **Ubicación**: `ReplicatedStorage/Modules/GameManager` (Nombre de archivo `GameModule.lua`)

*   **NotificationHandler (`Script`)**:
    *   **Responsabilidad**: Detectar interacciones físicas (evento `Touched`) y orquestar el envío de notificaciones.
    *   **Dependencias**: `DiscordService`, `GameManager`.
    *   **Configuración**:
        *   `WEBHOOK_URL`: URL del webhook (se usa proxy Lewisakura internamente).
        *   `PART_NAME`: "SendNotification".
        *   `COOLDOWN`: 10 segundos por defecto.

#### Uso
Para activar la notificación, se debe colocar una `Part` en el `Workspace` con el nombre exacto "SendNotification". El script detectará automáticamente la parte (incluso si se añade tarde por streaming) y conectará el evento.