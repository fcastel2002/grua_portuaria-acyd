# P2 AyCD 2025: chat del curso después de rendir (martes 04/11/2025)

**Fuente:** chat de WhatsApp del curso 2025, pegado por Joaco el 02/11/2026, más las 5 notas de voz de `Despues_de_rendir/`.
**Audios:** transcripción automática con Whisper *turbo*, cotejada con Whisper *medium* (las dos coinciden). Lo dudoso va entre [¿…?].
**Remitentes:** los números de teléfono van abreviados a sus 4 últimas cifras. Los archivos de audio no dicen quién los mandó.

---

## 1. Qué se tomó (lo que se puede saber del chat)

El chat habla **solo del Ejercicio 5**. De los ejercicios 1 a 4 no dice nada.

**Ejercicio 5 = PID digital en PLC** (pseudocódigo + diagrama de bloques). Es el ejercicio de siempre, pero con cambios:

| # | Qué pidieron / qué hicieron | Quién lo dice |
|---|---|---|
| 1 | Era **distinto al del resumen**: había que **organizar el código en más de un programa**, "como él quería" | …6478 y Juancho (19:23) |
| 2 | La consigna mencionaba **FB, FC o POU** (qué tipo de unidad de programa usar). Varios no lo entendieron y lo omitieron | …5195 (19:30), …6478 y …7361 (19:31) |
| 3 | Interpretación de Tomás: **todo dentro de un Function Block** porque tiene que conservar memoria entre llamados; **una tarea de arranque y otra periódica** | Tomás (19:27) |
| 4 | **Planta distinta** a la del año anterior: "cambiar la planta, cambiar las ecuaciones" | audio 19:31:40 |
| 5 | Control de **posición**; la salida del PID es la **consigna de fuerza motriz** (en el código de Tomás la salida se llama `F`) | audio 19:34:59, Tomás (19:56) |
| 6 | En el diagrama de bloques **había que agregar la dinámica del actuador** (no el actuador ideal de otros años) | …8925 pregunta, …4360 confirma (19:34), …5195 (19:29), audio 19:35:59 |
| 7 | Duda sin resolver: **el error inicial**, ¿es X₀ o X*? | …8925 y …4360 (19:34) |
| 8 | Discretización: **I por trapecios (Tustin)** y **D por diferencia hacia atrás**, con `Ki·Ts/2` y `Kd/Ts` **precalculados** una sola vez | …5195 (19:29–19:30), Tomás (19:56) |

Dificultad: "re áspero", "nos vamos a encontrar todos en el recuperatorio parece". Varios hicieron el 5 "en automático" porque era el último ejercicio.

---

## 2. Conversación ordenada (texto y audios intercalados)

> Los audios van ubicados por su hora exacta (sale del nombre del archivo). El de 19:38:48 cae en el mismo minuto que los mensajes de las 19:38; el orden dentro de ese minuto no se puede saber. Los mensajes están tal cual se escribieron.

