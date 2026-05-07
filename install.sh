#!/bin/bash

# FlowOS — Setup Script
# Configura la versión Claude Code o GitHub Copilot según tu elección

set -e

BOLD='\033[1m'
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo ""
echo -e "${BOLD}╔══════════════════════════════════════╗${NC}"
echo -e "${BOLD}║         FlowOS — Setup               ║${NC}"
echo -e "${BOLD}║  Productivity Automation Ecosystem   ║${NC}"
echo -e "${BOLD}╚══════════════════════════════════════╝${NC}"
echo ""
echo "FlowOS funciona en dos versiones. Elige la que mejor se adapta a ti:"
echo ""
echo -e "  ${CYAN}[1] Claude Code${NC}"
echo -e "      Agentes autónomos que ejecutan comandos reales."
echo -e "      Requiere: cuenta Anthropic (Pro/Max \$20-100/mes o API key pago por uso)"
echo -e "      Bonus: \$5 crédito gratis en console.anthropic.com para empezar"
echo ""
echo -e "  ${CYAN}[2] GitHub Copilot${NC}"
echo -e "      Agentes en VS Code con Copilot Chat."
echo -e "      Requiere: GitHub Copilot (plan Free incluye 50 chats/mes)"
echo -e "      Más accesible para empezar sin costo"
echo ""
echo -e "  ${CYAN}[3] Ambas${NC}"
echo -e "      Instalar las dos (el repo ya las tiene, solo configuras las herramientas)"
echo ""

read -p "Tu elección [1/2/3]: " choice
echo ""

setup_claude() {
  echo -e "${BOLD}→ Configurando versión Claude Code...${NC}"
  echo ""

  # Verificar Node.js
  if ! command -v node &> /dev/null; then
    echo -e "${RED}✗ Node.js no encontrado.${NC}"
    echo "  Instala Node.js desde: https://nodejs.org (versión 18 o superior)"
    exit 1
  fi
  echo -e "${GREEN}✓ Node.js $(node --version)${NC}"

  # Instalar Claude Code si no está
  if ! command -v claude &> /dev/null; then
    echo -e "${YELLOW}→ Instalando Claude Code CLI...${NC}"
    npm install -g @anthropic-ai/claude-code
    echo -e "${GREEN}✓ Claude Code instalado${NC}"
  else
    echo -e "${GREEN}✓ Claude Code $(claude --version) ya instalado${NC}"
  fi

  # Instalar skills externas
  echo ""
  echo -e "${YELLOW}→ Instalando skills externas (siempre la última versión)...${NC}"
  npx skills add discovery-interview 2>/dev/null && echo -e "${GREEN}  ✓ discovery-interview${NC}" || echo -e "${YELLOW}  ⚠ discovery-interview — instalar manualmente: npx skills add discovery-interview${NC}"
  npx skills add fact-check 2>/dev/null && echo -e "${GREEN}  ✓ fact-check${NC}" || echo -e "${YELLOW}  ⚠ fact-check — instalar manualmente: npx skills add fact-check${NC}"
  npx skills add token-efficiency 2>/dev/null && echo -e "${GREEN}  ✓ token-efficiency${NC}" || echo -e "${YELLOW}  ⚠ token-efficiency — instalar manualmente: npx skills add token-efficiency${NC}"
  npx skills add automation-workflows 2>/dev/null && echo -e "${GREEN}  ✓ automation-workflows${NC}" || echo -e "${YELLOW}  ⚠ automation-workflows — instalar manualmente: npx skills add automation-workflows${NC}"

  echo ""
  echo -e "${GREEN}${BOLD}✓ FlowOS (Claude Code) listo.${NC}"
  echo ""
  echo "  Próximo paso:"
  echo -e "  ${CYAN}1. Autenticarte:${NC} abre una nueva sesión con: claude"
  echo -e "     → Si tienes cuenta Anthropic (Pro/Max): elige 'Login with Anthropic'"
  echo -e "     → Si prefieres API key: console.anthropic.com → API Keys → Create key"
  echo -e "       luego: export ANTHROPIC_API_KEY=sk-... (agrégalo a tu ~/.zshrc)"
  echo ""
  echo -e "  ${CYAN}2. Usar FlowOS:${NC} escribe cualquier proceso que quieras optimizar y FlowOS"
  echo -e "     orquestará el pipeline completo automáticamente."
}

setup_copilot() {
  echo -e "${BOLD}→ Configurando versión GitHub Copilot...${NC}"
  echo ""
  echo "Los archivos de la versión Copilot ya están en .github/"
  echo ""
  echo "  Pasos para activarla en VS Code:"
  echo ""
  echo -e "  ${CYAN}1. Abrir esta carpeta en VS Code:${NC}"
  echo -e "     code ."
  echo ""
  echo -e "  ${CYAN}2. Instalar la extensión GitHub Copilot:${NC}"
  echo -e "     → Ve a Extensions (⇧⌘X)"
  echo -e "     → Busca 'GitHub Copilot'"
  echo -e "     → Instala 'GitHub Copilot' y 'GitHub Copilot Chat'"
  echo ""
  echo -e "  ${CYAN}3. Activar agentes:${NC}"
  echo -e "     → Abre Copilot Chat (⌃⌘I)"
  echo -e "     → Escribe @Productivity Ecosystem Orchestrator"
  echo -e "     → Describe tu proceso"
  echo ""
  echo -e "  ${CYAN}Plan recomendado:${NC} GitHub Copilot Free (50 chats/mes gratis)"
  echo -e "     → github.com/features/copilot"
  echo ""
  echo -e "${GREEN}${BOLD}✓ FlowOS (Copilot) listo para usar en VS Code.${NC}"
}

case $choice in
  1)
    setup_claude
    ;;
  2)
    setup_copilot
    ;;
  3)
    setup_claude
    echo ""
    echo "────────────────────────────────────────"
    echo ""
    setup_copilot
    ;;
  *)
    echo -e "${RED}Opción no válida. Ejecuta ./install.sh de nuevo.${NC}"
    exit 1
    ;;
esac

echo ""
echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}${BOLD}FlowOS instalado correctamente.${NC}"
echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "Repositorio: github.com/[tu-usuario]/FlowOS"
echo "Parte del universo ARISE — Built for people who think in systems."
echo ""
