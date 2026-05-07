# FlowOS — Productivity Automation Ecosystem

> Part of the ARISE universe. Built for people who think in systems.

Un ecosistema de automatización de productividad con agentes especializados. Analiza tus procesos, encuentra cuellos de botella, elige la herramienta correcta y construye la automatización — sin que tengas que decidir nada técnico.

---

## Instalación — Elige tu versión

```bash
git clone https://github.com/[tu-usuario]/FlowOS
cd FlowOS
./install.sh
```

El script te pregunta qué versión quieres y configura todo:

| | Claude Code | GitHub Copilot |
|--|-------------|----------------|
| **Dónde corre** | Terminal | VS Code |
| **Qué hace** | Ejecuta comandos reales, crea archivos, corre scripts | Guía el pipeline con instrucciones detalladas |
| **Costo** | $5 crédito gratis para empezar → pago por uso | Plan Free: 50 chats/mes gratis |
| **Ideal para** | Quieres máxima autonomía | Quieres empezar sin gastar |

Puedes instalar las dos si quieres — el repo las tiene.

---

## Qué hace

```
Tu proceso roto
      ↓
   FlowOS
      ↓
Bottleneck Report con ROI real
      ↓
Herramienta elegida según tu presupuesto y nivel técnico
      ↓
Automatización construida, validada y lista para activar
      ↓
Guía paso a paso para el setup que sí tienes que hacer tú
```

**No te dice "usa Zapier". Te pregunta cuánto quieres gastar, busca si hay algo mejor, y decide.**

---

## Cómo usarlo

Describe tu proceso en lenguaje natural:

```
Cada día tengo ideas de contenido que ejecuto sin planificación.
Publico en Instagram y YouTube todo a mano. Los DMs los respondo
uno por uno. Al final del día intento ver métricas pero cada
plataforma las tiene separadas.

Quiero recuperar ese tiempo.
```

FlowOS hace el resto: entrevista, diagrama, análisis de bottlenecks, ROI, herramienta, construcción, validación, guía de setup.

---

## Instalación manual (sin script)

**Claude Code:**
```bash
npm install -g @anthropic-ai/claude-code
cd FlowOS && claude
# Primera vez: autenticarte con tu cuenta Anthropic o API key
npx skills add discovery-interview fact-check token-efficiency automation-workflows
```

**GitHub Copilot:**
1. Abre la carpeta `FlowOS` en VS Code
2. Instala "GitHub Copilot" + "GitHub Copilot Chat" (Extensions)
3. Copilot Chat → `@Productivity Ecosystem Orchestrator` → describe tu proceso

---

## Agentes incluidos

| Agente | Rol | Versión |
|--------|-----|---------|
| **Orchestrator** | Director del pipeline — orquesta, no implementa | Claude Code + Copilot |
| **workflow-optimizer** | Decide la herramienta según presupuesto y restricciones | Claude Code + Copilot |
| **n8n-builder** | Construye workflows n8n completos e importables | Claude Code + Copilot |
| **solution-architect** | Diseña apps cuando el proceso necesita nueva UI | Claude Code + Copilot |
| **reality-checker** | Valida todo antes de entregar — defecto: NECESITA TRABAJO | Claude Code + Copilot |

## Skills incluidas

| Skill | Propósito |
|-------|-----------|
| `workflow-bottleneck-analyzer` | VSM + Índice de Bottleneck + priorización por ROI |
| `n8n-workflow-generator` | Patrones de nodos n8n + templates production-ready |

Skills base (instalar una vez dentro de la sesión `claude`):
```bash
npx skills add discovery-interview
npx skills add fact-check
npx skills add token-efficiency
npx skills add automation-workflows
```

Skills adicionales: FlowOS las descubre e instala automáticamente durante el proceso con `npx skills find/add` según el dominio de tu problema.

---

## Qué lo hace diferente

- **No hardcodea herramientas** — busca en el ecosistema de skills antes de recomendar nada
- **Conoce los límites de las APIs** — sabe qué no se puede automatizar en Instagram, TikTok, etc. y busca alternativas reales
- **Respeta tu presupuesto** — si dijiste $0, solo recomienda opciones gratuitas
- **Nada se entrega sin validación** — el Reality Checker bloquea el pipeline hasta que el output esté correcto
- **Te guía en cada setup manual** — URL directa, pasos exactos, qué copiar, dónde pegarlo

---

## Requisitos

- Node.js 18+ (para Claude Code o para `npx skills`)
- **Claude Code**: `npm install -g @anthropic-ai/claude-code` + cuenta Anthropic
- **Copilot**: VS Code + extensión GitHub Copilot (plan Free disponible)

---

## Estructura del repo

```
FlowOS/
├── install.sh                         ← Ejecuta esto primero
├── CLAUDE.md                          ← Claude Code: cargado automáticamente
├── .claude/
│   └── agents/                        ← Agentes para Claude Code
│       ├── workflow-optimizer.md
│       ├── n8n-builder.md
│       ├── solution-architect.md
│       └── reality-checker.md
├── .github/
│   ├── copilot-instructions.md        ← Copilot: cargado automáticamente en VS Code
│   ├── agents/                        ← Agentes para GitHub Copilot
│   └── skills/                        ← Skills para GitHub Copilot
└── skills/                            ← Skills para Claude Code
    ├── workflow-bottleneck-analyzer/
    └── n8n-workflow-generator/
```

---

## Parte del universo ARISE

FlowOS es el módulo de productividad de un ecosistema mayor. Hace una cosa: convierte procesos rotos en sistemas que funcionan solos.
