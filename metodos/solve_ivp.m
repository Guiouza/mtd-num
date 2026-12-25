function [t_span, sol] = solve_ivp(fun, t0, y0, n, h, mtd)
% Solve ivp with method

dim = size(y0);
sol = zeros(dim(1), n+1);
t_span = zeros(1, n+1);

sol(:,1) = y0;
t_span(1) = t0;

t = t0;
y = y0;
for i=1:n
    [t, y] = mtd.step(fun, t, y, h);
    sol(:, i + 1) = y;
    t_span(i + 1) = t;
end

end