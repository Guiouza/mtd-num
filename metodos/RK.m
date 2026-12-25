classdef RK
    %RK classe genérica de métodos Runge-Kutta

    properties
        n 
        A 
        B 
        C 
    end

    methods
        function obj = RK(A, B, C, n)
            %RK Construct an instance of this class
            %   Detailed explanation goes here
            obj.A = A;
            obj.B = B;
            obj.C = C;
            obj.n = n;
        end

        function [tnew, ynew] = step(obj, fun, t, y, h)
            [dim, ~] = size(y);
            k = zeros(dim, obj.n);
            for i=1:obj.n
                k(:,i) = h*fun(t + h*obj.C(i), y + sum(obj.A(i, :) .* k, 2));
            end
            tnew = t + h;
            ynew = y + sum(obj.B .* k, 2);
        end
    end
end