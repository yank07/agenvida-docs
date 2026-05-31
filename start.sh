#!/bin/bash
# Agenvida — Launch script
# Starts the Django API and the Expo mobile dev server

ROOT="$(cd "$(dirname "$0")" && pwd)"
API="$ROOT/agenvida-api"
MOBILE="$ROOT/agenvida-mobile"

API_PORT=8000
EXPO_PORT=19006

# ── Colors ──────────────────────────────────────────────────────────────────
BLUE='\033[0;34m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'
RED='\033[0;31m'; BOLD='\033[1m'; NC='\033[0m'

print() { echo -e "${BOLD}${1}${NC} ${2}"; }

# ── Cleanup on exit ──────────────────────────────────────────────────────────
cleanup() {
  echo ""
  print "$YELLOW" "Stopping servers..."
  kill "$DJANGO_PID" "$EXPO_PID" 2>/dev/null
  wait "$DJANGO_PID" "$EXPO_PID" 2>/dev/null
  print "$GREEN" "Done."
}
trap cleanup EXIT INT TERM

# ── Kill any previous instances ──────────────────────────────────────────────
pkill -f "manage.py runserver" 2>/dev/null
pkill -f "expo start" 2>/dev/null
sleep 1

# ── Start Django API ─────────────────────────────────────────────────────────
print "$BLUE" "▶  Starting Django API on http://localhost:$API_PORT ..."
cd "$API"
DJANGO_SETTINGS_MODULE=config.settings.development \
  venv/bin/python manage.py runserver "$API_PORT" \
  > /tmp/agenvida-django.log 2>&1 &
DJANGO_PID=$!

# Wait until Django is accepting connections
for i in $(seq 1 20); do
  curl -s -o /dev/null "http://localhost:$API_PORT/admin/" && break
  sleep 0.5
done
print "$GREEN" "✓  Django API ready"

# ── Start Expo ───────────────────────────────────────────────────────────────
print "$BLUE" "▶  Starting Expo on http://localhost:$EXPO_PORT ..."
cd "$MOBILE"
EXPO_PUBLIC_API_URL="http://localhost:$API_PORT" \
  npx expo start --web --port "$EXPO_PORT" \
  > /tmp/agenvida-expo.log 2>&1 &
EXPO_PID=$!

# Wait until Metro is bundling
for i in $(seq 1 30); do
  grep -q "Waiting on\|Metro" /tmp/agenvida-expo.log 2>/dev/null && break
  sleep 0.5
done
print "$GREEN" "✓  Expo ready — opening browser..."
open "http://localhost:$EXPO_PORT"

# ── Summary ──────────────────────────────────────────────────────────────────
echo ""
echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "  ${GREEN}${BOLD}Agenvida is running${NC}"
echo -e "  API    → ${BLUE}http://localhost:$API_PORT${NC}"
echo -e "  Admin  → ${BLUE}http://localhost:$API_PORT/admin/${NC}"
echo -e "  App    → ${BLUE}http://localhost:$EXPO_PORT${NC}"
echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "  Logs:"
echo -e "    Django → ${YELLOW}tail -f /tmp/agenvida-django.log${NC}"
echo -e "    Expo   → ${YELLOW}tail -f /tmp/agenvida-expo.log${NC}"
echo -e "  Press ${BOLD}Ctrl+C${NC} to stop both servers."
echo ""

wait
