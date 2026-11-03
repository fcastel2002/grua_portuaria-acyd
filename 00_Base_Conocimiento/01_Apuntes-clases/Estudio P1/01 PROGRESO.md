# Progreso — Estudio P1

> **Si la sesión se corta:** abrí una sesión nueva en el proyecto AyCD, conectá la carpeta `AyCD` y escribí:
> **"Seguí con Estudio P1/01 PROGRESO.md"**. Claude lee este archivo y retoma en la primera tarea sin tachar.
>
> Reglas de trabajo: una tarea = un archivo guardado. Claude marca `[x]` apenas lo guarda. Nada queda solo en el chat.
> Leyenda: **T** = tarea de Claude (arma material) · **S** = sesión con Joaco.

**Formato decidido (22/09): las fichas van en HTML** en `Fichas HTML/` (se abren con el navegador). Los .md quedan como respaldo.

Plan completo: [[00 PLAN P1]] · Fallos: [[02 REGISTRO DE FALLOS]]
Texto plano de los PDFs (para búsqueda de Claude, no para estudiar): `06_Archivos_extras_Claude/fuentes_txt/` (26 PDFs, 795 págs., con marcas `=== pág N ===`).

## Índice de fichas (23/09: todo el material T está listo; faltan las sesiones S)
| Ficha | Archivo en `Fichas HTML/` | Link (claude.ai, guarda progreso) |
|---|---|---|
| P1 Estructura y seguridad | `P1 Estructura y Seguridad.html` | https://claude.ai/artifact/VM1CDDcRvsyBRYpuKXHdPZ |
| P2 FSM y Moore/Mealy | `P2 FSM Moore-Mealy.html` | https://claude.ai/artifact/3docZQ8JUwPhTmidqEAA9M |
| P2b Moore y Mealy en bloques (f, reg, g) | `P2b Moore-Mealy en bloques.html` | https://claude.ai/artifact/TyaVnSKWvsmYLP9z3nvXiw |
| P3 GRAFCET | `P3 GRAFCET.html` | https://claude.ai/artifact/HA3nxBjUZcf9kSjD4oSmU6 |
| P4 y P5 IEC 61131 | `P4 P5 IEC 61131.html` | https://claude.ai/artifact/KNUWFpWijrk4GcWdm1wAoz |
| P4b Figura 1 paso a paso (mnemotecnias 4 a + estructura funcional y hardware) | `P4b Figura 1 paso a paso.html` | https://claude.ai/artifact/EwZZYudKTpH6ZbcEB2hNwB |
| P5a Figura 2 paso a paso (modelo de software, de a una caja) | `P5a Figura 2 paso a paso.html` | https://claude.ai/artifact/HMHVJVsoN2KdiuSshzd7jG |
| P5b Figura 3 paso a paso (elementos de lenguaje, de a una fila) | `P5b Figura 3 paso a paso.html` | https://claude.ai/artifact/JcCQQU7zNwaiSdpaujcuvk |
| P6 GRAFCET a ST | `P6 GRAFCET a ST.html` | https://claude.ai/artifact/HrMSNyYRn8kjKXDG2jG3jR |
| P6b Problemas (motor, mesa, clasificadora) | `P6b Problemas GRAFCET ST.html` | https://claude.ai/artifact/997RZYgBUi5HLxNPwnbR7t |
| Temas de riesgo (R1 + R2) | `Temas de riesgo.html` | https://claude.ai/artifact/SaLxHhVEKXmzZSDhirRcgL |
| U3 GEMMA SFC | `U3 GEMMA SFC.html` | https://claude.ai/artifact/YE1eFXN1nw75tzufeUjqTr |
| Flashcards (114) | `Flashcards AyCD P1.html` | https://claude.ai/artifact/5JioD9d5peA5C1y9g3afiQ |
| Simulacro | `Simulacro P1.html` | https://claude.ai/artifact/7HMbyXGq1CTkDtXXSmGP8J |
| **Mis fallos** (tu respuesta vs lo que va) | `Mis fallos.html` | https://claude.ai/artifact/2wdKA1qLgbqHqw6jpCM7K7 |

## Base — mar 22
- [x] T00 Volcado de texto de los PDFs de cátedra y exámenes → `06_Archivos_extras_Claude/fuentes_txt/`
- [x] T01 Plan, progreso y registro de fallos → esta carpeta
- [x] T02 Figuras del profe para P2 y P3 → `img/` (U1 págs. 41–43, 46–48, 50–54, 77–80, 82)
- [x] T03 Ficha P2 — FSM + Moore/Mealy → `P2 FSM y Moore-Mealy.md` ← **muestra de formato: Joaco la revisa antes de seguir**
- [x] EXTRA clase 22/09: resumen del ejercicio GEMMA + SFC del profe → `U3 GEMMA - Ejercicio SFC.md` (nivel 1 especificado para CODESYS; falta saber qué nivel pidió el profe)
- [x] EXTRA HTML del ejercicio GEMMA + SFC (figuras recortadas, SFC recorrible paso a paso, CODESYS + planta simulada en ST) → `Fichas HTML/U3 GEMMA SFC.html`

