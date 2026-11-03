%% crear_prensa_stateflow.m
%  Construye el Statechart de la PRENSA DE POLVOS COMPRIMIDOS
%  (Anexo A, Figura A.1 de IEC 60848:2013 - pag. 47 del PDF de cátedra)
%
%  GRAFCET original                        Traducción a Stateflow
%  --------------------------------------------------------------------
%  Etapa 1 (inicial)  RDy si sh.dh   -->   E1_Listo   (dest. de la transición por defecto)
%    (1) CS.sh.dh                    -->   [CS && sh && dh]
%  Etapa 2            LS             -->   E2_BajarPunzon
%    (2) sl                          -->   [sl]
%  Etapa 3            RS             -->   E3_SubirPunzon
%    (3) sh                          -->   [sh]
%  Etapa 4            LD             -->   E4_BajarMatriz
%    (4) dl                          -->   [dl]
%  Etapa 5            RP             -->   E5_RetirarPieza
%    (5) 5s/X5                       -->   after(5, sec)
%  Etapa 6            RD             -->   E6_SubirMatriz
%    (6) dh                          -->   [dh]  (vuelve a E1)
%
%  Uso:  >> crear_prensa_stateflow
% ---------------------------------------------------------------------

modelo = 'Prensa_GRAFCET';

if bdIsLoaded(modelo)
    close_system(modelo, 0);
end
sfnew(modelo);

rt   = sfroot;
mach = rt.find('-isa','Stateflow.Machine','-and','Name',modelo);
ch   = mach.find('-isa','Stateflow.Chart');

ch.Name           = 'Prensa';
ch.ActionLanguage = 'C';
ch.ChartUpdate    = 'DISCRETE';   % base de tiempo fija: necesaria para after(5,sec)
ch.SampleTime     = '0.01';       % 100 Hz

%% ---------- Datos: entradas (sensores) y salidas (actuadores) --------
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
    d.DataType          = 'boolean';
end

%% ---------- Etapas -> Estados ----------------------------------------
%  La acción continua de GRAFCET se traduce como entry (activa) + exit
%  (desactiva): así la salida vale 1 exactamente mientras la etapa está
%  activa, igual que en la norma.
%  La etapa 1 lleva una ACCIÓN CONDICIONAL (RDy sólo si sh.dh), y por eso
%  se escribe con during en vez de entry.

etapas = {
  'E1_Listo'         , ['during: RDy = sh && dh;' newline 'exit: RDy = 0;']
  'E2_BajarPunzon'   , ['entry: LS = 1;'  newline 'exit: LS = 0;']
  'E3_SubirPunzon'   , ['entry: RS = 1;'  newline 'exit: RS = 0;']
  'E4_BajarMatriz'   , ['entry: LD = 1;'  newline 'exit: LD = 0;']
  'E5_RetirarPieza'  , ['entry: RP = 1;'  newline 'exit: RP = 0;']
  'E6_SubirMatriz'   , ['entry: RD = 1;'  newline 'exit: RD = 0;']
};

S = cell(size(etapas,1),1);
for k = 1:size(etapas,1)
    s              = Stateflow.State(ch);
    s.Position     = [90, 40 + (k-1)*115, 190, 72];
    s.LabelString  = [etapas{k,1} newline etapas{k,2}];
    S{k}           = s;
end

%% ---------- Transiciones -> receptividades ---------------------------
recept = { '[CS && sh && dh]', '[sl]', '[sh]', '[dl]', 'after(5, sec)' };

for k = 1:5
    t                    = Stateflow.Transition(ch);
    t.Source             = S{k};
    t.Destination        = S{k+1};
    t.SourceOClock       = 6;    % sale por abajo
    t.DestinationOClock  = 0;    % entra por arriba
    t.LabelString        = recept{k};
    t.LabelPosition      = [295, 125 + (k-1)*115, 110, 16];
end

% Lazo de cierre: etapa 6 -> etapa 1, por el costado izquierdo
tLazo                   = Stateflow.Transition(ch);
tLazo.Source            = S{6};
tLazo.Destination       = S{1};
tLazo.SourceOClock      = 9;
tLazo.DestinationOClock = 9;
tLazo.LabelString       = '[dh]';
tLazo.LabelPosition     = [20, 380, 40, 16];

% Transición por defecto -> etapa inicial
tDef                    = Stateflow.Transition(ch);
tDef.Destination        = S{1};
tDef.DestinationOClock  = 0;
tDef.SourceEndpoint     = tDef.DestinationEndpoint - [0 32];
tDef.Midpoint           = tDef.DestinationEndpoint - [0 16];

%% ---------- Guardar y abrir -----------------------------------------
save_system(modelo);
open_system(modelo);

fprintf('\nListo. Modelo "%s.slx" creado en %s\n', modelo, pwd);
fprintf('Entradas : %s\n', strjoin(entradas, ', '));
fprintf('Salidas  : %s\n', strjoin(salidas,  ', '));
fprintf(['\nOJO: el chart no va a avanzar solo. Las entradas sh, sl, dh, dl\n' ...
         'son sensores: si nadie las mueve, se queda en E1_Listo para siempre.\n' ...
         'Ver la nota al final del archivo.\n']);

% ---------------------------------------------------------------------
% PARA PROBARLO HOY MISMO, sin modelar la planta:
%   1. Agregá 5 bloques Manual Switch (Simulink > Signal Routing), cada uno
%      entre una Constant 0 y una Constant 1, y conectalos a CS, sh, sl,
%      dh, dl. Poné un Scope o Display en las 6 salidas.
%   2. Activá Simulation Pacing (menú Run) en 1 s de simulación por segundo
%      real, si no la corrida termina antes de que llegues a hacer clic.
%   3. Arrancá con sh=1 y dh=1 (punzón y matriz arriba): tiene que encenderse
%      RDy. Poné CS=1 y va a pasar a E2 con LS=1.
%   4. De ahí en adelante simulá los sensores a mano siguiendo la secuencia:
%      sl=1 -> E3 ; sh=1 -> E4 ; dl=1 -> E5 ; esperás 5 s -> E6 ; dh=1 -> E1.
% ---------------------------------------------------------------------
