%% prensa_hibrida.m
%  Sistema HÍBRIDO completo de la prensa de polvos comprimidos.
%  (Anexo A, Figura A.1 de IEC 60848:2013)
%
%  Arquitectura que arma este script:
%
%     [CS]---->+-------------------+---- LS,RS,LD,RD ---->+---------+
%              |  Stateflow chart  |                      | PLANTA  |
%              |  "Prensa"         |<--- sh,sl,dh,dl -----| (Simulink)
%              +-------------------+                      +---------+
%              autómata DISCRETO                     estados CONTINUOS
%              activado por eventos                  (posiciones zs, zd)
%
%  Corré:  >> prensa_hibrida
%  y después dale Run al modelo. Stop time = 45 s (unos 3 ciclos).
% ---------------------------------------------------------------------

modelo = 'Prensa_Hibrida';
V      = 0.5;    % [1/s] velocidad de los ejes -> 2 s de recorrido completo
Ts     = 0.01;   % [s]   período del autómata (100 Hz)

if bdIsLoaded(modelo)
    close_system(modelo, 0);
end
sfnew(modelo);

rt   = sfroot;
mach = rt.find('-isa','Stateflow.Machine','-and','Name',modelo);
ch   = mach.find('-isa','Stateflow.Chart');

ch.Name           = 'Prensa';
ch.ActionLanguage = 'C';
ch.ChartUpdate    = 'DISCRETE';    % base de tiempo fija: la necesita after(5,sec)
ch.SampleTime     = num2str(Ts);

chartPath = [modelo '/Prensa'];

%% =====================================================================
%  1) SÍMBOLOS DEL CHART  (el panel "Symbols" del editor)
%     El ORDEN en que se crean fija el número de puerto del bloque.
%     Entradas: 1=CS 2=sh 3=sl 4=dh 5=dl
%     Salidas : 1=RDy 2=LS 3=RS 4=LD 5=RP 6=RD
%     Las entradas van boolean (vienen de comparadores) y las salidas
%     double, porque el bloque Sum de la planta no acepta booleanos.
% =====================================================================
entradas = {'CS','sh','sl','dh','dl'};
salidas  = {'RDy','LS','RS','LD','RP','RD'};

for k = 1:numel(entradas)
    d = Stateflow.Data(ch);
    d.Name              = entradas{k};
    d.Scope             = 'Input';
    d.Props.Type.Method = 'Built-in';
    d.DataType          = 'boolean';
end
for k = 1:numel(salidas)
    d = Stateflow.Data(ch);
    d.Name              = salidas{k};
    d.Scope             = 'Output';
    d.Props.Type.Method = 'Built-in';
    d.DataType          = 'double';
end

%% =====================================================================
%  2) ETAPAS DE GRAFCET  ->  ESTADOS DE STATEFLOW
%     La acción continua de la norma se traduce con el par entry/exit:
%     se enciende al entrar y se apaga al salir, o sea vale 1 exactamente
%     mientras la etapa está activa.
%     La etapa 1 lleva una ACCIÓN CONDICIONAL (RDy sólo si sh.dh): por eso
%     usa "en,du" -- se evalúa al entrar y se re-evalúa en cada paso.
% =====================================================================
etapas = {
  'E1_Listo'        , ['en,du: RDy = sh && dh;' newline 'ex: RDy = 0;']
  'E2_BajarPunzon'  , ['en: LS = 1;' newline 'ex: LS = 0;']
  'E3_SubirPunzon'  , ['en: RS = 1;' newline 'ex: RS = 0;']
  'E4_BajarMatriz'  , ['en: LD = 1;' newline 'ex: LD = 0;']
  'E5_RetirarPieza' , ['en: RP = 1;' newline 'ex: RP = 0;']
  'E6_SubirMatriz'  , ['en: RD = 1;' newline 'ex: RD = 0;']
};

S = cell(size(etapas,1),1);
for k = 1:size(etapas,1)
    s             = Stateflow.State(ch);
    s.Position    = [90, 40 + (k-1)*115, 200, 72];
    s.LabelString = [etapas{k,1} newline etapas{k,2}];
    S{k}          = s;
end

%% =====================================================================
%  3) RECEPTIVIDADES  ->  CONDICIONES DE TRANSICIÓN
% =====================================================================
recept = { '[CS && sh && dh]', '[sl]', '[sh]', '[dl]', 'after(5, sec)' };

for k = 1:5
    t                   = Stateflow.Transition(ch);
    t.Source            = S{k};
    t.Destination       = S{k+1};
    t.SourceOClock      = 6;      % sale por abajo
    t.DestinationOClock = 0;      % entra por arriba (12 en punto)
    t.LabelString       = recept{k};
    t.LabelPosition     = [305, 125 + (k-1)*115, 115, 16];
