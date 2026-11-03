---
tags: [AyCD, parcial1, simulacro, solucion]
---
# Simulacro P1 · Problema 6 · Solución (para corregir, NO abrir antes de hacerlo)

> La uso yo (Claude) para corregir tu simulacro del lunes 28. Verificada con emulación ciclo a ciclo (Ts = 10 ms).

## Variables
| Tipo | Variable | Qué es |
|---|---|---|
| Entradas | `Marcha, Paro : BOOL` | Pulsadores NA |
| | `B : BOOL` | Botella en el puesto |
| | `N : BOOL` | Botella llena |
| | `t0, t1 : BOOL` | Tapador arriba / abajo |
| Salidas | `Cinta, V, Tbaja, Tsube, E : BOOL` | Motor, válvula, bobinas del tapador, empaquetadora |
| Internas | `Etapa, C : INT` | Etapa activa y botellas del paquete |
| | `PP : BOOL` | Paro pedido (memoria) |
| | `T1, T5 : TON` | 1 s abajo, 5 s de empaquetado |
| | `rtMarcha, rtParo, rtB : R_TRIG` | Flancos |

## GRAFCET principal (G1)
| Etapa | Acciones | Sale con | Va a |
|---|---|---|---|
| **0** (inicial, reposo) | — | `↑Marcha · t0` | 1 |
| **1** | `Cinta` | `PP` | 0 |
| | | `↑B · /PP` | 2 |
| **2** | `V` | `N` | 3 |
| **3** | `Tbaja` | `t1` | 4 |
| **4** | `Tbaja` (aprieta) | `1s/X4` | 5 (con `↑ C := C + 1` al activar 5) |
| **5** | `Tsube` | `t0 · C=6` | 6 |
| | | `t0 · C<6 · PP` | 0 |
| | | `t0 · C<6 · /PP` | 1 |
| **6** | `E`, `↑ C := 0` | `5s/X6 · PP` | 0 |
| | | `5s/X6 · /PP` | 1 |

Divergencias O en 1, 5 y 6, todas con receptividades **excluyentes**.

## El paro a fin de ciclo (dos formas válidas)
- **GRAFCET de vigilancia G2** (la más prolija): etapa 10 (inicial, sin pedido) → `↑Paro · /X0` → etapa 11 (paro pedido) → `X0` → 10. En G1 se usa `X11` en lugar de `PP`. Son dos GRAFCET que evolucionan a la vez y se coordinan por las variables de etapa, como en GEMMA.
- **Memoria en ST**: `IF rtParo.Q AND (Etapa <> 0) THEN PP := TRUE; END_IF` fuera del CASE, y `PP := FALSE` al arrancar con Marcha.
- Es lo que GEMMA llama **parada pedida a fin de ciclo (A2)**.

## ST
```
PROGRAM Llenadora
VAR
    Marcha, Paro, B, N, t0, t1 : BOOL;       // entradas
    Cinta, V, Tbaja, Tsube, E  : BOOL;       // salidas
    Etapa : INT := 0;
    C     : INT := 0;                        // botellas del paquete
    PP    : BOOL;                            // paro pedido
    T1, T5 : TON;
    rtMarcha, rtParo, rtB : R_TRIG;
END_VAR

rtMarcha(CLK := Marcha);
rtParo(CLK := Paro);
rtB(CLK := B);
T1(IN := (Etapa = 4), PT := T#1S);
T5(IN := (Etapa = 6), PT := T#5S);

IF rtParo.Q AND (Etapa <> 0) THEN PP := TRUE; END_IF

CASE Etapa OF
  0: IF rtMarcha.Q AND t0 THEN PP := FALSE; Etapa := 1; END_IF
  1: IF PP THEN Etapa := 0;
     ELSIF rtB.Q THEN Etapa := 2; END_IF
  2: IF N THEN Etapa := 3; END_IF
  3: IF t1 THEN Etapa := 4; END_IF
  4: IF T1.Q THEN C := C + 1; Etapa := 5; END_IF
  5: IF t0 AND (C >= 6) THEN C := 0; Etapa := 6;
     ELSIF t0 AND PP THEN Etapa := 0;
     ELSIF t0 THEN Etapa := 1; END_IF
  6: IF T5.Q AND PP THEN Etapa := 0;
     ELSIF T5.Q THEN Etapa := 1; END_IF
END_CASE

Cinta := (Etapa = 1);
V     := (Etapa = 2);
Tbaja := (Etapa = 3) OR (Etapa = 4);
Tsube := (Etapa = 5);
E     := (Etapa = 6);
```

## Verificación (emulación)
- 13 botellas llenas y tapadas; dos paquetes de 6 con E activa 5,0 s cada uno y C vuelve a 0.
- Paro en medio de una botella (llenando): termina de tapar, sube y queda en 0. La cuenta se conserva (C = 3) y con Marcha sigue el paquete.
- Paro con la cinta buscando botella: para enseguida.
- Paro durante el empaquetado: termina los 5 s y queda en 0.
- Nunca anda la cinta con la válvula abierta o el tapador moviéndose; nunca Tbaja y Tsube juntas.

## Qué miro al corregir
1. Tabla de variables con tipos (BOOL, INT, TON, R_TRIG).
2. Etapa inicial segura (todo apagado) y `t0` en el arranque.
3. `↑B` o esperar `/B`: si usa `B` por nivel, la botella recién tapada se detecta otra vez → **error típico**.
4. El 1 s abajo como `1s/X4` con una etapa propia (no un retardo dentro de la etapa 3).
5. Contador como acción memorizada (↑) y selección `C<6` / `C=6` excluyente.
6. El paro: memoria (PP o G2) evaluada **al final** del ciclo, no un salto directo desde cualquier etapa (eso sería parada de emergencia, otro caso).
7. ST sin WHILE; TON y flancos fuera del CASE; salidas al final.
