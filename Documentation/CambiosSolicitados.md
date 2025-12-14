# Solicitudes de Cambios

## [Fecha: 2025-12-13] Implementación de Notificaciones Discord
**Solicitante:** Usuario
**Descripción:** 
Se requiere un sistema que envíe una notificación a un canal de Discord cuando un jugador toque una parte específica llamada "SendNotification" en el Workspace.
**Detalles Técnicos:**
- Usar proxy Hyra para evitar bloqueo de Roblox.
- Arquitectura limpia, modular y SOLID.
- Código desacoplado.

## [Fecha: 2025-12-13] Corrección de Error DNS y Refactorización
**Solicitante:** Usuario
**Descripción:** 
1.  Se reportó un error `HttpError: DnsResolve` al intentar enviar notificaciones. Esto se debió a la discontinuación del servicio Hyra.
2.  Se solicitó agregar un módulo `GameModule` para centralizar lógica común (ej. detectar jugadores).
**Detalles Técnicos:**
- Reemplazar proxy Hyra por alternativa funcional.
- Implementar lógica de reintentos para robustez.
- Integrar `GameModule` en `ReplicatedStorage/Modules`.
