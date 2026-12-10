function [T_order, T] = static_resid_tt(y, x, params, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 8
    T = [T; NaN(8 - size(T, 1), 1)];
end
T(1) = y(5)^params(7);
T(2) = y(6)*T(1);
T(3) = y(2)^(1-params(7));
T(4) = y(2)^params(2);
T(5) = (y(1)-T(4)/params(2))^(-params(1));
T(6) = y(2)^(params(2)-1);
T(7) = params(2)^(-1);
T(8) = y(1)-T(4)*T(7);
end