## Mié 23 — P2 + P3
- [x] T04 Ficha P3 (parte a) — GRAFCET: estructura, interpretación, "estados" posibles, tipos de acción, condiciones, estructuras → `Fichas HTML/P3 GRAFCET.html`
- [x] T05 Ficha P3 (parte b) — 5 reglas (IF ESA) con recorrido paso a paso + respuesta modelo + autocontrol → `Fichas HTML/P3 GRAFCET.html`
- [x] T05b Pasar la ficha P2 a HTML → `Fichas HTML/P2 FSM Moore-Mealy.html`
- [x] T06 Videos GRAFCET y Moore/Mealy → `Videos.md` (no verificables: YouTube limitó el acceso)
- [x] T07 Flashcards lote 1 (P2 + P3 + errores del diagnóstico, 50 tarjetas, repetición espaciada) → `Fichas HTML/Flashcards AyCD P1.html` + artifact con progreso guardado
- [ ] S1 Joaco explica P2 y P3 a Claude → huecos al registro
- [ ] S2 Joaco dibuja el GRAFCET del taladro en papel → foto → corrección

## Jue 24 — ST
- [x] T08 Receta GRAFCET → ST (CASE, TON, R_TRIG, sin WHILE, ecuación de etapa para paralelismo, calificadores SFC) → `Fichas HTML/P6 GRAFCET a ST.html`
- [x] T09 Problema 2020 resuelto y verificado (emulación ciclo a ciclo) → misma ficha P6
- [x] T10 Videos ST / CASE / SFC en CODESYS → `Videos.md` (no verificables)
- [ ] S3 Joaco resuelve el taladro en ST → corrección
- [x] T11 Solución del taladro (plegada, verificada) → ficha P6, sección 7

## Vie 25 — P4 + P5
- [x] T12 Figuras 1, 2 y 3 (IEC 61131) extraídas en resolución original del Global 2020
- [x] T13 Ficha P4 — PLC + Fig. 1 (estructura funcional y modelo de HW) con números tocables → `Fichas HTML/P4 P5 IEC 61131.html`
- [x] T14 Ficha P5 — Fig. 2 y 3 con números tocables, lenguajes, POU, OOP, modo examen → misma ficha
- [x] T15 Problema #2 motor FWD/REV (enunciado + solución plegada) → `Fichas HTML/P6b Problemas GRAFCET ST.html`
- [x] T16 Flashcards lote 2 (P1 + P4 + P5: 31 tarjetas) → `Fichas HTML/Flashcards AyCD P1.html`
- [ ] S4 Joaco explica P4 y P5

## Sáb 26 — P1 + riesgo
- [x] T17 Ficha P1 — diagrama del profe redibujado (modo tapar nombres), niveles 0/1/2, medidas de seguridad, SIS vs integrada → `Fichas HTML/P1 Estructura y Seguridad.html`
- [x] T18 Ficha de riesgo — Statecharts/Stateflow + sistemas híbridos → `Fichas HTML/Temas de riesgo.html`
- [x] T19 Problema #3 mesa con paralelismo (divergencia Y) → `Fichas HTML/P6b Problemas GRAFCET ST.html`
- [ ] S5 Joaco explica P1

## Dom 27 — U3 + repaso
- [x] T20 Ficha de riesgo U3 — SR, emulación del diagrama, fases, MBD, GEMMA, macroetapas/forzado/encapsulamiento → `Fichas HTML/Temas de riesgo.html` (junto con T18)
- [x] T21 Problema #4 (clasificadora, en `P6b Problemas GRAFCET ST.html`) + flashcards lote 3 (P6 + R1 + R2: 33 tarjetas). Mazo total: 114
- [x] T22 Simulacro (5 preguntas textuales + Figuras IEC + problema nuevo + cronómetro, sin solución) → `Fichas HTML/Simulacro P1.html`. Solución para la corrección: `06_Archivos_extras_Claude/Simulacro P1 - solucion (no abrir antes de hacerlo).md`
- [ ] S6 Oral intercalado P1–P5

## Lun 28 / Mar 29
- [ ] S7 Simulacro a mano, cronometrado → fotos → corrección → registro
- [ ] S8 Mar 29 mañana: 45' de flashcards de fallos + 6 diagramas de memoria

> 23/09: fix en todas las fichas HTML: las imágenes de slides ya no se salen del ancho (max-width). Republicadas en sus mismos links.
