# Desktop-to-n8n Webhook Chat Architecture / Arquitectura de Chat de Escritorio hacia n8n

**Author / Autor:** Melchor Armando Morales García  
**Context / Contexto:** Native PC client interacting with n8n AI Agents / Cliente nativo de PC interactuando con agentes IA en n8n  
**Focus / Enfoque:** Session continuity, timeout safety, and clean JSON parsing / Continuidad de sesión, timeouts y parseo JSON

---

## Core Design / Diseño principal

1. **Session Continuity / Continuidad de sesión:** Every message sends a persistent `sessionId` so the n8n AI Agent memory keeps conversation context. / Cada mensaje envía un `sessionId` persistente para mantener el contexto en la memoria del agente.
2. **Flexible Reply Parsing / Parseo flexible:** The Pascal client checks `reply`, `output`, `text`, and `response` JSON keys to match standard n8n responses. / El cliente valida las claves JSON estándar (`reply`, `output`, `text`, `response`).
3. **Timeout & Error Isolation / Timeouts y aislamiento de errores:** Network errors are surfaced cleanly in the chat log without crashing the UI. / Los errores de red se muestran en el chat sin bloquear ni cerrar la interfaz.
