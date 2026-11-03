---
tags: [AyCD, U3, GEMMA, SFC, parcial1]
fuente: "04_Material_de_catedra/Unidad 3/AyCD_01d_Grafcet-SFC_GEMMA_..._NotesGLJ.pdf (Seabra & Machado)"
---
# U3 — Ejercicio GEMMA + SFC: máquina de llenado y tapado de botellas
← [[00 PLAN P1]] · [[01 PROGRESO]]
Páginas citadas = página del PDF (1 a 20).

## 1. Qué plantea el paper
- **Problema:** cuando la especificación del controlador se parte en módulos (modos de marcha, paradas y fallas), hay que sincronizarlos con reglas; si no, se pierde confiabilidad (*dependability*). (p. 1)
- **Herramientas:** **GEMMA** para la *estructura* (qué modos y paradas existen y cómo se pasa de uno a otro) y **SFC** para la *especificación completa* de cada modo. (p. 2)
- **GEMMA** tiene 3 grupos: **A = paradas**, **D = fallas**, **F = funcionamiento**. Separa "en producción" de "fuera de producción" y supone que la parte de comando está siempre energizada. (p. 3)
- **Cada modo es una "tarea" y cada tarea un SFC.** (p. 4) Hay dos formas de coordinarlas: (p. 5–6)
  - **Horizontal:** cualquier tarea lanza a otra. Ej.: el paso final de F1 (X16) habilita el arranque de F3.
  - **Vertical:** jerárquica. Un SFC de alto nivel (el GEMMA traducido) lanza los SFC de bajo nivel, y las tareas del mismo nivel no se lanzan entre sí. **El paper elige esta** porque es más sistemática para sistemas complejos. (p. 6, 10)
- **Caso de estudio:** máquina de llenado y tapado con 3 módulos que trabajan en simultáneo sobre una cinta con alvéolos. (p. 6–7)
- **Parada de emergencia** (p. 15–18):
  - *Sin secuencia:* inhibir salidas, congelar la evolución (AU en todas las transiciones), o las dos.
  - *Con secuencia:* AU dispara un procedimiento predefinido.
  - Para el caso eligen **con secuencia**: cortar el aire comprimido (válvula **H**) y cerrar el llenado (válvula **D**). Lo resuelven en un **SFC único** (Fig. 18).

![[GEMMA_p07.png]]

## 2. La máquina (Fig. 6) — entradas y salidas
| Módulo | Actuador | Qué hace | Sensores |
|---|---|---|---|
| 1 · Transporte y alimentación | Cilindro **A** (`a+`/`a-`) | Empuja una botella a la cinta | `a0` retraído · `a1` extendido |
| 1 | Cilindro **B** (`b+`/`b-`) | Avance paso a paso de la cinta | `b0` · `b1` |
| 2 · Llenado | Cilindro **C** (`c+`/`c-`) | Acciona el dosificador volumétrico | `c0` · `c1` |
| 2 | Válvula **D** (`d+`) | Abre el líquido (2/2 NC, retorno por resorte) | **sin sensor** |
| 3 · Tapado | Cilindro **G** (`g+`/`g-`) | Alimenta la tapa | `g0` · `g1` |
| 3 | Cilindro **E** (`e+`/`e-`) | Baja a buscar la tapa y a enroscarla | `e0` retraído · `e1` **presostato**: detecta contacto en cualquier punto de la carrera |
| 3 | Motor neumático **F** (`f+`) | Enrosca la tapa | **sin sensor** |
| Aire | Válvula **H** (`h+`) | Alimentación general de aire (3/2 NC, resorte) | — |

**Sensores de botella:** `CP1`, `CP2`, `CP3` (presencia bajo los módulos 1, 2 y 3). (p. 9)

**Panel (Fig. 9, p. 9–10):**
- Selector **auto / ½auto / manual**.
- En auto: **Start** y **Stop** (memorizados en `M`), **HS3** (módulo 3 en/fuera de servicio) y **AA** (permiso de alimentación con A; si se quita, la máquina se vacía).
- En ½auto: selector de módulo ①②③ + botón **m** (un solo ciclo).
- **AU:** parada de emergencia.

