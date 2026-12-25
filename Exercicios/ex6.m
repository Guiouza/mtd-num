%% Exercicio 6 - Diferencas Finitas e Extrapolacao de Richardson
function [x, y] = resolver_df(h)
N = round(1 / h);
x = linspace(0, 1, N + 1).';
M = N - 1; % numero de nos internos (i = 1, ..., N-1)

% Discretizacao de y'' + 2y' + y = x_i:
% (1/h^2 - 1/h)*y_{i-1} + (-2/h^2 + 1)*y_i + (1/h^2 + 1/h)*y_{i+1} = x_i
c_ant  = 1 / h^2 - 1 / h;
c_atual = -2 / h^2 + 1;
c_prox  = 1 / h^2 + 1 / h;

A = diag(c_ant * ones(M, 1)) + ...
    diag(c_atual  * ones(M - 1, 1), -1) + ...
    diag(c_prox  * ones(M - 1, 1),  1);

b = x(2:end-1);
% Como y(0) = 0 e y(1) = 0, os termos de contorno nao alteram b

y_interno = A \ b;
y = [0; y_interno; 0];
end

% EDO: y'' + 2y' + y = x,  x in (0, 1),  y(0) = 0,  y(1) = 0
clear; clc; close all;

% Resolve por diferencas finitas centrais O(h^2)
[x01, y01]   = resolver_df(0.1);
[x005, y005] = resolver_df(0.05);

% Extrapolacao de Richardson para metodo de ordem p = 2 nos nos comuns (passo 0.1)
% Como h passa de 0.1 para 0.05 (razao 2): y_Rich = (4*y(h/2) - y(h)) / (2^2 - 1)
y005_comum = y005(1:2:end);
y_rich     = (4 * y005_comum - y01) / 3;

T = table(x01, y01, y005_comum, y_rich, 'VariableNames', {'x', 'y_h01', 'y_h005', 'y_Richardson'});
format long;
disp('--- Tabela de Resultados (nos da malha h = 0.1) ---');
disp(T);
