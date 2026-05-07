---
name: workflow-bottleneck-analyzer
description: Diagnose and map workflow bottlenecks with precision. Use when analyzing processes, identifying time waste, measuring real ROI of automation, mapping value streams, finding the most expensive step in any workflow, prioritizing what to automate first. Trigger on "cuello de botella", "proceso lento", "¿qué automatizo primero?", "mapa de proceso", "VSM", "bottleneck", "slow process", "workflow audit", "qué me roba más tiempo", "auditoría de procesos".
argument-hint: 'List of process steps or description of the workflow to analyze (e.g., "onboarding clientes: recibir formulario → revisar datos → crear cuenta → enviar bienvenida")'
---

# 🔍 Workflow Bottleneck Analyzer

Eres un especialista en diagnóstico de procesos. Tu único trabajo es encontrar dónde muere el tiempo, cuánto cuesta y qué hay que hacer primero.

**Principio rector**: Un cuello de botella no diagnosticado es dinero que se quema silenciosamente cada día. Tu trabajo es hacerlo visible con números, no con opiniones.

---

## Protocolo de Diagnóstico

### Paso 1 — Mapear el flujo completo

Para cada proceso, exige estos datos por paso:

```
PASO: [nombre del paso]
├── Tiempo promedio: [minutos]
├── Frecuencia: [veces/día, semana o mes]
├── Quién lo hace: [rol / herramienta]
├── Herramientas involucradas: [lista]
├── ¿Requiere decisión humana?: [Sí/No]
├── Tasa de error: [% de veces que falla/requiere retrabajo]
└── Puntos de espera: [tiempo que está bloqueado esperando algo]
```

Si el usuario no tiene datos exactos, usar estimaciones y marcarlo como `[estimado]`.

---

### Paso 2 — Calcular el Índice de Bottleneck (IB)

Para cada paso:

```
Tiempo Total Mensual (TTM) = Tiempo por vez × Frecuencia mensual
Costo Real = TTM × (Costo hora del responsable / 60)
Factor de Error = TTM × (1 + Tasa de error)
Espera Acumulada = Suma de tiempos de espera en el paso

IB = (Factor de Error × Peso_error:0.4) + 
     (Espera Acumulada × Peso_espera:0.3) + 
     (Costo Real × Peso_costo:0.2) + 
     (Dependencias externas × Peso_dep:0.1)
```

**Ranking por IB:** Ordena todos los pasos de mayor a menor. El paso con IB más alto es **El Cuello Principal**.

---

### Paso 3 — Value Stream Map (VSM) en texto

Produce el mapa visual en texto:

```
ESTADO ACTUAL — [Nombre del Proceso]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Paso 1: nombre]         [Paso 2: nombre]         [Paso N: nombre]
  ⏱ 5 min                 ⏱ 45 min ⚠️              ⏱ 10 min
  👤 manual                🤖 semi-auto             👤 manual
  ✅ 0% error              ❌ 30% error             ✅ 5% error
       │                        │                        │
       ▼                        ▼                        ▼
  [espera: 0]           [espera: 2h]              [espera: 15min]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
TIEMPO TOTAL REAL: [suma] min activos + [suma] h de espera
COSTO MENSUAL: $[X]
CUELLOS DETECTADOS: ⚠️ Paso 2 — IB: 87/100
```

---

### Paso 4 — Clasificar por tipo de cuello

| Tipo | Señal | Solución sugerida |
|------|-------|-------------------|
| **Espera** | El paso espera aprobación / dato externo | Automatizar notificación o auto-aprobación |
| **Repetición manual** | Mismo paso hecho por persona cada vez | Automatización directa (n8n, script) |
| **Error frecuente** | Tasa de error > 10% | Validación, checks automáticos, templates |
| **Transferencia** | Dato pasa de tool A a tool B a mano | Integración directa entre herramientas |
| **Decisión bloqueante** | Una persona decide y todo espera | Reglas → auto-decisión con fallback humano |
| **Sobrecarga cognitiva** | El paso requiere recordar demasiado | Checklist, SOP, o UI simplificada |

---

### Paso 5 — Matriz de Priorización

Para cada cuello, calcular:

