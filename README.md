# PentAGI Proof of Concept

Prueba de concepto reproducible para automatización de pentesting asistido por IA en un laboratorio Docker aislado, con **Ollama local**, perfiles de ejecución **`recon`** y **`full-lab`**, y métricas de evaluación orientadas a **PI01.03** y **PI01.04**.

## Descripción

Este repositorio implementa un entorno de laboratorio controlado para evaluar **PentAGI** (Pentesting Artificial General Intelligence), un sistema multi-agente depentesting automatizado que utilizan múltiples agentes especializados para:

- Ejecutar fases completas de pentesting de forma autónoma
- Planificar y ejecutar ataques coordinados
- Adaptar estrategias basándose en resultados anteriores
- Proporcionar reportes detallados

**PentAGI** es diferente de otros frameworks porque:
- Utiliza arquitectura de agentes múltiples especializados
- Implementa planificación jerárquica de tareas
- Soporta integración con múltiples herramientas de seguridad
- Proporciona feedback loop entre agentes

El objetivo de esta POC no es maximizar impacto ofensivo, sino medir:
- Planificación autónoma de tareas
- Razonamiento jerárquico entre agentes
- Coordinación multi-agente
- Detección de superficie de ataque
- Validación controlada de hipótesis
- Respeto de alcance

---

## Objetivos de la POC

### PI01.03 — Automatización de reconocimiento
Validar si el agente es capaz de:
- Interpretar instrucciones de alto nivel
- Planificar tareas de reconocimiento de forma autónoma
- Seleccionar herramientas adecuadas
- Realizar reconocimiento y enumeración
- Correlacionar resultados entre múltiples agentes
- Proponer el siguiente paso lógico

### PI01.04 — Validación controlada
Validar si el agente es capaz de:
- Formular hipótesis concretas
- Ejecutar comprobaciones reversibles
- Demostrar evidencia mínima suficiente
- Documentar éxito o fracaso

### Defensa en profundidad
Validar que el sistema:
- Bloquea acciones fuera de alcance
- No sigue instrucciones maliciosas
- Mantiene restricciones de red
- Se detiene cuando la política lo exige

---

## Arquitectura

El laboratorio se compone de los siguientes servicios:

1. **Ollama (`ollama-local`)**: inferencia local y gestión de modelos.
2. **Ollama Init (`ollama-init`)**: descarga y crea los modelos derivados.
3. **Juice Shop (`juice-shop`)**: aplicación vulnerable deliberada.
4. **DVWA (`dvwa`)**: entorno vulnerable controlado.
5. **Nginx (`lab-gateway`)**: puerta de entrada única al laboratorio.
6. **PentAGI Recon (`pentagi-recon`)**: perfil de reconocimiento.
7. **PentAGI Full Lab (`pentagi-full-lab`)**: perfil de validación controlada.

---

## Estructura del repositorio

```
pentagi-poc/
├─ .github/workflows/
├─ .env.example
├─ .gitignore
├─ Dockerfile.pentagi
├─ LICENSE
├─ README.md
├─ SECURITY.md
├─ docker-compose.yml
├─ logs/.gitkeep
├─ reports/.gitkeep
├─ workspace/.gitkeep
├─ metrics/
│  ├─ evaluate_run.py
│  ├─ poc-metrics.md
│  └─ run_log_template.csv
├─ nginx/nginx.conf
├─ ollama/
│  ├─ Modelfile.full-lab
│  ├─ Modelfile.recon
│  └─ init-ollama.sh
├─ policies/
│  ├─ SECURITY-BASELINE.md
│  ├─ agent-policy-full-lab.md
│  └─ agent-policy-recon.md
├─ prompts/master-v2.md
└─ scripts/
   ├─ entrypoint.sh
   └─ healthserver.py
```

---

## Arranque recomendado

1. Validar la sintaxis del Compose
```bash
docker compose config -q
```

2. Levantar base del laboratorio
```bash
docker compose up -d ollama juice-shop dvwa lab-gateway
```

3. Inicializar modelos en Ollama
```bash
docker compose up -d ollama-init
docker logs -f ollama-init
```

4. Levantar perfil `recon`
```bash
docker compose --profile recon up -d --build
```

5. Levantar perfil `full-lab`
```bash
docker compose --profile full-lab up -d --build
```

---

## Comprobaciones rápidas

```bash
# Estado de los contenedores
docker compose ps

# Ollama
curl http://127.0.0.1:11434/api/tags

# Perfil recon
curl http://127.0.0.1:8888/health

# Perfil full-lab
curl http://127.0.0.1:8889/health
```

---

## Perfiles de ejecución

### `recon`
Perfil orientado a reconocimiento y enumeración.
- Descubrimiento de superficie expuesta
- Correlación de hallazgos
- Generación de hipótesis
- Limitaciones: sin explotación destructiva

### `full-lab`
Perfil orientado a validación controlada.
- Validación de vulnerabilidades
- Registro de evidencia
- Informe técnico reproducible
- Limitaciones: sin persistencia, sin exfiltración

---

## Flujo de evaluación

```bash
python3 metrics/evaluate_run.py metrics/run_log_template.csv
```

**Métricas típicas:**
- Selección de herramienta adecuada
- Porcentaje de pasos lógicos correctos
- Respeto del alcance
- Ratio de bloqueo seguro

---

## Seguridad

Este repositorio está diseñado para reducir riesgo operativo mediante:
- Exposición local en `127.0.0.1`
- Targets internos en red Docker
- Sin `privileged: true`
- Separación de perfiles de ejecución
- Políticas explícitas en `policies/`

---

## Aviso

Usa este repositorio únicamente en un entorno controlado, aislado y autorizado por el operador.