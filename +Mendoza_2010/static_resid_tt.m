function [T_order, T] = static_resid_tt(y, x, params, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 4
    T = [T; NaN(4 - size(T, 1), 1)];
end
T(1) = y(1)-params(12)*y(3)^params(8)/params(8);
T(2) = params(11)*exp(y(17))*y(14)^params(1);
T(3) = y(3)^params(6);
T(4) = y(16)^(1-params(1)-params(6));
end
