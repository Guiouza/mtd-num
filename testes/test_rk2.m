A = [0 0; 1 0];
B = [1/2 1/2];
C = [0, 1];
ordem = 2;

RK2 = RK(A, B, C, ordem);

fun = test_funcitons(2); % f(t,y) = 1/t^2 - y/t - y^2;
t0 = 1; y0 = -1;
n=10; h=0.1;

% Resolve o ivp com rk2
[t_span, sol] = solve_ivp(fun, t0, y0, n, h, RK2);

% Calcula a solução exata e o erro  
fun_exata = @(t) t/(1+t^2);
comparar_graf(fun_exata, t_span, sol)