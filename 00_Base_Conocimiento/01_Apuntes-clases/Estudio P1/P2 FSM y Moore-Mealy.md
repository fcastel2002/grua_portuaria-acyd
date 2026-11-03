---
tags: [AyCD, parcial1, P2]
peso_estimado: "~10 %"
---
# P2 — Sistemas dinámicos, FSM y Moore vs Mealy
← [[00 PLAN P1]] · [[01 PROGRESO]] · [[02 REGISTRO DE FALLOS]]

## 1. Enunciado
**Global 2020 y parcial 2016 (textual):**
> a) Definir qué es un Autómata secuencial finito o Máquina de Estados Finitos (FSM) y sus componentes básicos: Estados, Acciones; Transiciones, Eventos o Condiciones. Representar gráficamente (en forma genérica).
> b) Explicar concepto y diferencias de distintos paradigmas de autómatas: Moore vs. Mealy.

**Variante más reciente** (tu `Resumen Parcial 1 Autómatas.pdf`, pág. 2): el a) arranca con *"Definir qué es un sistema dinámico y sus clasificaciones"*. Estudiá las dos.

---

## 2. Los diagramas (lo que tenés que poder dibujar)

### 2.1 Clasificación de sistemas dinámicos
```mermaid
flowchart TD
    SD["SISTEMA DINÁMICO<br/>variables de estado que evolucionan con RETARDO<br/>(almacenan energía o memoria)"]
    SD --> FIS["FÍSICOS<br/>estados CONTINUOS · activados por TIEMPO<br/>variables FLOW · energía"]
    SD --> SIM["SIMBÓLICOS = AUTÓMATAS (DEDS)<br/>estados DISCRETOS · activados por EVENTOS<br/>variables JUMP · información"]
    SD --> HIB["HÍBRIDOS = mecatrónicos<br/>TIEMPO + EVENTOS<br/>FLOW + JUMP · energía + información"]
    FIS --> CTC["Tiempo continuo (SDCTC)<br/>LTI, LPV, LTV, NLI, NLTV"]
    FIS --> CTD["Tiempo discreto (SDCTD)<br/>muestreo con ZOH · staircase flow"]
```
> [!info]- Slides del profe (deck U1, págs. 41, 42, 43 y 48)
> ![[U1_p041.png]]
> ![[U1_p042.png]]
> ![[U1_p043.png]]
> ![[U1_p048.png]]

### 2.2 FSM genérica — el ejemplo del profe ("Small Machine")
```mermaid
stateDiagram-v2
    direction LR
    [*] --> Idle
    Idle --> Work : w (work)
    Work --> Down : b (break)
    Work --> Idle : c (cancel)
    Down --> Idle : r (reset)
    Idle : Idle / salida o_I
    Work : Work / salida o_W
    Down : Down / salida o_D
```
**Cómo se lee:** nodos = estados (con su acción adentro) · flechas = transiciones (con el evento o condición arriba) · flecha que entra sola = estado inicial q0.
El profe también usa pares entrada/salida sobre las flechas (slide 52, abajo a la derecha).

> [!info]- Slides del profe (deck U1, págs. 51, 52 y 53)
> ![[U1_p051.png]]
> ![[U1_p052.png]]
> ![[U1_p053.png]]

### 2.3 Moore vs Mealy: la diferencia es UNA flecha
```mermaid
flowchart LR
    U["Entradas u"] --> F["Lógica de próximo estado<br/>X(n+1) = f(X(n), u)"]
    F --> R["Registro<br/>estado X (memoria)"]
    R -->|"realimentación de estado"| F
    R --> G["Lógica de salida"]
    G --> Y["Salidas y"]
    U -.->|"SOLO EN MEALY"| G
```
- **Moore:** `y = g(X)` → sin la flecha punteada.
- **Mealy:** `y = g(X, u)` → con la flecha punteada (transferencia directa de entradas a salidas).

![[U1_p054.png]]
*Deck U1, pág. 54: el diagrama que hay que reproducir en el examen.*

---

## 3. Respuesta modelo (lo que escribís en la hoja)

### a0) Sistema dinámico y clasificación
**Sistema dinámico:** proceso cuyas variables de estado evolucionan en el tiempo en forma demorada (retardos), por almacenamiento de energía o de memoria, ante excitaciones o entradas dadas. *(U1 p. 41)*

- **SD físicos:** estados continuos, activados por tiempo. Almacenan e intercambian energía. Variables "flow". Se modelan en tiempo continuo (LTI, LPV, LTV, NL…) o en tiempo discreto, como representación muestreada con ZOH ("staircase flow"). *(U1 p. 42)*
- **SD simbólicos (DEDS):** estados discretos (modos de operación, etapas), activados por eventos asincrónicos (comandos, fallas, cambios de entradas discretas). Almacenan (memoria) e intercambian (comunicación) información. Variables "jump" que conmutan instantáneamente. **Son los autómatas.** *(U1 p. 43)*
- **SD híbridos:** activados por tiempo y por eventos; combinación e interacción explícita de estados continuos y discretos, con energía e información. La mayoría de los sistemas de ingeniería: **los mecatrónicos**. *(U1 p. 48)*

### a) FSM y sus componentes
**FSM (autómata de estados finitos determinístico):** máquina abstracta secuencial que modela un sistema digital secuencial de estados discretos activados por eventos (DEDS). Es un sistema **reactivo**: cambia de estado al ocurrir eventos. Sus salidas dependen de las entradas actuales **y** de la secuencia de valores anteriores, guardada como estado interno (**memoria**); por eso no es combinacional. *(U1 p. 50–51)*

