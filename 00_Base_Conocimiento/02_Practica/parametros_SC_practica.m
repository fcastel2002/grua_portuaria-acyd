%% prensa_completa.m
%  Modelo completo de la prensa: chart de Stateflow + dos ejes con lazo PI.
%  Registro al Simulation Data Inspector y arranque/paro con Manual Switch.
%
%  Un solo comando:   >> prensa_completa
%  Necesita parametros_prensa.m en la misma carpeta (lo llama solo).
% ---------------------------------------------------------------------

parametros_prensa;

modelo = 'Prensa_Completa';
if bdIsLoaded(modelo), close_system(modelo, 0); end
sfnew(modelo);

rt   = sfroot;
mach = rt.find('-isa','Stateflow.Machine','-and','Name',modelo);
ch   = mach.find('-isa','Stateflow.Chart');
ch.Name = 'Prensa';  ch.ActionLanguage = 'C';
ch.ChartUpdate = 'DISCRETE';  ch.SampleTime = 'Ts';
chart = [modelo '/Prensa'];

%% =====================================================================
%  1) SÍMBOLOS DEL CHART
%     entradas 1..5 = CS sh sl dh dl      salidas 1..8 = RDy LS RS LD RP RD ys yd
% =====================================================================
ent = {'CS','sh','sl','dh','dl'};
sal = {'RDy','LS','RS','LD','RP','RD','ys','yd'};

for k = 1:numel(ent)
    d = Stateflow.Data(ch);
    d.Name = ent{k};  d.Scope = 'Input';
    d.Props.Type.Method = 'Built-in';  d.DataType = 'boolean';
end
for k = 1:numel(sal)
    d = Stateflow.Data(ch);
    d.Name = sal{k};  d.Scope = 'Output';
    d.Props.Type.Method = 'Built-in';  d.DataType = 'double';
    if k >= 7, d.Props.InitialValue = 'y_hi'; end
end
for nom = {'y_lo','y_hi'}
    d = Stateflow.Data(ch);
    d.Name = nom{1};  d.Scope = 'Parameter';
    d.Props.Type.Method = 'Built-in';  d.DataType = 'double';
end

%% =====================================================================
%  2) ESTADOS Y TRANSICIONES
% =====================================================================
etapas = {
 'E1_Listo'        , ['en,du: RDy = sh && dh;' newline 'ex: RDy = 0;']
 'E2_BajarPunzon'  , ['en: LS = 1; ys = y_lo;' newline 'ex: LS = 0;']
 'E3_SubirPunzon'  , ['en: RS = 1; ys = y_hi;' newline 'ex: RS = 0;']
 'E4_BajarMatriz'  , ['en: LD = 1; yd = y_lo;' newline 'ex: LD = 0;']
 'E5_RetirarPieza' , ['en: RP = 1;'            newline 'ex: RP = 0;']
 'E6_SubirMatriz'  , ['en: RD = 1; yd = y_hi;' newline 'ex: RD = 0;']
};

S = cell(6,1);
for k = 1:6
    s = Stateflow.State(ch);
    s.Position    = [90, 40 + (k-1)*118, 210, 76];
    s.LabelString = [etapas{k,1} newline etapas{k,2}];
    S{k} = s;
end

recept = {'[CS && sh && dh]','[sl]','[sh]','[dl]','after(5, sec)'};
for k = 1:5
    t = Stateflow.Transition(ch);
    t.Source = S{k};  t.Destination = S{k+1};
    t.SourceOClock = 6;  t.DestinationOClock = 0;
    t.LabelString = recept{k};
    t.LabelPosition = [315, 128 + (k-1)*118, 115, 16];
end
tL = Stateflow.Transition(ch);
tL.Source = S{6};  tL.Destination = S{1};
tL.SourceOClock = 9;  tL.DestinationOClock = 9;
tL.LabelString = '[dh]';  tL.LabelPosition = [20, 390, 40, 16];

tD = Stateflow.Transition(ch);
tD.Destination = S{1};  tD.DestinationOClock = 0;
tD.SourceEndpoint = tD.DestinationEndpoint - [0 32];
tD.Midpoint       = tD.DestinationEndpoint - [0 16];

%% =====================================================================
%  3) LOS DOS EJES  (subsistemas idénticos)
%     entrada  1 = r (consigna)
%     salidas  1 = y     2 = h (arriba)     3 = l (abajo)
% =====================================================================
ejes = {'Eje_Punzon', 130; 'Eje_Matriz', 330};

