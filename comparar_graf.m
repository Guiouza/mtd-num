function comparar_graf(fexata, t_span, sol)
% DESENHA O GRAFICO E IMPRIME UMA TABELA
format long

n = length(t_span);

% Calcula a solução exata e o erro
sol_exata = zeros(1, n);
erro = zeros(1, n);

for i=1:n
    sol_exata(i) = fexata(t_span(i));
    erro(i) = abs(sol_exata(i) - sol(i));
end

% plota o gráfico
figure;
plot(t_span, sol, 'o-', t_span, sol_exata, 'LineWidth', 1.5);
xlabel('t'); ylabel('y');
legend('Metodo', 'Exata'); grid on;

% Imprime a tabela
{'t', 'sol', 'exata', 'erro'}
[t_span', sol', sol_exata', erro']

end