**Definición formal:** 4-tupla `G = (Q, E, f, q0)` *(U1 p. 51)*
- `Q` = conjunto **finito** de estados discretos (modos)
- `E` = alfabeto de entrada: conjunto finito de eventos asincrónicos (condiciones de transición)
- `f: Q × E → Q` = función de transición al próximo estado. Es **parcial**: no todas las transiciones están permitidas.
- `q0 ∈ Q` = estado inicial o de arranque

Si se explicitan las salidas es una **6-tupla** `(Q, E, f, q0, O, g)`, con `O` = alfabeto de salida (acciones) y `g` = función de salida. *(U1 p. 52–53)*

**Componentes básicos:** *(tu Resumen P1, pág. 2; U1 p. 56)*
- **Estados:** modos de funcionamiento; cada uno está activo o inactivo.
- **Acciones:** salidas u operaciones que se realizan en un estado o al producirse una transición.
- **Transiciones:** el paso de un estado a otro.
- **Eventos o condiciones:** lo que dispara la transición. El evento la provoca si la condición (cuando existe) es verdadera.

**Gráfico genérico:** el de 2.2.

### b) Moore vs Mealy *(U1 p. 52–54 y 56)*
| | **Moore** | **Mealy** |
|---|---|---|
| Salida | `y = g(X)`: solo del **estado actual** | `y = g(X, u)`: del estado **y** de las entradas actuales |
| Efecto de las entradas | **indirecto**, solo a través del cambio de estado | **directo e inmediato** sobre la salida |
| Cuándo cambia la salida | en forma **demorada**, sincrónica con el cambio de estado | en forma **inmediata**, asincrónica con el cambio de estado |
| Dónde van las acciones | en los **estados** | en estados **y/o transiciones** |
| Función de salida | `g: Q → O` | `g: Q × E → O` |

Los dos comparten la ecuación de próximo estado `X(n+1) = f(X(n), u)`.

---

## 4. Mnemotecnias
- **MOORE = de-MORA**: la salida depende solo del estado, así que cambia con demora, cuando cambia el estado.
- **MEALY = ME-zcla**: mezcla estado y entradas, así que la salida puede cambiar de inmediato.
- **Mealy = Moore + una flecha** (entradas → lógica de salida). Si te acordás del dibujo, te acordás de todo.
- **4-tupla (Q, E, f, q0):** "**Q**uiero **E**studiar **f**ácil desde **0**". La 6-tupla suma **O, g**: "y **O**btener un **G**ran 8".
- **Componentes:** dibujá un nodo y una flecha. Adentro del nodo van *estado + acción*; sobre la flecha van *transición + evento/condición*.
- **Clasificación:** el FÍSICO **fluye**, el SIMBÓLICO **salta**, el HÍBRIDO hace las dos cosas.

## 5. Trampas
- En el diagnóstico invertiste Moore y Mealy con 80 % de seguridad. Antes de escribir, dibujá la flecha punteada.
- "Finito" es parte de la definición: sin un número finito de estados no se puede implementar.
- Combinacional ≠ secuencial. Un relé ON/OFF **sin** histéresis es lógica combinacional; **con** histéresis es un autómata de Moore, porque la salida depende solo del estado ON/OFF (tu práctica del motor híbrido).
- **Puente con Ladder:** el enclavamiento Marcha/Parada que ya sabés hacer **es** un autómata de 2 estados. El profe lo muestra en 5 representaciones equivalentes: ladder, biestable SR, diagrama temporal, tabla de verdad y diagrama de estados (U1 p. 44–46).

## 6. Hoja en blanco — checklist de autocorrección
Tapá todo, escribí la respuesta a mano y después tildá:
- [ ] Sistema dinámico: "variables de estado", "demorada / retardos", "energía o memoria"
- [ ] Las 3 clases, cada una con tipo de estado, qué la activa, flow/jump y qué almacena
- [ ] FSM: "finito", "estados discretos", "eventos", "reactivo", "memoria"
- [ ] 4-tupla con el significado de cada elemento + "la 6-tupla agrega O y g"
- [ ] Los 4 componentes, una línea cada uno
- [ ] Grafo genérico: 3 o más estados, inicial marcado, eventos sobre las flechas, acciones en los nodos
- [ ] Diagrama de bloques Moore/Mealy con la flecha que los diferencia
- [ ] Tabla Moore vs Mealy: `g(X)` vs `g(X,u)`, demorada/sincrónica vs inmediata/asincrónica

## 7. Repreguntas del profe (hacé click para ver la respuesta)
> [!question]- ¿Dónde se ve la diferencia Moore/Mealy en el diagrama de bloques?
> En Mealy hay una conexión directa de las entradas a la lógica de salida. En Moore la lógica de salida solo recibe el estado.

> [!question]- La máquina está en "Listo" y una lámpara se prende solo mientras apretás un botón. ¿Moore o Mealy?
> Mealy: la salida depende del estado ("Listo") **y** de la entrada actual (el botón).

> [!question]- ¿Por qué la función de transición es "parcial"?
> Porque no todas las combinaciones (estado, evento) tienen una transición definida. Ejemplo: `f(Idle, b)` no existe en la Small Machine.

> [!question]- ¿Qué es un sistema reactivo?
> Uno que reacciona a eventos: cambia de estado cuando ocurre un evento o se hace verdadera una condición. (U1 p. 51)

> [!question]- ¿Qué tipo de sistema dinámico es un sistema mecatrónico y por qué?
> Híbrido: combina estados continuos (físicos, energía) y discretos (simbólicos, información), con interacción explícita. (U1 p. 48)

> [!question]- ¿Qué diferencia a un sistema digital secuencial de uno combinacional?
> El secuencial tiene memoria: su salida depende también de la secuencia de entradas anteriores (el estado interno). El combinacional solo depende de las entradas actuales. (U1 p. 50)
