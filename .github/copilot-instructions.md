# Ecosistema de Productividad — La Agencia

Sistema autosuficiente de agentes y skills para eliminar el dolor de "no tengo tiempo por demasiados procesos". Diagnostica cuellos de botella, diseña soluciones óptimas, construye automatizaciones n8n reales y busca skills proactivamente en cada etapa.

> **Regla de oro del ecosistema**: Ante cualquier request de automatización, optimización o construcción — el `Productivity Ecosystem Orchestrator` es siempre el primer punto de contacto. Él orquesta todo lo demás.

---

## Pipeline Completo

```
Usuario: "tengo procesos que me roban el tiempo"
      │
      ▼
[1] Productivity Ecosystem Orchestrator  ← ENTRADA OBLIGATORIA
    │  ↕ find-skills (proactivo ANTES de cada decisión)
    ▼
[2] requirements-elicitation + discovery-interview
    │  Produce: Spec estructurada del problema
    ▼
[3] find-skills [dominio del proceso]
    │  Descarga skills relevantes del ecosistema
    ▼
[4] workflow-bottleneck-analyzer
    │  Produce: Bottleneck Report (VSM + ROI + priorización)
    │  NO decide herramienta — solo mide y prioriza
    ▼
[5] find-skills [tipo de proceso específico]
    │  Segunda búsqueda antes de decidir solución
    ▼
[6] Workflow Optimizer  ← DECIDE CÓMO OPTIMIZAR
    │  Usa: automation-workflows (ROI), Lean/Six Sigma
    │  Decide: n8n / Zapier / SOP / script / rediseño
    │
    ├── Si n8n → [7a] n8n Automation Builder
    │         ↕ n8n-workflow-generator
    │         Produce: JSON n8n importable
    │
    └── Si app → [7b] Solution Architect
              ↕ project-documentation
              Produce: Arquitectura + ADRs
      │
      ▼
[8] Reality Checker (validación pre-producción)
      │
      ▼
[9] Entregable: Automatización activa + Docs + ROI medido
```

---

## Agentes del Ecosistema

### 🎯 Productivity Ecosystem Orchestrator ⭐ GATEWAY
**Cuándo invocar**: SIEMPRE primero. Cualquier request de productividad, automatización u optimización.
**Qué hace**: Orquesta el pipeline completo. Busca skills proactivamente en cada etapa. Reporta progreso. Entrega el resumen de valor al final.
**Archivo**: `.github/agents/productivity-ecosystem-orchestrator.agent.md`

---

### 📐 Solution Architect
**Cuándo invocar**: Cuando se necesita diseñar o construir una app/interfaz para soportar el proceso optimizado.
**Qué hace**: Diseña arquitectura con SRP extremo. Define estructura de archivos, contratos, ADRs, coding standards. Busca proactivamente skills del stack específico antes de diseñar.
**Skills que usa**: `project-documentation`, `swiftui-patterns`, `swiftui-layout-components`, y las que encuentre vía `find-skills`
**Archivo**: `.github/agents/solution-architect.agent.md`

---

### ⚡ n8n Automation Builder
**Cuándo invocar**: Solo cuando el `Workflow Optimizer` indica que n8n es la herramienta correcta.
**Qué hace**: Construye workflows n8n completos con JSON importable. Error handling, logging, test cases y docs de activación incluidos. Busca skills n8n específicas antes de construir.
**Skills que usa**: `n8n-workflow-generator`, `automation-workflows`, y las que encuentre vía `find-skills`
**Archivo**: `.github/agents/n8n-automation-builder.agent.md`

---

### 🔍 Reality Checker
**Cuándo invocar**: Antes de cualquier entrega a producción. Última línea de defensa.
**Qué hace**: Valida que lo construido realmente funciona. Por defecto responde "NECESITA TRABAJO". Requiere evidencia abrumadora para dar go/no-go de producción.
**Archivo**: `.github/agents/reality-checker.agent.md`

## Skills del Ecosistema

### 🔍 workflow-bottleneck-analyzer ⭐ NUEVO
**Cuándo invocar**: Siempre antes de automatizar. Diagnóstica el proceso actual.
**Qué hace**: Mapea el flujo completo (VSM), calcula el Índice de Bottleneck por paso, produce matriz de priorización con ROI, diseña el estado futuro.
**Archivo**: `.github/skills/workflow-bottleneck-analyzer/SKILL.md`

---