end

% Cierre del lazo: etapa 6 -> etapa 1 por el costado izquierdo
tL                   = Stateflow.Transition(ch);
tL.Source            = S{6};
tL.Destination       = S{1};
tL.SourceOClock      = 9;
tL.DestinationOClock = 9;
tL.LabelString       = '[dh]';
tL.LabelPosition     = [20, 380, 40, 16];

% Transición POR DEFECTO -> define cuál es la etapa inicial
tD                   = Stateflow.Transition(ch);
tD.Destination       = S{1};
tD.DestinationOClock = 0;
tD.SourceEndpoint    = tD.DestinationEndpoint - [0 32];
tD.Midpoint          = tD.DestinationEndpoint - [0 16];

%% =====================================================================
%  4) LA PLANTA CONTINUA
%     Dos ejes idénticos. Cada uno:  v = V*(subir - bajar)  ->  integrador
%     saturado en [0,1]  ->  dos finales de carrera por comparación.
%     z = 1 es arriba, z = 0 es abajo. Arranca todo arriba (IC = 1).
% =====================================================================
set_param(chartPath, 'Position', [180 96 340 324]);

add_block('simulink/Sources/Constant', [modelo '/CS'], ...
          'Position',[60 150 100 170], 'Value','1', 'OutDataTypeStr','boolean');

ejes = { 'Punzon', 120, 'SH','>=','0.999', 'SL','<=','0.001'
         'Matriz', 240, 'DH','>=','0.999', 'DL','<=','0.001' };

for k = 1:2
    nom = ejes{k,1};   y = ejes{k,2};

    add_block('simulink/Math Operations/Sum', [modelo '/Sum' nom], ...
              'Position',[400 y 420 y+20], 'Inputs','+-');

    add_block('simulink/Math Operations/Gain', [modelo '/V' nom], ...
              'Position',[450 y 480 y+20], 'Gain',num2str(V));

    add_block('simulink/Continuous/Integrator', [modelo '/z' nom], ...
              'Position',[510 y-5 540 y+25], ...
              'InitialCondition','1', 'LimitOutput','on', ...
              'UpperSaturationLimit','1', 'LowerSaturationLimit','0');

    add_block('simulink/Logic and Bit Operations/Compare To Constant', ...
              [modelo '/' ejes{k,3}], 'Position',[590 y-15 650 y+5], ...
              'relop',ejes{k,4}, 'const',ejes{k,5});

    add_block('simulink/Logic and Bit Operations/Compare To Constant', ...
              [modelo '/' ejes{k,6}], 'Position',[590 y+25 650 y+45], ...
              'relop',ejes{k,7}, 'const',ejes{k,8});
end

add_block('simulink/Signal Routing/Mux', [modelo '/Mux'], ...
          'Position',[700 150 705 220], 'Inputs','2');
add_block('simulink/Sinks/Scope', [modelo '/Posiciones'], ...
          'Position',[750 170 790 200]);

%% =====================================================================
%  5) CABLEADO
% =====================================================================
L = { 'Prensa/3','SumPunzon/1'      % RS  -> (+)
      'Prensa/2','SumPunzon/2'      % LS  -> (-)
      'SumPunzon/1','VPunzon/1'
      'VPunzon/1','zPunzon/1'
      'zPunzon/1','SH/1'
      'zPunzon/1','SL/1'
      'zPunzon/1','Mux/1'
      'Prensa/6','SumMatriz/1'      % RD  -> (+)
      'Prensa/4','SumMatriz/2'      % LD  -> (-)
      'SumMatriz/1','VMatriz/1'
      'VMatriz/1','zMatriz/1'
      'zMatriz/1','DH/1'
      'zMatriz/1','DL/1'
      'zMatriz/1','Mux/2'
      'CS/1','Prensa/1'
      'SH/1','Prensa/2'
      'SL/1','Prensa/3'
      'DH/1','Prensa/4'
      'DL/1','Prensa/5'
      'Mux/1','Posiciones/1' };

for k = 1:size(L,1)
    add_line(modelo, L{k,1}, L{k,2}, 'autorouting','on');
end

%% =====================================================================
%  6) SOLVER Y CIERRE
% =====================================================================
set_param(modelo, 'StopTime','45', 'SolverType','Variable-step');

save_system(modelo);
open_system(modelo);
open_system(chartPath);

fprintf('\nModelo "%s.slx" creado en %s\n', modelo, pwd);
fprintf('Dale Run. Un ciclo dura ~13 s: 2+2+2+5+2.\n');
fprintf('En el chart vas a ver el estado activo iluminarse en tiempo real.\n');
