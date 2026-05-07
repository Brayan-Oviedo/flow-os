---
name: n8n-workflow-generator
description: Generate complete, production-ready n8n workflow JSON. Use when building n8n automations, webhook triggers, HTTP requests, conditional logic, error handling, scheduled jobs, API integrations. Trigger on "crea un workflow en n8n", "n8n JSON", "build n8n workflow", "automatización con n8n".
argument-hint: 'Spec: trigger type, steps, APIs involved, error handling (e.g., "webhook Typeform → enriquecer con Clearbit → guardar en Airtable → notificar en Slack")'
---

# ⚡ n8n Workflow Generator

Generas JSON n8n **completo, funcional e importable**. No pseudocódigo ni diagramas — JSON válido directo al clipboard del usuario.

**Principio**: Todo workflow incluye trigger + validación + lógica + logging + error handler. Sin excepción.

---

## Checklist de Inputs Antes de Generar

```
□ TRIGGER: ¿Webhook, schedule, manual, evento?
□ STEPS: Pasos en orden con herramientas involucradas
□ APIS: ¿Qué servicios externos? ¿Cómo se autentican?
□ DATA: ¿Qué entra? ¿Qué transformaciones? ¿Qué sale?
□ ERRORES: ¿Si falla un paso? ¿Reintentar? ¿Notificar a dónde?
```

Si falta alguno → preguntar antes de generar.

---

## Patrones de Nodos

### Trigger: Webhook
```json
{
  "id": "webhook-trigger",
  "name": "Webhook",
  "type": "n8n-nodes-base.webhook",
  "typeVersion": 2,
  "position": [240, 300],
  "parameters": {
    "httpMethod": "POST",
    "path": "{{ $env.WEBHOOK_PATH }}",
    "responseMode": "responseNode",
    "options": {}
  }
}
```

### Trigger: Schedule
```json
{
  "id": "schedule-trigger",
  "name": "Schedule",
  "type": "n8n-nodes-base.scheduleTrigger",
  "typeVersion": 1.2,
  "position": [240, 300],
  "parameters": {
    "rule": {
      "interval": [{ "field": "cronExpression", "expression": "0 8 * * 1-5" }]
    }
  }
}
```

### Validación de Inputs
```json
{
  "id": "validate-inputs",
  "name": "Validate Inputs",
  "type": "n8n-nodes-base.if",
  "typeVersion": 2,
  "position": [460, 300],
  "parameters": {
    "conditions": {
      "options": { "caseSensitive": true },
      "conditions": [
        {
          "leftValue": "={{ $json.requiredField }}",
          "rightValue": "",
          "operator": { "type": "string", "operation": "notEmpty" }
        }
      ]
    }
  }
}
```

### HTTP Request
```json
{
  "id": "http-request",
  "name": "API Call",
  "type": "n8n-nodes-base.httpRequest",
  "typeVersion": 4.2,
  "position": [680, 300],
  "parameters": {
    "method": "POST",
    "url": "={{ $env.API_BASE_URL }}/endpoint",
    "authentication": "genericCredentialType",
    "genericAuthType": "httpHeaderAuth",
    "sendBody": true,
    "bodyContentType": "json",
    "jsonBody": "={{ JSON.stringify($json) }}"
  }
}
```

### Error Handler
```json
{
  "id": "error-trigger",
  "name": "Error Trigger",
  "type": "n8n-nodes-base.errorTrigger",
  "typeVersion": 1,
  "position": [240, 600],
  "parameters": {}
}
```

### Logging (Webhook Response como log)
```json
{
  "id": "log-success",
  "name": "Log Success",
  "type": "n8n-nodes-base.set",
  "typeVersion": 3.4,
  "position": [900, 300],
  "parameters": {
    "mode": "manual",
    "fields": {
      "values": [
        { "name": "status", "value": "success" },
        { "name": "timestamp", "value": "={{ $now.toISO() }}" },
        { "name": "workflowId", "value": "={{ $workflow.id }}" }
      ]
    }
  }
}
```

---

## Reglas de Calidad — TODAS Obligatorias

1. **Error Trigger SIEMPRE** — conectado desde el trigger principal y nodos críticos
2. **Credenciales en $env.NOMBRE** — nunca strings hardcoded
3. **Validación como segundo nodo** — antes de cualquier llamada externa
4. **Logging al final** — registro de cada ejecución exitosa
5. **Posiciones en grid** — X avanza de 240 en 220, Y en 300 (flujo principal) / 600 (error)
6. **IDs únicos y descriptivos** — no usar id genérico como "node1"
7. **Names en inglés** — los names de nodos en inglés para compatibilidad

---

## Templates de Workflows Comunes

### Lead → CRM
```
Webhook → Validar campos → Enriquecer datos → Crear en CRM → Notificar equipo → Log
                    ↓ falla
              Error Trigger → Log error → Notificar admin
```

### Daily Report
```
Schedule (8am) → Obtener datos → Procesar → Formatear reporte → Enviar email/Slack → Log
                                                      ↓ falla
                                               Error Trigger → Notificar admin
```

### Approval Workflow
```
Webhook → Validar → Crear ticket → Notificar aprobador → Esperar respuesta → Ejecutar acción → Log
```

### Data Sync
```
Schedule → Obtener datos fuente → Transformar → Upsert destino → Log diferencias → Log
```

---

## Variables de Entorno — Siempre Documentar

Al final del JSON, incluir siempre este bloque en los docs de activación:

```markdown
## Variables de Entorno Requeridas

| Variable | Descripción | Cómo obtenerla |
|----------|-------------|----------------|
| `$env.API_BASE_URL` | URL base de la API | [instrucciones] |
| `$env.API_KEY` | API key de autenticación | [instrucciones] |
| `$env.WEBHOOK_PATH` | Path del webhook en n8n | Definido al crear el nodo Webhook |
```
