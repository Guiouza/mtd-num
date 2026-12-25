%% Exercício 5 - Série de Taylor com critério de parada na diferença
% entre aproximações sucessivas: |P_{k+1}(0.1) - P_k(0.1)| < tol
% PVI: y' = x*y + 1, y(0) = 1

clear; clc;

x_final = 0.1;
y0 = 1.0;
tol = 1e-6; % garante ao menos 4 casas decimais corretas
max_iter = 50; % apenas para o algoritmo nao rodar infinitamente

d = [y0; 0 * y0 + 1];
t0 = d(1) * (x_final^0) / factorial(0);
t1 = d(2) * (x_final^1) / factorial(1);
P = t0 + t1;

fprintf('Grau k |   y^(k)(0)  |    P_k(0.1)    | |P_k - P_{k-1}|\n');
fprintf('-------+-------------+----------------+-----------------\n');
fprintf('   0   |  %9.0f  | %14.8f |       ---\n', d(1), t0);
fprintf('   1   |  %9.0f  | %14.8f | %15.3e\n', d(2), P, abs(P - t0));

k = 1;
while k < max_iter
    % Próxima derivada em x = 0: y^(k+1)(0) = k * y^(k-1)(0)
    % pela regra de k-ésima derivada do produto
    d_prox = k * d(k); % d(k) corresponde a y^(k-1)(0)
    d = [d; d_prox];

    % Próxima parcela e nova aproximação P_{k+1}
    t_prox = d_prox * (x_final^(k + 1)) / factorial(k + 1);
    P_prox = P + t_prox;

    % Diferença entre aproximações sucessivas (igual à parcela t_{k+1})
    diff_P = abs(P_prox - P);

    k = k + 1;
    P = P_prox;

    fprintf('   %d   |  %9.0f  | %14.8f | %15.3e\n', k, d_prox, P, diff_P);

    if diff_P < tol
        break;
    end
end

fprintf('\nParou no grau k = %d com y(0.1) ≈ %.8f (4 casas decimais: %.4f)\n', k, P, P);