% z = y(x)
%     y'(x)
% y" - 50y' = 0

% f = z_2
%     50*z_2;
%
% z(0) = 0
%        -50/(1-exp(50))
% t0 = 0, tf = 1;

fun = sample_functions(3);
z0 = [0; -50/(1-exp(50))];
tspan = [0 1]; % [t0 tf]
fun_exata = @(t) (1-exp(50*t))/(1-exp(50));

% Resolve o ivp com rk2
[t, z] = ode45(fun, tspan, z0);

% Calcula a solução exata e o erro
comparar_graf(fun_exata, t', z(:,1)')
