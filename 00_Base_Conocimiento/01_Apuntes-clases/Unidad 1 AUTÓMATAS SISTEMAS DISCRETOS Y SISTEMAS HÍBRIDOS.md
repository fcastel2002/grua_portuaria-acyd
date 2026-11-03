
# Estructura Conceptual

#### Planta o Proceso Físico a controlar

- Sistema Dinámico Multivariable (MV o MIMO)
- Híbrido: Estados Continuos + Estados Discretos
- Complejo: Descentralizado vs Distribuido y Jerárquico (niveles)

#### Funciones de CONTROL 
-> Objetivo: Desempeño, en Condiciones Normales de Operación

- Control Regulatorio a Lazo Cerrado (continuo): Retroalimentado FBK / en avance (FFW) (implementación digital en tiempo discretizado, datos muestreados)
- Control supervisor (secuencial), Autómata Discreto activado por Eventos (FSM): Modos de Operación, Diagnóstico de Estado y Monitoreo de Fallas, etc. 
  
#### Funciones de SEGURIDAD 
-> Objetivo: Protección, hacia Estado Seguro ante fallas (cadena de Emergencia cableada vs Sistema integrado de seguridad)

## Sistemas (Electrónicos) Digitales (Hw/Sw): Lógica Booleana

Sistema o Dispositivo DIGITAL: genera, procesa, transmite y/o almacena señales, datos, informacion codificada en valores o Estados Discretos (Discontinuos), representables como combinación de bits. Algebra de Boole para Análisis y Síntesis de Sistemas Digitales.

### Sistemas Digitales COMINACIONALES
Inmediatos o Estáticos, SIN memoria
Supondremos que la salida es instantanea

### Sistemas Digitales SECUENCIALES = AUTOMATAS
(demoras o Dinámicos ==CON MEMORIA== )
Salidas Digitales dependen del valor instantáneo actual de sus Entradas Digitales, Y de la Secuencia o Evolución (dinámica) de los valores anteriores o Estado Discreto interno (memoria)
Se puede simplificar y facilitar con GRAFOS, donde hay estados, variables de entradas y salidas, y uniones entre estados. 
El minimo automata es un SR,Q.


### AUTÓMATA de Control: Control Lógico Secuencial
Subsistema de Control Lógico Secuencial (ej. Nivel de Control Supervisor)
Representación Gráfica (Diagrama de Bloques)

- Lógica Secuencial (Memoria -> Estados Discretos Transiciones entre Estados: Dinámica=evolución)

Especificación de comportamiento lógico secuencial (Estados discretos activados por Eventos)
Autómata Finito (FSM) -> STATE CHART, GRAFCET.

### APLICACIONES: Automatización y Control de Movimientos

Robótica Industrial / Fabricación Flexible
Robótica Farmacéutica
Fabricas de Chips
Grúas Portuarias
Turbinas Eólicas

# B. Fundamentos: Sistemas Dinámicos

### Sistema dinamico Físicos: 

- #### Modelos de Estados Continuos en Tiempo Continuo
Estados continuos que evolucionan en el tiempo. FLOW Variables.
Entre 2 valores de estados hay infinitos valores intermedios.
Para controlar este sistema con un controlador digital debemos hacer un muestreo de esas variables y un retenedor de orden cero, obtenemos la solución de estas ecuaciones como:

- #### Modelos de Estados Continuos en Tiempo Discreto
Ecuaciones de la slide. 

### Sistemas Dinamicos Simbólicos: Estados Discretos, activados xEVENTOS (DEDS)

Almacenamiento memoria e intercambios (comunicacion) de informacion (=datos)


# C GRAFCET (IEC 60848)

Nivel. (Parte amarilla de la slide). Entradas y salidas digitales/discretas. Lo de amarillo es la parte secuencial del sistema. Se puede respresentar con un state chart. 
Nivel 2. nivel de control regulatorio. (PID en la slide)

#### Alternativa a los State Charts: Grafcet
- Está normalizado
- 

#### IEC 60848: especificaciones del lenguaje GRAFCET para diagramas de funciones secuenciales

Grafcet: Grafo funcional de Control Etapa-Trancision.