for k = 1:2
    sub = [modelo '/' ejes{k,1}];
    add_block('simulink/Ports & Subsystems/Subsystem', sub, ...
              'Position', [430, ejes{k,2}, 620, ejes{k,2}+90]);
    delete_line(sub, 'In1/1', 'Out1/1');
    delete_block([sub '/In1']);  delete_block([sub '/Out1']);

    add_block('simulink/Sources/In1',  [sub '/r'], 'Position',[30 145 60 159]);
    add_block('simulink/Math Operations/Sum',  [sub '/e'], ...
              'Position',[100 142 120 162], 'Inputs','+-');
    add_block('simulink/Math Operations/Gain', [sub '/Kp'], ...
              'Position',[160 95 200 125], 'Gain','Kp');
    add_block('simulink/Continuous/Integrator', [sub '/Int_I'], ...
              'Position',[160 185 200 215], 'InitialCondition','I0');
    add_block('simulink/Math Operations/Gain', [sub '/Ki'], ...
              'Position',[230 185 270 215], 'Gain','Ki');
    add_block('simulink/Sources/Constant', [sub '/Peso'], ...
              'Position',[230 255 285 275], 'Value','m*g');
    add_block('simulink/Math Operations/Gain', [sub '/Friccion'], ...
              'Position',[230 310 285 340], 'Gain','b');
    add_block('simulink/Math Operations/Sum', [sub '/Fa'], ...
              'Position',[320 90 345 230], 'Inputs','++--');
    add_block('simulink/Math Operations/Gain', [sub '/inv_m'], ...
              'Position',[385 137 425 167], 'Gain','1/m');
    add_block('simulink/Continuous/Integrator', [sub '/sigma'], ...
              'Position',[465 137 500 167], 'InitialCondition','v0');
    add_block('simulink/Continuous/Integrator', [sub '/y'], ...
              'Position',[545 137 580 167], 'InitialCondition','y0', ...
              'LimitOutput','on', 'UpperSaturationLimit','y_hi', ...
              'LowerSaturationLimit','y_lo');
    add_block('simulink/Logic and Bit Operations/Compare To Constant', ...
              [sub '/lim_sup'], 'Position',[630 75 700 95], 'relop','>=','const','yh');
    add_block('simulink/Logic and Bit Operations/Compare To Constant', ...
              [sub '/lim_inf'], 'Position',[630 215 700 235], 'relop','<=','const','yl');
    % El ORDEN de creación fija el número de puerto: y=1, h=2, l=3
    add_block('simulink/Sinks/Out1', [sub '/y_pos'], 'Position',[750 145 780 159]);
    add_block('simulink/Sinks/Out1', [sub '/h'],     'Position',[750 78 780 92]);
    add_block('simulink/Sinks/Out1', [sub '/l'],     'Position',[750 218 780 232]);

    Lin = { 'r/1','e/1'
            'y/1','e/2'                 % realimentación de posición
            'e/1','Kp/1'
            'e/1','Int_I/1'
            'Kp/1','Fa/1'               % +  proporcional
            'Int_I/1','Ki/1'
            'Ki/1','Fa/2'               % +  integral
            'Peso/1','Fa/3'             % -  m*g
            'Friccion/1','Fa/4'         % -  b*sigma
            'Fa/1','inv_m/1'
            'inv_m/1','sigma/1'
            'sigma/1','y/1'
            'sigma/1','Friccion/1'
            'y/1','y_pos/1'
            'y/1','lim_sup/1'
            'y/1','lim_inf/1'
            'lim_sup/1','h/1'
            'lim_inf/1','l/1' };
    for j = 1:size(Lin,1)
        add_line(sub, Lin{j,1}, Lin{j,2}, 'autorouting','on');
    end
end

%% =====================================================================
%  4) NIVEL SUPERIOR
% =====================================================================
set_param(chart, 'Position', [180 170 350 350]);

% --- Arranque / paro con Manual Switch --------------------------------
%  Entrada 1 = Marcha (true). Doble clic sobre el switch durante la
%  simulación y pasa a Paro: la prensa termina el ciclo y se queda en E1.
add_block('simulink/Sources/Constant', [modelo '/Marcha'], ...
          'Position',[30 210 90 230], 'Value','true');
