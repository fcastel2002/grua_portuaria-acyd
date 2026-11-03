---
tags: [AyCD, parcial1]
fecha_parcial: 2026-09-29
---
# Plan de estudio — Parcial 1 AyCD (martes 29/09/2026)

> Progreso y tareas: [[01 PROGRESO]] · Errores a repasar: [[02 REGISTRO DE FALLOS]]

## Qué se evalúa
- Teoría y práctica de **Unidades 1, 2 y 3** (Planificación 2026, clase 9).
- Escrito, manuscrito, **a libro cerrado** (según indicaciones del Global 2020; asumimos igual).
- Vale 25 % de la nota final. Regularidad: 6 o más (hay recuperatorio).

## Las 6 preguntas que se repiten (2016, docx P1 y Global 2020 — textuales)
Fuente del texto: `05_Examenes/Global/Global_Virtual_2020.pdf`, págs. 1–4. Peso entre corchetes = peso en el Global 2020.

1. **[5 %] Automatismos industriales.** a) Esquematizar la estructura conceptual y componentes genéricos de un sistema de automatización y control industrial (diagrama de bloques conceptual). Indicar qué función básica cumple cada componente. b) Describir algunas medidas de seguridad básicas utilizadas en automatismos industriales.
2. **[5 %] Autómatas finitos.** a) Definir qué es un Autómata secuencial finito o Máquina de Estados Finitos (FSM) y sus componentes básicos: Estados, Acciones; Transiciones, Eventos o Condiciones. Representar gráficamente (en forma genérica). b) Explicar concepto y diferencias de distintos paradigmas de autómatas: Moore vs. Mealy.
3. **[10 %] GRAFCET.** a) Describir sus componentes básicos de Estructura: Etapas o Pasos (E), Transiciones (T), Enlaces dirigidos; e Interpretación: Acciones (A), Receptividad (R). Indicar sus "estados" posibles. b) Indicar las reglas básicas de evolución o funcionamiento del sistema representado mediante GRAFCET.
4. **[10 %] Funciones y arquitecturas básicas de PLCs.** a) Definir qué es un Controlador Programable (PLC), cuáles son sus características principales y su ámbito natural de aplicación. b) Describir brevemente la estructura funcional y componentes funcionales básicos de un sistema de PLC y su modelo de hardware, indicados en la **Figura 1 (IEC 61131-1)**.
5. **[10 %] Entorno normalizado y lenguajes (ST/SFC).** a) Describir brevemente el modelo de software de un sistema de PLC y sus componentes básicos, indicado en la **Figura 2 (IEC 61131-3)**. b) Describir brevemente los elementos de lenguajes de programación del modelo de software indicados en la **Figura 3 (IEC 61131-3)**.
6. **[10 %] Problema de aplicación GRAFCET / SFC.** Diseñar el programa de un sistema secuencial y representarlo de dos formas: a) GRAFCET → SFC; b) **pseudocódigo similar a ST** (declaración de variables/tipos, acciones y receptividades). En 2020: cinta 1 + robot + pallet de 10 cajas en cinta 2 + cinta 2 durante 9 s.

> Si el P1 mantiene la proporción del Global 2020, P1 y P2 valdrían ~10 % c/u y P3–P6 ~20 % c/u. **Es una extrapolación, no un dato.**
> Las Figuras 1, 2 y 3 vienen impresas en el enunciado del Global 2020.

**Riesgo:** el programa 2026 incluye temas que no aparecen en los exámenes viejos: Statecharts (Harel) y Stateflow, sistemas híbridos, seguridad funcional (IEC 61508 / 61131-6) y ciberseguridad, OOP en 61131-3, métodos de diseño de U3 (emulación SR, emulación del diagrama de estados, partición en fases, MBD), GEMMA, estructuración de GRAFCET (macroetapas, forzado, encapsulamiento). Las Redes de Petri figuran en el programa pero casi no aparecen en el deck 2026.

## Diagnóstico (22/09)
| Pregunta | Estado |
|---|---|
| P1 Estructura + seguridad | Bajo |
| P2 FSM + Moore/Mealy | Medio — concepto sí, Moore y Mealy invertidos |
| P3 GRAFCET | Bajo — reglas y tipos de acción |
| P4 PLC + Fig. 1 | Bajo — solo E/S |
| P5 Modelo SW IEC 61131-3 | Bajo |
| P6 Problema | Lógica bien (Ladder) · notación GRAFCET media · ST desde cero |

Multiple choice: 5/13. Dos respuestas con 80 % y 95 % de seguridad estaban mal → **medir con tests, no con sensación**. Perfil: muy bueno con la lógica, le cuestan los nombres; memoria visual fuerte.

## Método
1. **Diagrama primero, nombres después.** Cada pregunta se aprende como un dibujo; cada nombre pegado a una posición del dibujo; mnemotecnia para listas.
2. **Hoja en blanco.** Ver una vez → reproducir de memoria a mano → comparar con la ficha. Nunca releer dos veces seguidas.
3. **Explicarle a Claude.** Explicás como al profe; Claude repregunta y anota huecos en [[02 REGISTRO DE FALLOS]].
4. **ST por plantilla.** Un solo patrón GRAFCET → ST (CASE por etapa + salidas según etapa + TON/CTU/flancos): ejemplo resuelto → problemas con cada vez menos ayuda.
5. **Flashcards diarias** (15–20') de lo fallado, cada vez más espaciadas.
6. **Videos cortos verificados** solo para arrancar temas nuevos.

Respaldo de 2, 3 y 5: práctica de evocación y práctica espaciada (Dunlosky et al., 2013, *Psychological Science in the Public Interest* 14(1)); releer y subrayar son las de menor utilidad. 1 y 6 son adaptaciones al perfil, como apoyo.

**Sesión típica (2–3 h):** 15' flashcards → 45' tema nuevo (video + ficha + hoja en blanco) → 20' explicar → 45–60' problema.

## Calendario
| Día | Tema nuevo | Práctica |
|---|---|---|
| Mar 22 (opc. 30') | — | Moore/Mealy + un video de GRAFCET |
| Mié 23 | P2 + P3 | Explicar P2 y P3 · GRAFCET del taladro en papel |
| Jue 24 | ST desde Ladder (plantilla, TON, CTU, flancos) | Problema 2020 resuelto → taladro en ST · consulta 19 h si hay |
| Vie 25 | P4 + P5 con Figuras 1, 2 y 3 | Explicar P4 y P5 · problema nuevo |
| Sáb 26 | P1 + Statecharts/Stateflow + híbridos | Problema con paralelismo |
| Dom 27 | U3: métodos, MBD, GEMMA, estructuración GRAFCET | Oral intercalado P1–P5 · problema nuevo |
| Lun 28 | — | Simulacro completo a mano y cronometrado → corrección |
| Mar 29 mañana (45') | — | Flashcards de fallos + dibujar de memoria los 6 diagramas. Nada nuevo |

## Formato de cada ficha
1. Enunciado textual · 2. Diagrama (figura del profe + esquema propio) · 3. Respuesta modelo en vocabulario del profe, con fuente (archivo y página) · 4. Mnemotecnia · 5. Trampas · 6. Checklist de autocorrección para la hoja en blanco · 7. Repreguntas posibles.
