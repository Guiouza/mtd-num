%% Exercicio 10 - Adams-Bashforth vs. Milne (4a ordem)
% PVI: y' = -6y + 6, t > 0, y(0) = 2
% Solucao exata: y(t) = 1 + exp(-6t)
clear; clc; close all;

f = @(t, y) -6*y + 6;
y_exata = @(t) 1 + exp(-6*t);

h = 0.1;
t = (0:h:1).';
N = length(t) - 1;

% (a) Metodo de Adams-Bashforth de 4a ordem
% y_{i+1} = y_i + (h/24)*(55*f_i - 59*f_{i-1} + 37*f_{i-2} - 9*f_{i-3})
y_ab = zeros(N+1, 1);
y_ab(1:4) = y_exata(t(1:4)); % y(0) e valores exatos em t = 0.1, 0.2, 0.3

for i = 4:N
    fi   = f(t(i),   y_ab(i));
    fi1  = f(t(i-1), y_ab(i-1));
    fi2  = f(t(i-2), y_ab(i-2));
    fi3  = f(t(i-3), y_ab(i-3));
    y_ab(i+1) = y_ab(i) + (h/24) * (55*fi - 59*fi1 + 37*fi2 - 9*fi3);
end

% (b) Metodo de Milne de 4a ordem
% y_{i+1} = y_{i-3} + (4h/3)*(2*f_i - f_{i-1} + 2*f_{i-2})
y_ml = zeros(N+1, 1);
y_ml(1:4) = y_exata(t(1:4));

for i = 4:N
    fi   = f(t(i),   y_ml(i));
    fi1  = f(t(i-1), y_ml(i-1));
    fi2  = f(t(i-2), y_ml(i-2));
    y_ml(i+1) = y_ml(i-3) + (4*h/3) * (2*fi - fi1 + 2*fi2);
end

y_ex = y_exata(t);
erro_ab = abs(y_ex - y_ab);
erro_ml = abs(y_ex - y_ml);

T = table(t, y_ex, y_ab, erro_ab, y_ml, erro_ml, ...
    'VariableNames', {'t', 'y_Exata', 'y_AB', 'Erro_AB', 'y_Milne', 'Erro_Milne'});
format long;
disp('--- Comparacao Adams-Bashforth vs. Milne (h = 0.1) ---');
disp(T);

figure('Name', 'Exercicio 10 - Comparacao de Erros');
subplot(1, 2, 1);
plot(t, y_ex, 'k-', 'LineWidth', 1.3, 'DisplayName', 'Exata'); hold on;
plot(t(4:end), y_ab(4:end), 'bo--', 'LineWidth', 1.2, 'DisplayName', 'Adams-Bashforth');
plot(t(4:end), y_ml(4:end), 'rd--', 'LineWidth', 1.2, 'DisplayName', 'Milne');
grid on;
xlabel('t'); ylabel('y(t)');
title('Solucoes Numericas');
legend('Location', 'best');