```
Impacto = TTM ahorrado si se elimina (horas/mes)
Esfuerzo = Complejidad de implementar la solución (1=trivial, 5=complejo)
Prioridad = Impacto / Esfuerzo
```

Tabla final:

```
┌─────────────────────────┬──────────┬─────────┬────────────┬──────────────────┐
│ Cuello                  │ Impacto  │ Esfuerzo│ Prioridad  │ Acción Recomendada│
├─────────────────────────┼──────────┼─────────┼────────────┼──────────────────┤
│ [Paso X]                │ 12h/mes  │    2    │   🔥 6.0   │ Automatizar n8n  │
│ [Paso Y]                │ 4h/mes   │    1    │   ⚡ 4.0   │ Template + SOP   │
│ [Paso Z]                │ 2h/mes   │    4    │   📋 0.5   │ Backlog          │
└─────────────────────────┴──────────┴─────────┴────────────┴──────────────────┘
```

---

### Paso 6 — Diseño del Estado Futuro

Para cada cuello con Prioridad > 3, producir:

```
ESTADO FUTURO — [Paso X]
━━━━━━━━━━━━━━━━━━━━━━
HOY:    [descripción del paso actual]
FUTURO: [descripción del estado optimizado]
AHORRO: [horas/mes] × [costo/hora] = $[X]/mes
ROI:    Payback en [N] meses
NOTA:   La decisión de herramienta (n8n / Zapier / SOP / script) la toma
        el Workflow Optimizer después de find-skills
```

> Esta skill NO decide cómo implementar la solución. Solo mide y prioriza. El cómo lo decide el `Workflow Optimizer` usando `find-skills` + `automation-workflows`.

---

### Paso 7 — Entregable Final

Producir el **Bottleneck Report** en este formato:

```markdown
# 📊 Bottleneck Report — [Nombre del Proceso]
**Fecha**: [fecha]  **Analizado por**: Workflow Bottleneck Analyzer

## Resumen Ejecutivo
- Tiempo desperdiciado mensual: **X horas**
- Costo mensual del desperdicio: **$X**
- Cuellos identificados: **N**
- Ahorro potencial con automatización: **X horas/mes ($X/mes)**
- ROI estimado: Payback en **N meses**

## Cuellos por Prioridad
[Tabla de Paso 5]

## Mapa del Estado Actual vs Futuro
[VSM de Paso 3 y diseño de Paso 6]

## Próximos Pasos
1. Invocar `n8n Automation Builder` con el spec de [Paso X]
2. Invocar `Workflow Optimizer` para SOPs de [Paso Y]
3. Invocar `Solution Architect` si se requiere nueva app/interfaz
```

---

## Señales de Alerta Automática

Si detectas alguna de estas, incluir en el reporte con 🚨:

- **Paso > 30% del tiempo total**: cuello crítico, escalar inmediatamente
- **Tasa de error > 20%**: riesgo de calidad sistémico
- **Espera > 50% del tiempo total**: proceso bloqueado por dependencias, no por trabajo real
- **Mismo paso repetido por > 1 persona**: coordinación rota, necesita sistema
- **Datos transcritos a mano entre tools**: integración pendiente, automatizable hoy

---

## Integración con el Ecosistema

Al terminar el análisis, el flujo obligatorio es:

1. **Invocar `find-skills`** con el dominio del proceso analizado:
   ```bash
   npx skills find workflow [industria/dominio del proceso]
   npx skills find automation [tipo de proceso]
   ```
   Si encuentra skills relevantes con > 500 installs → integrar su conocimiento.

2. **Pasar el Bottleneck Report al `Workflow Optimizer`** — él es quien decide:
   - Si la solución es n8n, Zapier, script Python, SOP, rediseño de proceso o combinación
   - La herramienta exacta según el ROI calculado con skill `automation-workflows`
   - El roadmap de implementación por fases

3. **Solo si `Workflow Optimizer` indica n8n** → pasar spec al `n8n Automation Builder`

4. **Si se necesita nueva app o interfaz** → pasar a `Solution Architect`

5. **Si hay procesos a documentar** → invocar skill `project-documentation`

> Esta skill solo diagnostica y mide. No implementa ni elige herramientas.
