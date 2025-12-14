# Cambios Aprobados y Realizados

## [Fecha: 2025-12-13] Sistema de Notificaciones Discord
**Estado:** Completado
**Archivos Afectados/Creados:**
- `src/ServerScriptService/DiscordService.lua` (Nuevo)
- `src/ServerScriptService/NotificationHandler.server.lua` (Nuevo)
- `default.project.json` (Modificado para incluir ServerScriptService)

**Resumen de la Implementación:**
Se creó un `DiscordService` modular que maneja las peticiones HTTP a través del proxy de Hyra. Se implementó un `NotificationHandler` que escucha el evento `Touched` de la parte "SendNotification" y utiliza el servicio para enviar alertas con control de "cooldown" (enfriamiento) para evitar spam.

## [Fecha: 2025-12-13] Corrección y Optimización
**Estado:** Completado
**Archivos Afectados/Creados:**
- `src/ServerScriptService/DiscordService.lua` (Modificado)
- `src/ReplicatedStorage/Modules/GameModule.lua` (Nuevo)
- `src/ServerScriptService/NotificationHandler.server.lua` (Modificado)

**Resumen de la Implementación:**
1.  **Proxy Hyra Reemplazado:** Se actualizó `DiscordService` para usar `webhook.lewisakura.moe` debido a la baja del servicio Hyra.
2.  **Robustez:** Se agregaron reintentos automáticos y saneamiento de URLs en `DiscordService`.
3.  **Modularización:** Se creó el módulo `GameManager` para encapsular la lógica de detección de jugadores, que ahora es utilizada por `NotificationHandler`.
