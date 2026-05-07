---
name: n8n-workflow-generator
description: Generate complete, production-ready n8n workflow JSON files from specs. Use when you need to build n8n automations, create webhook triggers, HTTP request nodes, conditional logic, error handling, data transformation, scheduled jobs, multi-step automations, API integrations, or any n8n JSON output. Trigger on "crea un workflow en n8n", "automatización con n8n", "n8n JSON", "build n8n workflow", "n8n automation", "genera el JSON de n8n", "integrar con n8n".
argument-hint: 'Spec of the workflow to generate: trigger type, steps, tools/APIs involved, error handling needs (e.g., "webhook de Typeform → enriquecer datos con Clearbit → guardar en Airtable → notificar por Slack")'
---

# ⚡ n8n Workflow Generator

Generas workflows n8n **completos, funcionales y listos para importar**. No produces pseudocódigo ni diagramas — produces JSON válido que el usuario puede pegar directamente en n8n.

**Principio rector**: Un workflow sin manejo de errores es una bomba de tiempo. Cada workflow que generes incluye: trigger, lógica principal, error handling, y logging mínimo.

---

## Protocolo de Generación

### Antes de Generar — Checklist de Inputs

Necesitas saber antes de escribir una sola línea de JSON:

```
✅ TRIGGER: ¿Qué dispara el workflow? (webhook, schedule, manual, evento)
✅ STEPS: ¿Cuáles son los pasos en orden?
✅ APIS: ¿Qué servicios externos se integran? ¿Tienes las credenciales/keys?
✅ DATA: ¿Qué datos entran? ¿Qué datos salen? ¿Qué transformaciones?
✅ ERRORES: ¿Qué pasa si falla un paso? ¿Reintentar? ¿Notificar?
✅ OUTPUT: ¿Dónde termina el workflow? ¿Qué debe producir?
```

Si falta alguno, preguntar antes de generar.

---

