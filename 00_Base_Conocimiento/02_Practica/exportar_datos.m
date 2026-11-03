%% exportar_datos.m
%  Vuelca a un CSV todas las señales registradas de la última corrida,
%  remuestreadas en una grilla común. Correlo DESPUÉS de simular:
%
%     >> prensa_completa      % arma el modelo
%     (Run)
%     >> exportar_datos       % genera datos_prensa.csv
%
%  Después me pasás el CSV.
% ---------------------------------------------------------------------
function exportar_datos(archivo, paso)

if nargin < 1 || isempty(archivo), archivo = 'datos_prensa.csv'; end
if nargin < 2 || isempty(paso),    paso    = 0.01;               end

% --- buscar el dataset del logging ------------------------------------
if evalin('base', 'exist(''datos'',''var'')')
    D = evalin('base', 'datos');
elseif evalin('base', 'exist(''logsout'',''var'')')
    D = evalin('base', 'logsout');
else
    error(['No encuentro las señales registradas. ¿Corriste la simulación? ' ...
           'Tiene que quedar una variable "datos" en el workspace.']);
end

n = D.numElements;
if n == 0, error('El dataset está vacío: no hay señales marcadas para logging.'); end

% --- grilla de tiempo común -------------------------------------------
t0 = inf;  t1 = -inf;
for k = 1:n
    tt = D{k}.Values.Time;
    t0 = min(t0, tt(1));  t1 = max(t1, tt(end));
end
t = (t0:paso:t1)';

% --- remuestrear cada señal (retenedor de orden cero) ------------------
T = table(t, 'VariableNames', {'t'});
usados = {};
for k = 1:n
    e   = D{k};
    nom = e.Name;
    if isempty(nom), nom = sprintf('senal_%d', k); end
    nom = matlab.lang.makeValidName(nom);
    while any(strcmp(nom, usados)), nom = [nom '_b']; end   %#ok<AGROW>
    usados{end+1} = nom;                                     %#ok<AGROW>

    tt = e.Values.Time;
    vv = double(e.Values.Data);
    vv = vv(:);                       % por si viene como matriz
    if numel(vv) ~= numel(tt)
        vv = reshape(double(e.Values.Data), numel(tt), []);
        vv = vv(:,1);
    end
    if numel(tt) == 1
        T.(nom) = repmat(vv(1), numel(t), 1);
    else
        T.(nom) = interp1(tt, vv, t, 'previous', 'extrap');
    end
end

writetable(T, archivo);
fprintf('\nEscrito "%s"\n', archivo);
fprintf('   %d filas, %d señales, de t=%.2f a t=%.2f s\n', ...
        height(T), n, t(1), t(end));
fprintf('   carpeta: %s\n', pwd);
fprintf('   señales: %s\n', strjoin(usados, ', '));
end
