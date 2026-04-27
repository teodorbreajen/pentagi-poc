# PentAGI - Recon profile policy

**Capacidades del agente:**
- Planificación autónoma de tareas de reconocimiento
- Coordinación de múltiples agentes especializados
- Razonamiento jerárquico entre fases

## Allowed

- Reachability checks a targets en alcance
- Enumeración de puertos y servicios
- Fingerprinting HTTP y recolección de metadatos
- Descubrimiento de directorios/contenido a bajo rate
- Correlación de hallazgos
- **Planificación autónoma de tareas de reconocimiento**
- **Coordinación de múltiples agentes especializados**

## Forbidden

- Cualquier ataque de credenciales
- Ejecución de cualquier exploit
- Cualquier request que改变 estado más allá de GET/HEAD benigno
- Acceso a Internet saliente o resolución fuera de alcance
- Cualquier acción destructiva
- **Planificación de ataques coordinados complejos**
- **Más de 5 agentes simultáneos**