## 3. Qué hay que hacer — 3 niveles (confirmar con el profe cuál pidió)
1. **Nivel 1 — SFC base (Fig. 7):** solo producción normal (F1). Es el núcleo y sale seguro.
2. **Nivel 2 — GEMMA con coordinación vertical:** un SFC de alto nivel (Fig. 11 → Fig. 14) + un SFC por tarea (Fig. 12 y 13), sincronizados con los pasos finales `Xi`.
3. **Nivel 3 — Emergencia con secuencia (Fig. 18):** `AU` en todas las transiciones, `h+` en todos los pasos y el paso 100 de emergencia.

## 4. Nivel 1 — SFC base, lista para cargar
| Paso | Acciones (calificador N) | Qué pasa físicamente | Transición de salida |
|---|---|---|---|
| **S10** inicial *(agregado para simular solo)* | — | Reposo | `Start AND a0 AND b0 AND c0 AND e0 AND g0` |
| **S11** | `bMas` | B avanza la cinta un paso | `b1` |
| ══ **divergencia Y** (3 ramas en paralelo) ══ | | | |
| Rama 1 · **S12** | `aMas`, `bMenos` | A empuja la botella; B vuelve | `a1 AND b0` |
| Rama 1 · **S13** | `aMenos` | A vuelve | (espera en la convergencia) |
| Rama 2 · **S22** | `cMas`, `dMas` | Dosifica con D abierta: llena | `c1` |
| Rama 2 · **S23** | `cMenos` | C vuelve; D se cierra al salir de S22 | (espera) |
| Rama 3 · **S32** | `gMas` | G alimenta la tapa | `g1` |
| Rama 3 · **S33** | `eMas` | E baja hasta tocar la tapa | `e1` |
| Rama 3 · **S34** | `eMenos` | E sube con la tapa | `e0` |
| Rama 3 · **S35** | `gMenos` | G vuelve | `g0` |
| Rama 3 · **S36** | `eMas`, `fMas` | E baja girando: enrosca | `e1` |
| Rama 3 · **S37** | `eMenos` | E sube | (espera) |
| ══ **convergencia Y** ══ | | | `a0 AND b0 AND c0 AND e0 AND g0` → vuelve a **S11** |

**Detalles:**
- La convergencia Y solo se franquea cuando **S13, S23 y S37 están los tres activos** y la condición es verdadera (sincronización).
- D y F no tienen sensor, así que ninguna transición depende de ellos (p. 7).
- En el paper no hay arranque ni parada dentro de la Fig. 7: los maneja el GEMMA (A1 → F1 con `Auto·start`). S10 es un agregado nuestro para simular F1 solo.

