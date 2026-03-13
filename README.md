# 🧠 Project Documentation Skill

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Este repositorio contiene un skill o "plantilla de documentación" para proyectos de software, optimizado para trabajar con agentes de inteligencia artificial como **Google Antigravity** y **Claude Code**. Incluye archivos predefinidos y reglas para mantener un registro ordenado del contexto, problemas y avances del proyecto.

## 📁 Archivos incluidos

- `context.md`: Visión general del proyecto, arquitectura, decisiones clave.
- `fix.md`: Bitácora de errores y soluciones implementadas.
- `avances.md`: Seguimiento de progreso (completado, en curso, pendiente).
- `.docs-config.json`: Configuración para agentes IA (opcional).

## 🚀 Cómo usar este skill en tu proyecto

### Opción 1: Usar como template en GitHub
1. Haz clic en el botón "Use this template" en este repositorio.
2. Crea un nuevo repositorio para tu proyecto.
3. Clona tu nuevo repositorio y empieza a trabajar.

### Opción 2: Copiar manualmente
```bash
curl -O https://raw.githubusercontent.com/Tiomexx/project-docs-skill/main/context.md
curl -O https://raw.githubusercontent.com/Tiomexx/project-docs-skill/main/fix.md
curl -O https://raw.githubusercontent.com/Tiomexx/project-docs-skill/main/avances.md
curl -O https://raw.githubusercontent.com/Tiomexx/project-docs-skill/main/.docs-config.json
```

### Opción 3: Usar script de inicialización (incluido)
Ejecuta el script `init-skill.sh` en la raíz de tu proyecto existente:
```bash
bash <(curl -s https://raw.githubusercontent.com/Tiomexx/project-docs-skill/main/init-skill.sh)
```

## 🤖 Configuración para agentes IA

### En Google Antigravity
1. Crea un nuevo agente personalizado.
2. En el campo de instrucciones, pega el contenido del archivo `AGENT_PROMPT.md` (incluido en este repositorio).
3. Asegúrate de que el agente tenga permisos de lectura/escritura en los archivos del proyecto.

### En Claude Code
- Si usas Claude en web/escritorio, copia el prompt de `AGENT_PROMPT.md` al inicio de cada conversación.
- Si usas la API, incluye el prompt en el `system message`.

## 📌 Comandos disponibles (para interactuar con el agente)

- `@doc help`: Muestra ayuda.
- `@doc update context`: Actualiza el archivo `context.md` (modo guiado).
- `@doc log fix`: Registra un nuevo fix en `fix.md`.
- `@doc log progress`: Añade un avance a `avances.md`.
- `@doc status`: Muestra un resumen del estado actual.
- `@doc review`: Revisa cambios recientes y sugiere actualizaciones.

## 📄 Licencia

MIT © [Tiomexx](https://github.com/Tiomexx)
