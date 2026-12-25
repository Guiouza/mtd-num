function f = sample_functions(n)
% Retorna uma referência de função de acordo com o valor de n
    if n == 1
        % Teste 1
        f = @(t,y) 1/(1+t^2) - 2*y^2;
    elseif n == 2
        % Exercício 4.1
        f = @(t,y) 1/t^2 - y/t - y^2;
    elseif n == 3
        % Exercício 7.1
        f = @(t,z) [z(2); 50*z(2)];
    end
end