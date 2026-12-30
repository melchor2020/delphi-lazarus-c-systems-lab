# delphi-lazarus-c-systems-lab

[![Lazarus](https://img.shields.io/badge/Lazarus%20%2F%20Free%20Pascal-Desktop%20Client-2B579A?style=for-the-badge)](#)
[![Delphi](https://img.shields.io/badge/Delphi-Compatible%20Pascal-E62431?style=for-the-badge)](#)
[![C](https://img.shields.io/badge/C-libcurl%20CLI-555555?style=for-the-badge&logo=c&logoColor=white)](#)
[![n8n](https://img.shields.io/badge/n8n-Webhook%20AI%20Agent-EA4B71?style=for-the-badge&logo=n8n&logoColor=white)](https://n8n.io/)

**Author / Autor:** Melchor Armando Morales García

**EN:** Native PC chat client built in **Lazarus / Free Pascal (Delphi-compatible)** alongside a lightweight **C (`libcurl`)** CLI utility, designed to interact in real time with an **n8n AI Agent** via **HTTP/HTTPS Webhooks**.

**ES:** Cliente de chat nativo para PC desarrollado en **Lazarus / Free Pascal (compatible con Delphi)** junto con una utilidad CLI en **C (`libcurl`)**, diseñado para conversar en tiempo real con un **agente de IA en n8n** mediante **Webhook HTTP/HTTPS**.  

---

## Arquitectura / Architecture

```mermaid
flowchart LR
    U[PC User / Usuario] --> GUI[Lazarus / Delphi Chat GUI]
    U --> CLI[C CLI Tool / libcurl]
    GUI -->|HTTP POST JSON| WH[n8n Webhook Trigger]
    CLI -->|HTTP POST JSON| WH
    WH --> AI[n8n AI Agent + Memory]
    AI -->|JSON Reply| WH
    WH -->|Response Text| GUI
    WH -->|Response Text| CLI
```
---
## Componentes incluidos / Included Components

| Component / Componente | Technology / Tecnología | Purpose / Propósito | File / Archivo |
| :--- | :--- | :--- | :--- |
| **Webhook HTTP Client** | Free Pascal / `fphttpclient` | Sends JSON payload with `session_id` and parses n8n reply / Envía el payload JSON con `session_id` y procesa la respuesta de n8n | `lazarus-n8n-chat/uN8nWebhookClient.pas` |
| **Desktop Chat Form** | Lazarus LCL / Delphi | Chat history, input box, send/clear buttons, and status log / Historial del chat, cuadro de entrada, botones enviar/limpiar y barra de estado | `lazarus-n8n-chat/uMainChat.pas` |
| **Form Layout (Delphi / Lazarus)** | DFM / LFM | Visual definition of the desktop chat window / Definición visual de la ventana de chat | `lazarus-n8n-chat/uMainChat.dfm` / `uMainChat.lfm` |
| **CLI Test Client** | C + `libcurl` | Lightweight terminal chat client for webhook debugging / Cliente ligero de consola para depuración del webhook | `c-webhook-cli/n8n_chat_cli.c` |
| **Config Template** | INI / `.env` | Stores Webhook URL, auth header, and timeout / Almacena la URL del Webhook, cabecera de autenticación y timeout | `lazarus-n8n-chat/config.ini.example` |

---
Documentación técnica / Technical Docs (EN/ES)

    docs/01-desktop-webhook-architecture.md — Desktop-to-n8n webhook communication, session persistence, and error handling.

    docs/02-n8n-agent-contract.md — Webhook node configuration, authentication headers, and response mapping.