add_block('simulink/Sources/Constant', [modelo '/Paro'], ...
          'Position',[30 270 90 290], 'Value','false');
add_block('simulink/Signal Routing/Manual Switch', [modelo '/CS'], ...
          'Position',[125 220 155 280]);

% --- Terminadores para las salidas que no van a ningún bloque ----------
%  Las señales se registran igual: el logging se marca sobre el puerto.
sueltas = { 'Prensa',1; 'Prensa',2; 'Prensa',3
            'Prensa',4; 'Prensa',5; 'Prensa',6
            'Eje_Punzon',1; 'Eje_Matriz',1 };
for j = 1:size(sueltas,1)
    add_block('simulink/Sinks/Terminator', [modelo '/T' num2str(j)], ...
              'Position', [700, 40+42*j, 720, 60+42*j]);
end

% --- TODAS las conexiones del nivel superior ---------------------------
Ltop = { 'Marcha/1','CS/1'
         'Paro/1','CS/2'
         'CS/1','Prensa/1'                 % CS
         'Prensa/7','Eje_Punzon/1'         % ys -> consigna del punzón
         'Prensa/8','Eje_Matriz/1'         % yd -> consigna de la matriz
         'Eje_Punzon/2','Prensa/2'         % h  -> sh
         'Eje_Punzon/3','Prensa/3'         % l  -> sl
         'Eje_Matriz/2','Prensa/4'         % h  -> dh
         'Eje_Matriz/3','Prensa/5'         % l  -> dl
         'Prensa/1','T1/1'                 % RDy
         'Prensa/2','T2/1'                 % LS
         'Prensa/3','T3/1'                 % RS
         'Prensa/4','T4/1'                 % LD
         'Prensa/5','T5/1'                 % RP
         'Prensa/6','T6/1'                 % RD
         'Eje_Punzon/1','T7/1'             % y punzón
         'Eje_Matriz/1','T8/1' };          % y matriz

for j = 1:size(Ltop,1)
    add_line(modelo, Ltop{j,1}, Ltop{j,2}, 'autorouting','on');
end

%% =====================================================================
%  5) REGISTRO PARA EL SIMULATION DATA INSPECTOR
% =====================================================================
set_param(modelo, 'SignalLogging','on', 'SignalLoggingName','datos', ...
                  'SignalLoggingSaveFormat','Dataset');

reg = { 'Prensa',7,'ys_consigna';   'Eje_Punzon',1,'y_punzon'
        'Prensa',8,'yd_consigna';   'Eje_Matriz',1,'y_matriz'
        'Eje_Punzon',2,'sh';        'Eje_Punzon',3,'sl'
        'Eje_Matriz',2,'dh';        'Eje_Matriz',3,'dl'
        'Prensa',1,'RDy';           'Prensa',2,'LS'
        'Prensa',3,'RS';            'Prensa',4,'LD'
        'Prensa',5,'RP';            'Prensa',6,'RD'
        'CS',1,'CS' };

for j = 1:size(reg,1)
    ph = get_param([modelo '/' reg{j,1}], 'PortHandles');
    set_param(ph.Outport(reg{j,2}), 'DataLogging','on', ...
              'DataLoggingNameMode','Custom', 'DataLoggingName', reg{j,3});
end

try
    for j = 1:6, S{j}.LoggingInfo.DataLogging = 1; end
    estados_ok = true;
catch
    estados_ok = false;
end

%% =====================================================================
%  6) SIMULACIÓN EN TIEMPO REAL
% =====================================================================
set_param(modelo, 'StopTime','60', 'SolverType','Variable-step');
try
    set_param(modelo, 'EnablePacing','on', 'PacingRate','1');
    pacing_ok = true;
catch
    pacing_ok = false;
end

save_system(modelo);
open_system(modelo);
open_system(chart);

fprintf('\n"%s.slx" listo en %s\n', modelo, pwd);
fprintf('Conexiones: %d en el nivel superior, %d dentro de cada eje.\n', ...
        size(Ltop,1), size(Lin,1));
fprintf('Dale Run. Arranca ciclando; doble clic en el Manual Switch para parar.\n');
if ~pacing_ok
    fprintf('Activá Simulation Pacing a mano (desplegable del botón Run).\n');
end
if ~estados_ok
    fprintf('Activá el registro de estados a mano: chart -> SIMULATION -> Log Active State.\n');
end
