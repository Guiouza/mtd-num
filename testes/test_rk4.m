A = [0 0 0 0;
     0.5 0 0 0;
     0 0.5 0 0;
     0 0 1 0];
B = [1/6 2/6 2/6 1/6];
C = [0 0.5 0.5 1];
ordem = 4;

RK4 = RK(A, B, C, ordem);

fun = sample_functions(2); % f(t,y) = 1/t^2 - y/t - y^2;
t0 = 1; y0 = -1;
n=10; h=0.1;

% Resolve o ivp com rk2
[t_span, sol] = solve_ivp(fun, t0, y0, n, h, RK4);

% Calcula a solução exata e o erro
fun_exata = @(t) -1/t;
comparar_graf(fun_exata, t_span, sol)