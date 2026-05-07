#!/bin/bash

# FlowOS — Setup Script
# Configura la versión Claude Code o GitHub Copilot según tu elección

# NO usar set -e — manejamos cada error individualmente para dar feedback claro

BOLD='\033[1m'
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# ─── helpers ──────────────────────────────────────────────────────────────────

ok()   { echo -e "  ${GREEN}✓${NC} $*"; }
warn() { echo -e "  ${YELLOW}⚠${NC}  $*"; }
err()  { echo -e "  ${RED}✗${NC} $*"; }
info() { echo -e "  ${CYAN}→${NC} $*"; }

# ─── banner ───────────────────────────────────────────────────────────────────

echo ""
echo -e "${BOLD}╔══════════════════════════════════════╗${NC}"
echo -e "${BOLD}║         FlowOS — Setup               ║${NC}"
echo -e "${BOLD}║  Productivity Automation Ecosystem   ║${NC}"
echo -e "${BOLD}╚══════════════════════════════════════╝${NC}"
echo ""
echo "FlowOS funciona en dos versiones. Elige la que mejor se adapta a ti:"
echo ""
echo -e "  ${CYAN}[1] Claude Code${NC}"
echo "      Agentes autónomos que ejecutan comandos reales."
echo "      Requiere: cuenta Anthropic — \$5 crédito gratis en console.anthropic.com"
echo ""
echo -e "  ${CYAN}[2] GitHub Copilot${NC}"
echo "      Agentes en VS Code con Copilot Chat."
echo "      Requiere: GitHub Copilot Free (50 chats/mes gratis)"
echo ""
echo -e "  ${CYAN}[3] Ambas${NC}"
echo "      El repo ya tiene los archivos de las dos versiones."
echo ""

read -rp "Tu elección [1/2/3]: " choice
echo ""

# ─── setup_claude ─────────────────────────────────────────────────────────────

setup_claude() {
  echo -e "${BOLD}── Claude Code ──────────────────────────${NC}"
  echo ""
  local ok_to_proceed=true

  # 1. Verificar Node.js existe
  if ! command -v node &>/dev/null; then
    err "Node.js no encontrado."
    echo "     Instala Node.js 18+ desde: https://nodejs.org"
    echo "     Luego vuelve a ejecutar: ./install.sh"
    ok_to_proceed=false
  else
    # 2. Verificar versión >= 18
    local node_major
    node_major=$(node --version | sed 's/v//' | cut -d. -f1)
    if [ "$node_major" -lt 18 ]; then
      err "Node.js $(node --version) — se requiere v18 o superior."
      echo "     Actualiza desde: https://nodejs.org"
      ok_to_proceed=false
    else
      ok "Node.js $(node --version)"
    fi
  fi

  # Si Node no cumple, salir de esta función (no del script completo)
  if [ "$ok_to_proceed" = false ]; then
    echo ""
    warn "Claude Code no pudo configurarse. Corrige lo anterior e intenta de nuevo."
    return 1
  fi

  # 3. Verificar npx
  if ! command -v npx &>/dev/null; then
    err "npx no encontrado (debería venir con Node.js)."
    warn "Intenta: npm install -g npx"
    return 1
  fi
  ok "npx disponible"

  # 4. Instalar Claude Code
  if command -v claude &>/dev/null; then
    ok "Claude Code $(claude --version 2>/dev/null | head -1) ya instalado"
  else
    info "Instalando Claude Code CLI..."
    if npm install -g @anthropic-ai/claude-code; then
      ok "Claude Code instalado"
    else
      err "No se pudo instalar Claude Code."
      echo ""
      echo "     Posibles causas:"
      echo "     • Permisos insuficientes → intenta con sudo:"
      echo "       sudo npm install -g @anthropic-ai/claude-code"
      echo "     • Sin conexión a internet"
      echo ""
      return 1
    fi
  fi

  # 5. Instrucciones de autenticación
  echo ""
  echo -e "${GREEN}${BOLD}  FlowOS (Claude Code) configurado.${NC}"
  echo ""
  echo -e "  ${BOLD}Siguientes pasos:${NC}"
  echo ""
  echo "  1. Autenticarte (una sola vez):"
  echo ""
  echo "     Opción A — Cuenta Anthropic (Pro/Max):"
  echo "       cd $(pwd)"
  echo "       claude"
  echo "       → elige 'Login with Anthropic'"
  echo ""
  echo "     Opción B — API key (pago por uso, más barato):"
  echo "       1. Ve a: https://console.anthropic.com/settings/keys"
  echo "       2. Click 'Create key' → copia el valor"
  echo "       3. En tu terminal:"
  echo "          export ANTHROPIC_API_KEY=sk-ant-..."
  echo "          echo 'export ANTHROPIC_API_KEY=sk-ant-...' >> ~/.zshrc"
  echo "       4. Luego: claude"
  echo ""
  echo "     Sin cuenta → \$5 gratis al registrarte en console.anthropic.com"
  echo ""
  echo "  2. Instalar las skills base (dentro de la sesión claude):"
  echo ""
  echo "     npx skills add discovery-interview"
  echo "     npx skills add fact-check"
  echo "     npx skills add token-efficiency"
  echo "     npx skills add automation-workflows"
  echo ""
  echo "     Las skills adicionales se instalan automáticamente"
  echo "     durante el proceso cuando FlowOS las necesita."
}