- **19:15 · Juancho Quiroga:** Espero que justo este no lo vaya a corregir con detalle
- **19:16 · Juancho Quiroga:** Jajaja
- **19:16 · Juancho Quiroga:** Ya en el 5 no me daba el cerebro
- **19:23 · …6478** *(responde a Juancho: "Ya en el 5 no me daba el cerebro")*: amigo estaba re aspero o no?
- **19:23 · …6478:** era distinto al del resumen we
- **19:23 · Juancho Quiroga:** Es que había que organizarlo en más de un programa como el quería y eso ya me dió una re paja de lo largo que era nomasn
- **19:27 · Tomás Fiorentini:** Yo tenía entendido que era todos parte de un function block, porque tenía que conservar la memoria entre llamados, y que una tarea tenía que ser de arranque y la otra periodica, pero de ahí en adelante ni idea.
- **19:28 · Tomás Fiorentini:** Confiaré en que todo lo demás junto me alcance para aprobar.
- **19:29 · …5195:** Yo lo hice como en el del otro año
- **19:29 · …5195:** Con la diferencia que agregué lo del actuador en el diagrama
- **19:29 · …5195:** Y también calculé una vez los factores Kd/Ts del derivativo
- **19:30 · …5195:** Y Ki*Ts/2 en el integrativo
- **19:30 · …5195:** Para no calcularlo en cada iteración
- **19:30 · …5195:** Y lo del FB o FC o POU no me pudo chupar más un huevo. Lo omití por completo eso
- **19:31:28 · AUDIO (5 s):** "Bueno muchachos, nos vamos a encontrar todos en el recuperatorio parece."
- **19:31:40 · AUDIO (10 s):** "Nada, sí, lo único que hice distinto fue cambiar la planta, cambiar las ecuaciones para que queden con las nuevas y [¿chau?], pero lo hice igual al del año pasado."
- **19:31 · …6478** *(responde a …5195: "lo del FB o FC o POU…")*: yo lo lei y dije ?????
- **19:31 · …7361** *(responde a lo mismo)*: Rt
- **19:33 · …8925:** Che y en el diagrama habia que agregar la dinamica del actuador no
- **19:33 · …8925:** ?
- **19:34 · …8925:** Y despues el error inicial en el codigo es Xo?
- **19:34 · …4360** *(responde a "¿había que agregar la dinámica del actuador?")*: Si
- **19:34 · …4360** *(responde a "¿el error inicial en el código es Xo?")*: Yo le puse X*
- **19:34:59 · AUDIO (16 s):** "Yo supuse que lo que le estabas dando es la consigna de posición, y que después lo que calcula es el error, y con eso calcula la fuerza motriz, la consigna de fuerza motriz."
- **19:35:59 · AUDIO (22 s):** "Ahí va el actuador; en el actuador calculabas la FM que en realidad tenías que darle, que eso lo hace con la integración y todo eso, y ahí va la planta, y después vuelve la consigna de posición media [¿la posición medida?] que después la discretizabas, y ahí calculabas el error y se repetía."
- **19:38 · Juancho Quiroga:** La verdad que a mí me ganó la flojera en el último ej de pensar que ni los mira
- **19:38 · Juancho Quiroga:** Hice todo como se me cantaron las pelotas así nomás
- **19:38 · nico sorrentino:** jajajajjajaj
- **19:38 · nico sorrentino:** a mi tambien
- **19:38 · nico sorrentino:** hice el código y el diagrama en automatico
- **19:38 · nico sorrentino:** no se ni lo que ponia
- **19:38:48 · AUDIO (18 s):** "…porque me podría haber quedado una hora más y hacerlo bien, porque al final entendía todo lo que pedía, y me di una paja, culiado. Eso que dijo el Rodri también, lo de precalcular los términos que usaban [¿Ts?], tampoco, ni lo hice [¿ahí cuenta?]; al final dije: ya fue." *(Por el contexto, "el Rodri" sería …5195, el que precalculó Kd/Ts y Ki·Ts/2. Es una deducción.)*
- **19:49 · Martina Roby:** Es que te re queman estos exámenes
- **19:49 · Martina Roby:** Por suerte fue el último ¿
- **19:56 · Tomás Fiorentini** *(responde a …5195: "Para no calcularlo en cada iteración")*: Yo le puse en la función inicial

```
// función inicial
Ci = Ki*Ts/2
Cd = Kd/Ts
prepd = 0; prepi = 0;

// periódica
Ui = Ci*e + prepi
Ud = Cd*e - prepd
Up = Kp*e
F  = Ui + Ud + Up
prepi = Ui + Ci*e
prepd = Cd*e
```

---

## 3. Cruce con el material que tenemos

### Qué parciales de P2 hay en la carpeta

| Archivo | Qué es | Año |
|---|---|---|
| `Parcial 2/2do parcial.pdf` | Resolución de un alumno (Sesto Federico) de un 2º parcial, **sin las consignas**. 5 ejercicios | 2016 (archivo del 15/11/2016) |
| `Parcial 2/Resumen 2 Autómatas.pdf` | Resumen de un alumno con las **consignas** de un 2º parcial y sus respuestas. En la pág. 14 tiene una diapositiva de cátedra con el algoritmo PID | no lo indica |
| `Global/Global_Virtual_2020.pdf` | Consignas oficiales del global del 10/12/2020. Los ejercicios 7 a 11 son de U4 y U5 | 2020 |
| `Parcial 2/PARCIAL_CONSIGNAS.pdf` | **No es de AyCD.** El encabezado dice *311 – Automática y Máquinas Eléctricas, Evaluación Parcial 2 B (Unidades 4-5), 14/11/2024*. Es control de un motor de CC: espacio de estado, asignación de polos, cascada y observador | 2024 |

**No tenemos el P2 de AyCD 2025.** De 2025 solo existe este chat.

### El ejercicio del PID en cada versión

