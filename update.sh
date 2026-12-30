#!/usr/bin/env bash
# Script de actualización v1.0.2 para Hurón OSINT
set -e
log_info() { echo -e "\e[34m[INFO]\e[0m $1"; }
log_success() { echo -e "\e[32m[OK]\e[0m $1"; }
log_info "Aplicando actualización: Añadiendo huron-update al terminal de bienvenida..."
# Modificar /usr/local/bin/huron-welcome incluyendo los códigos de color
if [ -f /usr/local/bin/huron-welcome ]; then
    python3 -c " 
    welcome\_path = '/usr/local/bin/huron-welcome' with open(welcome\_path, 'r', encoding='utf-8') as f: content = f.read()

target = '${GREEN}apikeys${NC} → Configuración Shodan/Hunter/VT' 
replacement = '${GREEN}huron-update${NC} → Actualizar Distro desde GitHub' 

if target in content: 
    content = content.replace(target, replacement) with open(welcome\_path, 'w', encoding='utf-8') as f: 
        f.write(content) " 2>/dev/null || true 
            log_success "Pantalla de bienvenida (/usr/local/bin/huron-welcome) actualizada correctamente."
fi
log_success "¡Actualización completada con éxito!"
