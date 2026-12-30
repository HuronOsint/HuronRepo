#!/usr/bin/env bash
# Script de actualización v1.0.1 ejecutado remotamente por huron-update

set -e

log_info()    { echo -e "\e[34m[INFO]\e[0m $1"; }
log_success() { echo -e "\e[32m[OK]\e[0m $1"; }

log_info "Aplicando actualización v1.0.1: Añadiendo opción huron-update al terminal de bienvenida..."

# Modificar /usr/local/bin/huron-welcome para incluir huron-update
if [ -f /usr/local/bin/huron-welcome ]; then
    python3 -c "
import sys

welcome_path = '/usr/local/bin/huron-welcome'
with open(welcome_path, 'r', encoding='utf-8') as f:
    content = f.read()

# Si no tiene ya huron-update
if 'huron-update' not in content:
    target_str = 'apikeys'
    replacement_str = 'huron-update'
    content = content.replace('apikeys      → Configuración Shodan/Hunter/VT', 'huron-update  → Actualizar Distro desde GitHub')
    with open(welcome_path, 'w', encoding='utf-8') as f:
        f.write(content)
" 2>/dev/null || true
    log_success "Pantalla de bienvenida (/usr/local/bin/huron-welcome) actualizada."
fi

log_success "¡Actualización v1.0.1 completada con éxito!"