### ⚡ n8n-workflow-generator ⭐ NUEVO
**Cuándo invocar**: Internamente por `n8n Automation Builder`. También directamente si solo necesitas un patrón JSON de n8n.
**Qué hace**: Provee patrones de nodos n8n, templates de workflows comunes, reglas de calidad obligatorias (error handling, logging, variables de entorno).
**Archivo**: `.github/skills/n8n-workflow-generator/SKILL.md`

---

### ⚡ token-efficiency ⭐ INCLUIDA
**Cuándo invocar**: Activa por defecto en sesiones largas, al explorar codebases grandes, en cualquier operación con múltiples archivos. Cuando el costo de tokens importa.
**Qué hace**: Selección de modelo por tarea (Opus para entender arquitectura, Sonnet para implementar → ~50% ahorro), bash commands en lugar de ciclos Read/Edit/Write, filtrado antes de leer, output mínimo por defecto.
**Regla en este ecosistema**: Activar automáticamente desde el Paso 2 del pipeline. No leer archivos enteros cuando un grep basta.
**Archivo**: `.github/skills/token-efficiency/SKILL.md`

---

### 🔬 fact-check ⭐ INCLUIDA
**Cuándo invocar**: Como **pase separado** DESPUÉS de que cualquier agente genere contenido factual: specs técnicas, recomendaciones de herramientas, análisis de ROI, arquitecturas, benchmarks. NUNCA combinado con la generación.
**Qué hace**: Extrae cada afirmación verificable del output, la clasifica (estadística / atribución / técnica / causal), la chequea contra fuente externa y asigna nivel de confianza. Detecta 6 patrones de alucinación.
**Regla en este ecosistema**: Obligatorio después de que `Workflow Optimizer` produzca recomendaciones de herramientas con ROI, y después de que `Solution Architect` proponga arquitecturas con benchmarks o comparaciones técnicas.
**Archivo**: `.github/skills/fact-check/SKILL.md`

---

## Skills Heredadas (del ecosistema base)

Estas skills están disponibles y los agentes las invocan automáticamente:

| Skill | Ubicación | Propósito |
|-------|-----------|-----------|
| `requirements-elicitation` | `.github/skills/` | Gateway de requerimientos — siempre primero |
| `find-skills` | `.github/skills/` | Búsqueda proactiva de skills en el ecosistema |
| `project-documentation` | `.github/skills/` | Coding standards, arquitectura, ADRs |
| `automation-workflows` | `.agents/skills/` | ROI de automatización, comparación Zapier/Make/n8n |
| `discovery-interview` | `.agents/skills/` | Motor de entrevista profunda (8 categorías) |

## Agentes Heredados Disponibles

| Agente | Propósito |
|--------|----------|
| `Autonomous Optimization Architect` | Sistemas con múltiples LLMs/providers |
| `Testing Division` | QA completo del sistema construido |

---

## Cómo Instalar y Usar

### Instalación

1. Copia la carpeta `ecosistema-productividad/` a tu proyecto
2. Instala las skills base del ecosistema:
   ```bash
   npx skills add github:tu-usuario/agencia-ia
   ```
3. Abre VS Code con GitHub Copilot Chat activo

### Primer Uso

En Copilot Chat, escribe:
```
@Productivity Ecosystem Orchestrator tengo [describe tu problema de productividad]
```

El ecosistema se encargará del resto: te hará las preguntas necesarias, analizará tu proceso, y entregará la automatización o solución lista para usar.

### Ejemplos de Uso

```
@Productivity Ecosystem Orchestrator 
Mi proceso de onboarding de clientes tarda 3 días y 
es todo manual: formulario → revisar docs → crear cuenta → 
enviar accesos → agendar llamada. Quiero automatizarlo.
```

```
@Productivity Ecosystem Orchestrator 
Necesito una app para gestionar mis tareas del día + 
una automatización que me envíe el brief del día cada mañana.
```

```
@Productivity Ecosystem Orchestrator 
Quiero analizar qué proceso me roba más tiempo para 
automatizarlo primero. No sé por dónde empezar.
```

---

## Principio Central

> Cada agente tiene **UNA responsabilidad**. Cada skill cubre **UN dominio**. El ecosistema es **autosuficiente**: busca lo que necesita, construye lo que falta, entrega resultados medibles.

El dolor es "no tengo tiempo". El ecosistema devuelve ese tiempo con automatizaciones reales, no con promesas.