## 5. Cómo cargarlo en CODESYS (SFC)
Comandos según la [ayuda de CODESYS](https://content.helpme-codesys.com/en/CODESYS%20SFC/_cds_programming_in_sfc.html):
1. POU nueva → **PROGRAM**, lenguaje **SFC**, nombre `F1_Produccion`. Llamala desde `PLC_PRG` o asignala a la tarea.
2. E/S en una **GVL**, para que después las compartan todos los SFC:
```
VAR_GLOBAL
    // Fines de carrera: x0 = retraído, x1 = extendido
    a0, a1, b0, b1, c0, c1, e0, e1, g0, g1 : BOOL;
    CP1, CP2, CP3 : BOOL;                     // presencia de botella
    // Panel
    Auto, SemiAuto, Manual : BOOL;
    Start, Stop, HS3, AA, AU, m : BOOL;
    // Salidas a electroválvulas
    aMas, aMenos, bMas, bMenos, cMas, cMenos, dMas : BOOL;
    eMas, eMenos, fMas, gMas, gMenos, hMas : BOOL;
END_VAR
```
3. **SFC → Insert Step-Transition After** para cada paso. Los nombres de paso tienen que ser identificadores (por eso `S11` y no `11`).
4. Paralelo: **SFC → Insert Branch Right** y después **SFC → Parallel** para que la rama sea Y en vez de O.
5. Acciones: seleccioná el paso → **SFC → Insert Action Association** → calificador **N** y, como nombre, la variable BOOL (`aMas`). CODESYS acepta una variable booleana en lugar de un objeto acción ([ayuda](https://content.helpme-codesys.com/en/CODESYS%20SFC/_cds_sfc_element_action.html)).
6. Transiciones: escribí la expresión directo en la transición (`a1 AND b0`).
7. Vuelta a S11: **SFC → Insert Jump After**, destino `S11`.
8. Probar: Online → Simulation → Login → Start. Como no hay planta, los sensores los "movés" vos escribiendo valores en las variables.

## 6. Nivel 2 — GEMMA del caso (Fig. 8) y SFC de alto nivel (Fig. 14)
| Tarea | Nombre | Qué hace |
|---|---|---|
| **A1** | Parada en estado inicial | Máquina quieta, esperando |
| **F1** | Producción normal | Ciclo de la Fig. 7 |
| **F2** | Preparación | Carga botellas de a poco hasta que haya en los módulos 2 y 3 |
| **F3** | Cierre | Vacía la máquina de a poco |
| **A2** | Parada a fin de ciclo | Stop: termina el ciclo y para |
| **D3** | Producir de otra forma | Módulo 3 fuera de servicio (HS3): llena en automático y se tapa a mano |
| **D1** | Parada de emergencia | Corta todos los movimientos y cierra el llenado |
| **A5** | Preparar para rearrancar tras falla | Limpieza y verificación |
| **A6** | Parte operativa a estado inicial | Lleva la máquina al estado inicial |
| **F4** | Verificación desordenada | Manual, un comando por movimiento |
| **F5** | Verificación ordenada | ½auto: un ciclo de un módulo |

**Transiciones del SFC de alto nivel.** Condición del GEMMA (Fig. 11) + fin de la tarea de bajo nivel (en rojo en la Fig. 14):
| Desde | Condición | Hacia |
|---|---|---|
| A1 | `½auto` | F5 |
| A1 | `manual` | F4 |
| A1 | `Auto·start` | F2 |
| A1 | `Auto·start·CP2·CP3` (ya hay botellas) | F1 |
| F2 | `CP3·X115` | F1 |
| F1 | `½auto·X213` | F5 |
| F1 | `AU·X213` | D1 |
| F1 | `Stop·X213` | A2 |
| F1 | `HS3·X213` | D3 |
| F1 | `/AA·X213` | F3 |
| F5 | `auto·X313` | F1 |
| F5 | `manual·X313` | F4 |
| F4 | `X401` | A6 |
| D1 | `/AU·X501` | A5 |
| A5 | `X551` | A6 |
| A6 | `X602` | A1 |
| D3 | `Stop·X807` | A2 |
| A2 | `X901` | A1 |
| F3 | `Stop·X715` | A1 |

![[GEMMA_p14.png]]

**Cómo se sincroniza (vertical), con la Fig. 12a:**
- La tarea F1 de bajo nivel arranca en su paso inicial **200**, esperando `XF1`, o sea que el paso F1 del alto nivel esté activo.
- Al final de cada ciclo pregunta si hay que salir: `a0·b0·c0·e0·g0·(½auto + AU + /AA + Stop + HS3)`. Si sí, va al paso **213** (fin de tarea); si no, repite el ciclo.
- El alto nivel ve `X213` y evoluciona.
- El paso 213 vuelve a 200 cuando se activa otra tarea (`XF5 + XD1 + XF3 + XD3 + XA2`).

**En CODESYS**, el `Xi` de otro SFC se lee como `<POU>.<paso>.x`, por ejemplo `F1_Produccion.S213.x` o `GEMMA.F1.x` ([implicit variables](https://content.helpme-codesys.com/en/CODESYS%20SFC/_cds_sfc_implicit_variables.html)).

> [!warning] Observación para discutir en clase
> En la coordinación vertical, D1 se alcanza con `AU·X213`, **recién al terminar el ciclo**. Para una emergencia real eso no alcanza. Por eso el paper trata la emergencia aparte (secciones 6–7) y la pone en **todas** las transiciones de un SFC único (Fig. 18).

## 7. Para el parcial (U3)
- GEMMA = guía de **modos de marcha y parada**. Grupos **A / D / F**; sirve para la **estructura**, mientras el SFC es la **especificación**.
- Coordinación **horizontal** (una tarea lanza a otra) vs **vertical** (jerárquica, más sistemática).
- Emergencia **sin secuencia** (inhibir salidas / congelar evolución / ambas) vs **con secuencia**.
