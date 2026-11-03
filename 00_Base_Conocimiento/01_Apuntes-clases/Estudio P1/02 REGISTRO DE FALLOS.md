# Registro de fallos

> Cada error de un test, una explicación o un problema entra acá. Las flashcards salen de esta lista.
> Formato: fecha · pregunta del parcial · qué pasó · lo correcto (fuente).
> **Para repasar:** `Fichas HTML/Mis fallos.html` (lo que escribiste al lado de lo que va, con modo repaso) y el tema **Fallos** de las flashcards.

## 22/09 — Diagnóstico
- **P2 · Moore/Mealy invertidos (seguro al 80 %).** En Moore la salida depende **solo del estado**; en Mealy, del estado **y** las entradas. Truco: MOORE = de**MORA** (la salida cambia recién cuando cambia el estado) · MEALY = **ME**zcla. (Deck U1, "MOORE FSA" / "MEALY FSA", 6-tupla.)
- **P3 · Regla 5.** Etapa activada y desactivada a la vez → **permanece activa** (la activación tiene prioridad).
- **P3 · Tipos de acción.** Continua = vale 1 mientras la etapa está activa. Memorizada = asignación por evento que se mantiene hasta otra asignación.
- **P3 · Reglas de evolución:** no recordadas (0/5).
- **P3/P6 · GRAFCET vs SFC.** GRAFCET (IEC 60848) = lenguaje de **especificación**; SFC (IEC 61131-3) = lenguaje de **programación** del PLC.
- **P1 · Watchdog (seguro al 95 %, mal).** Es un temporizador interno de la CPU ("pulso de vida"); si el programa se cuelga → reset / estado seguro. No es vigilancia de entradas analógicas. (Deck U2, "Funciones de SEGURIDAD en Automatismos".)
- **P1 · Componentes del sistema:** no recordados. Se mezcló con la anatomía de un estado (entry/during/exit). Correcto: HMI/SCADA, controlador (supervisor nivel 1 + regulatorio nivel 2), funciones de seguridad (nivel 0), actuadores, planta, sensores.
- **P4 · Componentes funcionales del PLC:** solo E/S. Faltan CPU, comunicación, HMI, programación y depuración, fuente de alimentación. (El retenedor de orden cero es de sistemas muestreados.)
- **P5 · Modelo de software:** no recordado. La **tarea** define cuándo y con qué prioridad se ejecuta un programa. Jerarquía: Configuración → Recurso → Tarea → Programa/POU.
- **R1 · Statecharts:** superestado = estado con subestados; OR = uno activo a la vez; AND = regiones en paralelo. Etiqueta Stateflow `evento[condición]{acción de condición}/acción de transición`. (Deck U1, págs. de Statecharts.)
- **P6 · ST:** desde cero. Notación GRAFCET a repasar. Lógica en Ladder: bien.

## 27/09 — Hoja en blanco P3 a) (bien en general: dibujo, estructura/interpretación, etapas, validación, enlaces, continua vs memorizada)
- **P3 · Definición.** Escribió "etapa secuencial". Va: "descripción funcional del comportamiento lógico **determinista** de la **parte** secuencial de sistemas de automatización y control". (U1 p. 77)
- **P3 · Transición.** Escribió "posibilidad de unión entre estados". Va: "posibilidad de **evolución** entre dos o más **etapas**". Falta nombrar el tercer estado: **franqueable** (= ejecutable = despejable). (U1 p. 79)
- **P3 · Estados no explícitos.** Enlace: **sin estado** (regla de sintaxis). Receptividad: **falsa / verdadera**; puede ser evento (flanco) o expresión booleana de entradas o internas. (U1 p. 79)
- **P3 · Acciones.** Concepto bien. Falta la frase del profe: continua = asignación **según estado**; memorizada = asignación **según evento**. Faltan las variantes: condicional, retardada, limitada; ↑, ↓, ante evento. (U1 p. 79 y 82)
- **P3 · Etapa inicial.** Dibujada, no explicada: doble recuadro, Regla 1, situación inicial **segura**. (U1 p. 80)
- **P3 b) · Las 5 reglas (hecha a teclado, 27/09):** las 5 bien identificadas y en orden. Errores:
  - Regla 2: escribió "tiempo **no** nulo". Va **tiempo nulo** (se despeja inmediatamente). Y "etapas **inmediatamente** precedentes". (U1 p. 80)
  - Regla 1: el profe no lo "recomienda", lo pide: **elegir situación inicial SEGURA**. La situación inicial es un conjunto: puede haber más de una etapa inicial. (U1 p. 80)
  - Regla 4: falta "consistencia en t: cambio instantáneo completo, **sin situaciones intermedias**". (U1 p. 80)