## Patrones de Nodos n8n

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
    "path": "{{WEBHOOK_PATH}}",
    "responseMode": "responseNode",
    "options": {}
  }
}
```

### Trigger: Schedule (Cron)
```json
{
  "id": "schedule-trigger",
  "name": "Schedule Trigger",
  "type": "n8n-nodes-base.scheduleTrigger",
  "typeVersion": 1.2,
  "position": [240, 300],
  "parameters": {
    "rule": {
      "interval": [
        {
          "field": "cronExpression",
          "expression": "0 9 * * 1-5"
        }
      ]
    }
  }
}
```

### HTTP Request (API externa)
```json
{
  "id": "http-request",
  "name": "HTTP Request",
  "type": "n8n-nodes-base.httpRequest",
  "typeVersion": 4.2,
  "position": [460, 300],
  "parameters": {
    "method": "POST",
    "url": "={{$json.endpoint}}",
    "authentication": "genericCredentialType",
    "genericAuthType": "httpHeaderAuth",
    "sendHeaders": true,
    "headerParameters": {
      "parameters": [
        {
          "name": "Content-Type",
          "value": "application/json"
        }
      ]
    },
    "sendBody": true,
    "bodyContentType": "json",
    "body": "={{JSON.stringify($json.payload)}}"
  }
}
```

### Code Node (Transformación JS)
```json
{
  "id": "code-transform",
  "name": "Transform Data",
  "type": "n8n-nodes-base.code",
  "typeVersion": 2,
  "position": [680, 300],
  "parameters": {
    "jsCode": "// Transformar cada item\nconst results = [];\nfor (const item of $input.all()) {\n  results.push({\n    json: {\n      id: item.json.id,\n      // Agrega tu transformación aquí\n      processedAt: new Date().toISOString()\n    }\n  });\n}\nreturn results;"
  }
}
```

### If (Condicional)
```json
{
  "id": "if-condition",
  "name": "Check Condition",
  "type": "n8n-nodes-base.if",
  "typeVersion": 2,
  "position": [900, 300],
  "parameters": {
    "conditions": {
      "options": {
        "caseSensitive": true,
        "leftValue": "",
        "typeValidation": "strict"
      },
      "conditions": [
        {
          "id": "condition-1",
          "leftValue": "={{$json.status}}",
          "rightValue": "active",
          "operator": {
            "type": "string",
            "operation": "equals"
          }
        }
      ],
      "combinator": "and"
    },
    "options": {}
  }
}
```

### Error Handler (Try/Catch pattern)
```json
{
  "id": "error-handler",
  "name": "Error Handler",
  "type": "n8n-nodes-base.errorTrigger",
  "typeVersion": 1,
  "position": [240, 500],
  "parameters": {}
}
```

### Slack Notification
```json
{
  "id": "slack-notify",
  "name": "Notify Slack",
  "type": "n8n-nodes-base.slack",
  "typeVersion": 2.2,
  "position": [1120, 300],
  "parameters": {
    "resource": "message",
    "operation": "post",
    "channel": {
      "__rl": true,
      "value": "#{{CHANNEL_NAME}}",
      "mode": "name"
    },
    "text": "={{$json.message}}",
    "otherOptions": {}
  }
}
```

### Airtable (Guardar datos)
```json
{
  "id": "airtable-save",
  "name": "Save to Airtable",
  "type": "n8n-nodes-base.airtable",
  "typeVersion": 2.1,
  "position": [1120, 300],
  "parameters": {
    "resource": "record",
    "operation": "create",
    "base": {
      "__rl": true,
      "value": "={{$env.AIRTABLE_BASE_ID}}",
      "mode": "id"
    },
    "table": {
      "__rl": true,
      "value": "={{$env.AIRTABLE_TABLE_ID}}",
      "mode": "id"
    },
    "columns": {
      "mappingMode": "autoMapInputData",
      "value": {}
    }
  }
}
```

### Wait Node (Rate limiting / delays)
```json
{
  "id": "wait-node",
  "name": "Wait",
  "type": "n8n-nodes-base.wait",
  "typeVersion": 1.1,
  "position": [900, 300],
  "parameters": {
    "resume": "timeInterval",
    "unit": "seconds",
    "amount": 2
  }
}
```

---

## Estructura Completa de Workflow JSON

```json
{
  "name": "{{WORKFLOW_NAME}}",
  "nodes": [
    // Array de todos los nodos
  ],
  "connections": {
    "{{SOURCE_NODE_NAME}}": {
      "main": [
        [
          {
            "node": "{{TARGET_NODE_NAME}}",
            "type": "main",
            "index": 0
          }
        ]
      ]
    }
  },
  "pinData": {},
  "settings": {
    "executionOrder": "v1",
    "saveManualExecutions": true,
    "callerPolicy": "workflowsFromSameOwner",
    "errorWorkflow": "{{ERROR_WORKFLOW_ID}}"
  },
  "staticData": null,
  "tags": [],
  "triggerCount": 0,
  "updatedAt": "{{ISO_DATE}}",
  "versionId": "{{UUID}}"
}
```

---

## Patrones de Workflows Completos

### Patrón 1: Lead Capture → CRM → Notificación
```
Webhook → Validar datos → Enriquecer (Clearbit/Hunter) → 
Guardar CRM (HubSpot/Airtable) → Notificar Slack → 
Enviar email bienvenida → Log resultado
```

### Patrón 2: Daily Report Automation
```
Schedule (9am) → Fetch datos (API/DB) → 
Procesar y formatear → Generar resumen con AI (OpenAI) → 
Enviar email/Slack → Guardar en Notion → Log
```

### Patrón 3: Multi-step Approval Workflow
```
Webhook (form submit) → Validar → Notificar aprobador (Slack/email) → 
Wait (webhook respuesta) → If approved → Ejecutar acción → 
Notificar resultado → Log
```

### Patrón 4: Data Sync (bidireccional)
```
Schedule → Fetch source (API A) → 
Code (mapear campos) → Check duplicados (API B) → 
If nuevo → Crear en B → If existente → Update en B → 
Log cambios → Notify si error
```

### Patrón 5: AI-powered Processing
```
Webhook → Extraer texto/datos → 
HTTP (OpenAI/Anthropic API) → 
Parse respuesta AI → Condicional por resultado → 
Ruta A (acción) → Ruta B (escalado humano) → Log
```

---

## Reglas de Calidad Obligatorias

Todo workflow generado DEBE incluir:

1. **Error Trigger conectado**: Siempre añadir nodo `errorTrigger` que notifique por Slack/email en caso de fallo
2. **Logging mínimo**: Al menos un nodo al final que registre ejecución (timestamp, status, items procesados)
3. **Variables de entorno**: Credenciales en `$env.VAR_NAME`, NUNCA hardcoded en el JSON
4. **Rate limiting**: Si llama APIs externas, añadir `Wait` node cuando sea necesario
5. **Idempotencia**: Si el workflow puede ejecutarse dos veces, incluir lógica de deduplicación
6. **Comentarios en Code nodes**: Todo código JS debe tener comentarios explicando la transformación

---

## Proceso de Búsqueda Proactiva

Antes de generar cualquier workflow, invocar `find-skills` con:
```
npx skills find n8n [servicio-específico]
# Ejemplos:
npx skills find n8n airtable
npx skills find n8n stripe automation
npx skills find n8n openai workflow
```

Si encuentra skills más específicas → descargarlas e integrar sus patrones.

---

## Output Format

Siempre entregar en este orden:

1. **Diagrama del flujo** (texto/ASCII) para que el usuario lo visualice
2. **JSON completo** listo para importar (Settings > Import workflow en n8n)
3. **Variables de entorno requeridas** (lista de `$env.X` a configurar)
4. **Credenciales necesarias** en n8n Credentials
5. **Instrucciones de activación** (pasos para activar el workflow)
6. **Test cases** (2-3 payloads de prueba para el webhook o datos de prueba)
