% Exercício 2 - Diferenças finitas O(h^2) para:
% y'' + x*y' + y = 2*x, com y(0) = 1 e y(1) = 0, passo h = 0.1

clear; clc; % para limpar o terminal e as variaveis

h = 0.1;
xa = 0.0; xb = 1.0;
ya = 1.0; yb = 0.0;

N = round((xb - xa) / h);
x = linspace(xa, xb, N + 1)';

M = N - 1;
A = zeros(M, M); % matriz A do sistema: Ay=b
b = zeros(M, 1); % vetor b

for idx = 1:M
    i = idx + 1;                % índice do nó na malha (2..10 -> x_1..x_9)
    xi = x(i);

    c_esq = 1/(h^2) - xi/(2*h); % y_{i-1}
    c_cen = -2/(h^2) + 1; % y_{i}
    c_dir = 1/(h^2) + xi/(2*h); % y_{i+1}
    rhs = 2*xi;

    if idx == 1
        rhs = rhs - c_esq * ya; % y_0 = 1 é conhecido
    else
        A(idx, idx - 1) = c_esq;
    end

    A(idx, idx) = c_cen;

    if idx == M
        rhs = rhs - c_dir * yb; % y_N = 0 é conhecido
    else
        A(idx, idx + 1) = c_dir;
    end

    b(idx) = rhs;
end

% Resolve o sistema linear tridiagonal
y_int = A \ b;

% Monta o vetor completo incluindo as condições de contorno
y = [ya; y_int; yb];

% Exibe a tabela de resultados
fprintf('  i  |   x_i   |     y_i\n');
fprintf('-----+---------+--------------\n');
for k = 1:(N + 1)
    fprintf(' %2d  |  %5.1f  | %11.8f\n', k - 1, x(k), y(k));
end

% Opcional: plota a solução aproximada
figure;
plot(x, y, '-o', 'LineWidth', 1.5);
grid on;
xlabel('x');
ylabel('y(x)');
title('Solução aproximada por diferenças finitas O(h^2), h = 0.1');