- **Flashcards 27/09 (claude.ai):** falló `fx-p3-accfrase` (asignación según estado / según evento) y `p6-rt` (R_TRIG, todavía no vio ST). Dudó: definición de GRAFCET, Regla 3, GRAFCET vs SFC, GRAFCET vs Stateflow.
→ 11 tarjetas en el tema **Fallos** de las flashcards (8 de la parte a, 3 de las reglas).

## 27/09 — Hoja en blanco P1 (esquema bien a la segunda; texto a teclado)
- **P1 · Watchdog (otra vez, ahora con la dirección invertida).** Escribió "pulso que alimenta la CPU". Va: circuito interno de vigilancia de la CPU que manda un **pulso de vida al sistema de protección o de emergencia**; si se corta, estado seguro / reset. (U2 p. 22)
- **P1 · Redundancia de CPU mezclada con el sistema de seguridad.** Redundancia de CPU = CPU de **respaldo** (misión crítica). Redundancia de E/S = duplicar E/S críticas. El PLC de seguridad es otra medida. Security (sabotaje) no se resuelve con redundancia. (U2 p. 22–24)
- **P1 · Solo 2 medidas.** Son 6: watchdog, redundancia de CPU, redundancia/protección de E/S, diagnóstico y detección de fallos, dispositivos externos (cadena cableada, relé de seguridad), seguridad funcional integrada. (U2 p. 22)
- **P1 · "La seguridad es independiente del controlador".** No siempre: separada o integrada (Safety PLC). (U2 p. 26–27)
- **P1 · Consigna vs señal de control.** Consigna: HMI → controlador. Señal de control: controlador → actuadores. (U1 p. 9–10)
- **P1 · Controlador sin niveles.** Faltó nivel 1 supervisor (FSM) + nivel 2 regulatorio (lazo) y el objetivo (desempeño en condiciones normales). (U1 p. 10)
→ 7 tarjetas más en **Fallos** (total 18).

## 27/09 — Hoja P1 b), segunda versión (mejoró)
- **Watchdog: corregido** (la CPU refresca el temporizador; si no, estado seguro). Falta el nombre del profe ("circuito interno de vigilancia", "pulso de vida") y decir que el pulso va **al sistema de protección o de emergencia**. (U2 p. 22)
- **Redundancia de CPU: corregido.** Sumar "mismo programa, sincronizadas, hot standby". (U2 p. 22)
- **P1 · Diagnóstico y detección de fallos:** no aparece como medida; quedó mezclado dentro de redundancia de E/S. Va aparte: realimentación del estado + validación de señales. (U2 p. 22)
- **P1 · SIS corto:** faltan fail-safe, redundante, en espera activa, parada de emergencia. (U2 p. 23)
- **P1 · PLC de seguridad:** escribió "certificado para detectar fallos". Va: certificado para requisitos de seguridad (IEC 61508, IEC 61131-6); funciones de control + seguridad ante averías (redundancia y diagnóstico). (U2 p. 24–27)
→ 3 tarjetas más en **Fallos** (total 21).