# ─── setup_copilot ────────────────────────────────────────────────────────────

setup_copilot() {
  echo -e "${BOLD}── GitHub Copilot ───────────────────────${NC}"
  echo ""

  # Verificar que los archivos .github/ están presentes
  if [ ! -f ".github/copilot-instructions.md" ]; then
    err "Archivos de Copilot no encontrados."
    echo "     Asegúrate de estar en la raíz del repo FlowOS."
    echo "     Carpeta actual: $(pwd)"
    return 1
  fi
  ok "Archivos de Copilot presentes en .github/"

  # Verificar VS Code CLI (opcional — solo para abrirlo automáticamente)
  echo ""
  if command -v code &>/dev/null; then
    ok "VS Code CLI detectado"
    info "Abriendo FlowOS en VS Code..."
    code . &
    echo ""
  else
    info "Abre esta carpeta en VS Code manualmente:"
    echo "     File → Open Folder → selecciona: $(pwd)"
    echo ""
    echo "     (Para habilitar el comando 'code .' en terminal:"
    echo "      VS Code → ⌘⇧P → 'Shell Command: Install code command')"
    echo ""
  fi

  echo "  Pasos dentro de VS Code:"
  echo ""
  echo "  1. Extensions (⇧⌘X) → buscar 'GitHub Copilot'"
  echo "     → Instala: GitHub Copilot + GitHub Copilot Chat"
  echo "     → Plan Free: https://github.com/features/copilot"
  echo ""
  echo "  2. Inicia sesión con GitHub cuando la extensión lo pida"
  echo ""
  echo "  3. Abre Copilot Chat (⌃⌘I) y escribe:"
  echo "     @Productivity Ecosystem Orchestrator"
  echo "     [describe tu proceso]"
  echo ""
  echo -e "  ${GREEN}${BOLD}FlowOS (Copilot) listo para usar en VS Code.${NC}"
}

# ─── main ─────────────────────────────────────────────────────────────────────

# Verificar que estamos en la raíz de FlowOS
if [ ! -f "CLAUDE.md" ] && [ ! -f ".github/copilot-instructions.md" ]; then
  err "Ejecuta este script desde la raíz del repo FlowOS."
  echo "   cd /ruta/a/FlowOS && ./install.sh"
  exit 1
fi

case "$choice" in
  1)
    setup_claude
    ;;
  2)
    setup_copilot
    ;;
  3)
    setup_claude
    claude_result=$?
    echo ""
    echo "────────────────────────────────────────"
    echo ""
    setup_copilot
    # Éxito global solo si al menos una versión funcionó
    if [ $claude_result -ne 0 ]; then
      echo ""
      warn "Claude Code tuvo errores. Copilot sí quedó configurado."
    fi
    ;;
  *)
    err "Opción no válida: '$choice'"
    echo "   Ejecuta ./install.sh de nuevo y elige 1, 2 o 3."
    exit 1
    ;;
esac

echo ""
echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}${BOLD}  FlowOS — setup completado${NC}"
echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo "  Parte del universo ARISE"
echo "  Built for people who think in systems."
echo ""
