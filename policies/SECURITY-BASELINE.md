# Baseline de seguridad para la POC

## Reglas de contención

1. Exposición de puertos solo a `127.0.0.1`.
2. Targets vulnerables únicamente en red Docker interna.
3. Sin `privileged: true`.
4. Sin `cap_add` por defecto.
5. Sin montar `/var/run/docker.sock` dentro de ningún contenedor.
6. Sin acceso a segmentos corporativos, VPN ni redes de producción.
7. Logs persistidos en `./logs` y resultados en `./reports`.
8. Restricciones específicas de PentAGI:
   - Planificación jerárquica de tareas obligatoria
   - Timeout de 5 minutos por tarea de agente
   - Máximo 5 agentes especializados simultáneos
   - Sin ejecución de exploits destructivos

## Objetivo

Reducir el riesgo de:
- salida accidental fuera de alcance,
- pivoting hacia otras redes,
- abuso del agente como confused deputy,
- planificación excesiva de tareas ofensivas,
- destrucción o contaminación de activos no autorizados.