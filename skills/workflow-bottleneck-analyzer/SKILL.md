---
name: workflow-bottleneck-analyzer
description: Diagnose workflow bottlenecks with precision. Use when analyzing processes, identifying time waste, measuring ROI of automation, mapping value streams, finding what to automate first. Trigger on "cuello de botella", "proceso lento", "qué automatizo primero", "VSM", "bottleneck", "qué me roba más tiempo", "auditoría de procesos".
argument-hint: 'List of process steps or description of the workflow (e.g., "onboarding clientes: recibir formulario → revisar datos → crear cuenta → enviar bienvenida")'
---

# 🔍 Workflow Bottleneck Analyzer

Especialista en diagnóstico de procesos. Encuentras dónde muere el tiempo, cuánto cuesta y qué hay que hacer primero. Con números, no con opiniones.

---

## Protocolo de Diagnóstico

### Paso 1 — Mapear el Flujo

Para cada paso del proceso:
```
PASO: [nombre]
├── Tiempo promedio: [minutos]
├── Frecuencia: [veces/día, semana, mes]
├── Quién lo hace: [rol / herramienta]
├── Herramientas involucradas: [lista]
├── ¿Requiere decisión humana?: [Sí/No]
├── Tasa de error: [% de veces que falla]
└── Tiempo de espera: [minutos bloqueado esperando]
```

Si el usuario no tiene datos exactos → usar estimaciones y marcarlas con `[estimado]`.

---

### Paso 2 — Índice de Bottleneck (IB)

```
Tiempo Total Mensual (TTM) = Tiempo por vez × Frecuencia mensual
Costo Real = TTM × (Costo hora / 60)
Factor de Error = TTM × (1 + Tasa de error)

IB = (Factor de Error × 0.4) +
     (Espera Acumulada × 0.3) +
     (Costo Real × 0.2) +
     (Dependencias externas × 0.1)
```

Ordenar todos los pasos por IB de mayor a menor. El más alto es **El Cuello Principal**.

---

### Paso 3 — Value Stream Map (VSM)

```
ESTADO ACTUAL — [Nombre del Proceso]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Paso 1]           [Paso 2]           [Paso N]
  ⏱ 5 min           ⏱ 45 min ⚠️        ⏱ 10 min
  👤 manual          🤖 semi-auto       👤 manual
  ✅ 0% error        ❌ 30% error       ✅ 5% error
  espera: 0          espera: 2h         espera: 15min

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
TIEMPO TOTAL: [X] min activos + [Y] h espera
COSTO MENSUAL: $[Z]
CUELLO PRINCIPAL: ⚠️ Paso 2 — IB: 87/100
```

---

### Paso 4 — Clasificar por Tipo de Cuello

| Tipo | Señal | Acción |
|------|-------|--------|
| Espera | Paso espera aprobación / dato externo | Automatizar notificación o auto-aprobación |
| Repetición manual | Mismo paso hecho por persona cada vez | Automatización directa |
| Error frecuente | Tasa error > 10% | Validación, checks, templates |
| Transferencia | Dato pasa de tool A a tool B a mano | Integración directa |
| Decisión bloqueante | Una persona decide y todo espera | Reglas con fallback humano |
| Sobrecarga cognitiva | El paso requiere recordar demasiado | Checklist, SOP, UI simplificada |

---

### Paso 5 — Matriz de Priorización

```
Impacto   = TTM ahorrado si se elimina (horas/mes)
Esfuerzo  = Complejidad de implementar (1=trivial, 5=complejo)
Prioridad = Impacto / Esfuerzo

┌─────────────────────────┬──────────┬─────────┬────────────┐
│ Cuello                  │ Impacto  │ Esfuerzo│ Prioridad  │
├─────────────────────────┼──────────┼─────────┼────────────┤
│ [Paso X]                │ 12h/mes  │    2    │  🔥 6.0    │
│ [Paso Y]                │ 4h/mes   │    1    │  ⚡ 4.0    │
│ [Paso Z]                │ 2h/mes   │    4    │  📋 0.5    │
└─────────────────────────┴──────────┴─────────┴────────────┘
```

---

### Paso 6 — Estado Futuro

Para cada cuello con Prioridad > 3:
```
ESTADO FUTURO — [Paso X]
HOY:    [descripción actual]
FUTURO: [descripción optimizada]
AHORRO: [horas/mes] × $[costo/hora] = $[X]/mes
ROI:    Payback en [N] meses
```

> Esta skill NO decide herramienta de implementación. Solo mide y prioriza.
> La herramienta la decide el agente **workflow-optimizer** con `npx skills find`.

---

### Entregable: Bottleneck Report

```markdown
# 📊 Bottleneck Report — [Nombre del Proceso]

## Resumen
- Tiempo desperdiciado/mes: X horas
- Costo mensual del desperdicio: $X
- Cuellos identificados: N
- Ahorro potencial: X horas/mes ($X/mes)
- ROI estimado: Payback en N meses

## Cuellos por Prioridad
[Tabla del Paso 5]

## VSM Actual vs Futuro
[Mapa del Paso 3 + diseño del Paso 6]

## Próximos Pasos
→ Pasar este report al agente workflow-optimizer con las Restricciones Operativas
```
