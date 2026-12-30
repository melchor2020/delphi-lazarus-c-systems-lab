# n8n Webhook Contract and Security / Contrato del Webhook en n8n y Seguridad

**Author / Autor:** Melchor Armando Morales García  
**Context / Contexto:** Connecting external desktop apps to n8n workflows / Conexión de apps de escritorio a flujos n8n  
**Focus / Enfoque:** Header authentication and structured responses / Autenticación por cabecera y respuestas estructuradas

---

## Webhook Node Setup / Configuración del nodo Webhook

- **HTTP Method / Método:** `POST`
- **Response Mode / Modo de respuesta:** `Using 'Respond to Webhook' Node`
- **Authentication / Autenticación:** Optional `X-API-Key` header configured in `config.ini` or `.env`. / Cabecera opcional `X-API-Key` configurada localmente.
- **Output JSON / Salida JSON:** Return `{ "reply": "{{ $json.output }}" }` from the `Respond to Webhook` node. / Devolver `{ "reply": "{{ $json.output }}" }` desde el nodo de respuesta.
