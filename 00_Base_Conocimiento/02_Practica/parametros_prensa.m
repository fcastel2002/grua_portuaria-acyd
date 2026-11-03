%% parametros_prensa.m
%  Parámetros de la prensa (Anexo A, IEC 60848) con el modelo de planta
%  del pizarrón:
%
%      Fm = Kp·e + Ki·∫e        con  e = y* − y      (PI)
%      Fa = Fm − m·g − b·σ                            (balance de fuerzas)
%      σ̇  = Fa / m                                    (2da de Newton)
%      ẏ  = σ                                          (σ = velocidad)
%      h  = (y >= yh)   ;   l = (y <= yl)             (finales de carrera)
%
%  Los dos ejes (punzón y matriz) usan los mismos valores.
%  Correr esto ANTES de simular:  >> parametros_prensa
% ---------------------------------------------------------------------
clear; clc;

%% ---- Planta física (por eje) ----------------------------------------
m = 20;        % [kg]      masa móvil (carro + herramienta)
b = 900;       % [N·s/m]   fricción viscosa de la guía
g = 9.81;      % [m/s^2]

%% ---- Carrera y finales de carrera -----------------------------------
y_lo = 0.00;   % [m] posición inferior (tope mecánico)
y_hi = 0.20;   % [m] posición superior (tope mecánico) -> carrera 200 mm

yl = y_lo + 0.05*(y_hi - y_lo);   % [m] 0.010 - dispara "abajo"
yh = y_lo + 0.95*(y_hi - y_lo);   % [m] 0.190 - dispara "arriba"

%% ---- Control regulatorio (PI de posición) ---------------------------
Kp = 1400;     % [N/m]      acción proporcional
Ki = 50;       % [N/(m·s)]  acción integral

%% ---- Condiciones iniciales ------------------------------------------
%  Reposo: ambos ejes arriba, quietos, y el integrador del PI ya cargado
%  con el peso. Si arranca en cero, el eje se cae unos centímetros antes
%  de que la integral levante la fuerza: ese transitorio es artificial.
y0 = y_hi;         % [m]   posición inicial de los dos ejes
v0 = 0;            % [m/s] velocidad inicial
I0 = m*g/Ki;       % [m·s] integrador precargado -> Fm(0) = m·g

%% ---- Autómata --------------------------------------------------------
Ts    = 0.01;  % [s] período de muestreo del chart (Update method: Discrete)
t_esp = 5;     % [s] temporización de E5, el after(5, sec)

%% ---- Fuerza de Compresion --------------------------------------------
y_polvo = 0.05;   % [m]   altura de la carga de polvo
Kc      = 300;    % [N/m] rigidez del polvo

%% =====================================================================
%  VERIFICACIÓN
% =====================================================================
fprintf('--- Estabilidad del lazo -------------------------------------\n');
fprintf('Ec. característica:  m·s^3 + b·s^2 + Kp·s + Ki\n');
fprintf('Routh-Hurwitz:  b·Kp = %.0f  >  m·Ki = %.0f   -> margen x%.0f\n', ...
        b*Kp, m*Ki, (b*Kp)/(m*Ki));
p = roots([m b Kp Ki]);
fprintf('Polos de lazo cerrado:');  fprintf('  %.3f', real(p));  fprintf('\n');
fprintf('Cero del PI: %.4f rad/s   (Ki/Kp)\n', Ki/Kp);

fprintf('\n--- Magnitudes -----------------------------------------------\n');
fprintf('Peso del carro     : %.0f N\n', m*g);
fprintf('Fuerza proporcional a carrera completa: %.0f N\n', Kp*(y_hi-y_lo));
fprintf('Carrera %.0f mm, finales de carrera en %.0f y %.0f mm\n', ...
        1000*(y_hi-y_lo), 1000*yl, 1000*yh);

fprintf('\n--- Qué tenés que ver ----------------------------------------\n');
fprintf('Recorrido de un eje  : ~1.7 s\n');
fprintf('Ciclo completo       : ~12.2 s  (1.7 + 1.7 + 1.7 + 5 + 1.7 + saltos)\n');
fprintf('Sobrepaso más allá del tope: ~4 mm (2%% de la carrera)\n');
