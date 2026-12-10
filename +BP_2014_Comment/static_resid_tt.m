function [T_order, T] = static_resid_tt(y, x, params, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 2
    T = [T; NaN(2 - size(T, 1), 1)];
end
T(1) = (exp(y(10))*exp(y(5)))^(1-params(11));
T(2) = exp(y(7))^params(11);
end
