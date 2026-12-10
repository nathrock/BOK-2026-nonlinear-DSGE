function [T_order, T] = dynamic_resid_tt(y, x, params, steady_state, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 8
    T = [T; NaN(8 - size(T, 1), 1)];
end
T(1) = y(7)^params(3);
T(2) = y(57)*T(1);
T(3) = y(38)^params(5);
T(4) = params(7)/2;
T(5) = T(4)*(y(45)/y(7)-params(2))^2;
T(6) = log(y(47))+y(23)^2/2;
T(7) = T(6)/y(23);
T(8) = normpdf(T(7),0,1);
end