| Aspecto | P2 2016 (Ej. 5) | Global 2020 (Ej. 11) | Resumen 2 | **P2 2025 (chat)** |
|---|---|---|---|---|
| Pseudocódigo PID en ST | Sí | Sí | Sí | Sí |
| Tarea de arranque START + tarea periódica | Sí (Ts = 20 ms) | Sí (Ts = 20 ms) | Sí (Ts = 20 ms) | Sí (el chat no dice Ts) |
| Planta | No figura (es solo la resolución) | LTI SISO genérica, x(0) = x₀ | LTI SISO genérica | **Planta concreta nueva**: posición, fuerza motriz |
| Actuador en el diagrama | — | Ideal | Ideal | **Con dinámica** |
| Organizar en POUs (Programa / FB / FC) | No | No | No en la consigna; la diapositiva de cátedra dice "ej. Bloque de Función FB: requiere memoria interna!" | **Sí: es lo nuevo** |
| Hardware del PLC (ítem c) | Sí | Sí | Sí | El chat no lo menciona |

**Conclusión para el estudio**
- **U5:** el PID en PLC aparece en todas las versiones (2016, 2020, Resumen 2 y 2025). En 2025 cambió tres cosas: planta concreta, actuador con dinámica y organización en POUs/tareas.
- **U4:** 2016, 2020 y el Resumen 2 repiten los mismos temas con pocas variantes: arquitectura distribuida con estación principal + 2 drives + 2 remotas; distribuida vs centralizada; OSI simplificado; redes industriales vs de oficina; requisitos, tipos de información y protocolos. El Resumen 2 suma PROFIBUS DP con conectores DB-9 y resistencias de fin de línea, y Profinet vs Profibus DP. De 2025 no hay datos.
- En 2016 y en 2025 el PID fue el Ej. 5, así que es probable que 2025 haya mantenido la estructura de 5 ejercicios (U4 en 1–3, U5 en 4–5). Es una deducción, no está confirmado.

---

## 4. Teoría de cátedra que respalda lo del chat

**POUs y tareas (deck U2 2026, `AyCD_02_2026_Controladores Programables_IEC 61131…`):**
- Pág. 16 y 40: **Tareas**: asincrónica (Main Task); periódicas (Ts1, Ts2… ≥ 1 ms); por eventos (**Start**, Stop, Events). **POUs**: Programas, FCs (Funciones), FBs (Bloques de Función, *instanciación con memoria*).
- Pág. 44: Funciones (FCs) **sin memoria**; Bloques de Función (FBs) = procedimientos **con memoria**; Programas: llaman a FCs y FBs, mayor jerarquía.

Por eso Tomás tenía razón: el PID necesita recordar `Ui(k-1)` y `e(k-1)` de un ciclo al otro, así que va en un **FB**; una FC no sirve.

**Una forma de organizarlo** (propuesta armada con el deck; no es lo que dijo el profe):
1. **FB_PID**: variables internas que persisten (`Ci`, `Cd`, `prepi`, `prepd` o `Ui_prev`, `e_prev`). Entrada: error o consigna y medición. Salida: `F*`.
2. **Programa de arranque**, asignado a la tarea por evento **START**: carga `Kp`, `Ki`, `Kd`, `Ts`, precalcula `Ci = Ki·Ts/2` y `Cd = Kd/Ts`, inicializa las memorias.
3. **Programa periódico**, asignado a la tarea cíclica de período **Ts**: lee x̂ y x*, llama a la instancia del FB y escribe `F*` en la salida analógica.

**Diapositiva de cátedra del algoritmo (Resumen 2, pág. 14):** "Procedimiento Computacional (ALGORITMO) implementable en PLC/PAC… (ej. Bloque de Función FB: requiere memoria interna!)". Inicialización `Ui(0):=0; E(0):=0`; ciclo con `Ui(k) = Ui(k-1) + Ki·Ts·(E(k)+E(k-1))/2` (trapecios) y `Ud(k) = Kd/Ts·(E(k) − E(k-1))`.

**Código de Tomás, verificado:** da exactamente lo mismo que trapecios para la I y diferencia hacia atrás para la D, tomando e(−1) = 0 (lo comprobé numéricamente con 50 pasos de error al azar; la diferencia máxima fue 7·10⁻¹⁵).

**Sobre el "error inicial" (observación mía, no del chat):** el error es e = x* − x̂, así que no es ni X₀ ni X* por separado. La diapositiva inicializa `E(0) := 0`. Si la planta arranca en x₀ ≠ x*, con `e_prev = 0` el primer ciclo da un salto en la derivativa de Kd/Ts·e. Para evitarlo se puede leer x̂ en la tarea START e inicializar `e_prev = x* − x̂(0)` (= x* − x₀ con sensor ideal). Conviene justificar en el examen la opción que se elija.

---

## 5. Pendiente

- `Antes_de_rendir/` está vacía.
- No se sabe quién mandó cada audio.
- `PARCIAL_CONSIGNAS.pdf` es de Automática y Máquinas Eléctricas 2024, no de AyCD (ver §3).
