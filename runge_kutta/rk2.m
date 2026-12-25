function [t_span, sol] = rk2(fun, t0, y0, n, h)
    % Solve ivp with runge-kutta 2
    %
    % A = [0 0]
    %     [1 0]
    %
    % B = [1/2, 1/2]
    %
    % C = [0, 1]

    dim = size(y0);
    sol = zeros(dim(1), n+1);
    t_span = zeros(1, n+1);

    sol(1) = y0;
    t_span(1) = t0;

    t = t0;
    y = y0;
    for i=1:n
        k1 = h*fun(t,y);
        k2 = h*fun(t + h, y + k1);
        y = y + (k1 + k2)/2;
        t = t + h;
        sol(:, i + 1) = y;
        t_span(i + 1) = t;
    end
end