## 28/09 — Hoja P2 (a teclado)
- **P2 · Moore/Mealy: corregido.** Ya no los invierte. Faltan las palabras del profe: sincrónica / asincrónica con el cambio de estado, influencia indirecta vs transferencia directa, y = g(X) vs y = g(X, u), diagrama de bloques con la flecha. (U1 p. 52–54)
- **P2 · Afirmación sin fuente:** "siempre se recomienda comenzar por Moore". No está en el deck ni en sus resúmenes: sacarla.
- **P2 · Definición de FSM corta.** Tupla bien. Faltan: activada por eventos (reactivo), memoria (salida depende de la secuencia de entradas), f parcial. (U1 p. 50–51)
- **P2 · Acciones:** escribió "secuencias". Van: operaciones (salidas) en un estado o al producirse una transición. (Resumen Parcial 1, p. 2)
- **P2 · Eventos/condiciones:** en blanco. Van: sucesos, entradas o valores de variables que disparan las transiciones; conjunto finito de eventos asincrónicos. (U1 p. 51)
- **Dificultad declarada:** le sale definir con un sinónimo ("es X"). Técnica acordada: plantilla qué es + qué hace + cómo/cuándo + palabras clave del profe, apoyada en el dibujo.
→ 4 tarjetas más en **Fallos** (total 25). Mis fallos: 30 ítems.

## 28/09 — Hoja P2, segunda versión (a mano, con Small Machine)
- **Corregidos:** Moore/Mealy con sincrónica/asincrónica y g(Q) / g(Q, E); eventos bien definidos; sacó la afirmación sin fuente; componentes definidos señalando el dibujo (círculos, flechas).
- **P2 · "Modela sistemas físicos":** error. Modela DEDS (estados discretos activados por eventos, reactivos); los físicos son de estados continuos. Además se perdió "secuencial". (U1 p. 41–43, 51)
- **P2 · Acciones = "sucesos":** los sucesos son los eventos; las acciones son las salidas (efectos o acciones de control). (U1 p. 51)
- **P2 · Grafo sin estado inicial:** falta la flecha entrante a Idle y q0 = I. (U1 p. 53)
- **P2 · "O vector de salidas":** O es el alfabeto (conjunto finito) de acciones de salida; f: Q × E → Q. (U1 p. 52–53)
- **P2 · Pendiente:** diagrama de bloques Moore/Mealy (preguntó qué es "reg": registro de estado con reloj). (U1 p. 54)
→ 3 tarjetas más en **Fallos** (total 28). Mis fallos: 32 ítems.

## 28/09 noche — Hoja P4 a) y dibujos de P4 b) y P5 a)
- **P4 a) bien** (definición casi textual, mnemotecnia del soldado, ámbito). Faltan: EMI/EMC; E/S locales o distribuidas; "obedece" = lógica, temporización, conteo y cálculo; tareas periódicas (no "continua"). (U2 p. 9, 13)
- **P4 b) dibujo funcional:** 6 funciones presentes, pero comunicación + HMI + programación en una sola caja; faltan etiquetas "otros sistemas" y "máquina/proceso"; CPU con dos memorias (programa y datos); falta texto por función. (IEC 61131-1)
- **P4 b) falta el modelo de hardware** entero. (IEC 61131-1)
- **P5 a) dibujo:** configuración, recursos, tareas, programas y FB bien. Faltan variables globales y directamente representadas, rutas de acceso y comunicación (IEC 61131-5); línea tarea→programa punteada. (IEC 61131-3, U2 p. 16)
- **Pendiente para el martes:** P5 b) (Figura 3, página lista), P6, repaso general.
→ 4 tarjetas más en **Fallos** (total 32). Mis fallos: 34 ítems.

## 29/09 — Hoja P5 (mañana del parcial)
- **5 a) texto: muy bien** hasta las variables globales (configuración, recursos = CPU, tareas por evento o tiempo con prioridad, programas en LD/ST, FB con memoria).
- **P5 · "Bloques funcionales derivados":** van "instancias de bloques de función (FB)", estándar (TON) o propios.
- **P5 · Faltan otra vez las directamente representadas** (%I, %Q, %M) y las **rutas de acceso**.
- **P5 · Mezcla con la Figura 1:** "funciones de red… acondicionamiento de señales, sensores y actuadores" es la interfaz de E/S de la Figura 1. En la Figura 2 va la función de comunicación (IEC 61131-5) con otros sistemas.
- **5 b) dibujo:** columnas y flechas bien. INT/TIME puestos en la columna de declaraciones (son tipos estándar de librería); "variables derivadas" → tipos de datos derivados; columna del medio vacía (van los lenguajes IL, ST, LD, FBD + SFC; y para la configuración: variables globales, rutas de acceso, tareas).
→ 2 tarjetas más en **Fallos** (total 34). Mis fallos: 35 ítems.
