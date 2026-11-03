% Prueba rapida: motor + switch ON/OFF con histeresis
Tm_max=3; 
Km=2e-5; 
Kl=1.3e-5; 
b=1e-4; 
J=0.01;   % planta
w_hi=262.5; 
w_lo=237.5;                          % banda del rele

dt=1e-4; t=0:dt:8; w=zeros(size(t)); s=ones(size(t));
for k=1:numel(t)-1
    if     w(k)>=w_hi, s(k)=0;          % muy rapido -> apaga
    elseif w(k)<=w_lo, s(k)=1;          % muy lento  -> enciende
    else,              s(k)=s(max(k-1,1));   % en el medio -> mantiene
    end
    Tm = s(k)*(Tm_max - Km*w(k)^2);
    w(k+1) = w(k) + dt*(Tm - Kl*w(k)^2 - b*w(k))/J;
end
s(end)=s(end-1);

subplot(2,1,1), plot(t,w), grid on, ylabel('\omega [rad/s]')
subplot(2,1,2), stairs(t,s), grid on, ylim([-.2 1.2])
xlabel('t [s]'), ylabel('switch')