function [T_order, T] = dynamic_resid_tt(y, x, params, steady_state, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 11
    T = [T; NaN(11 - size(T, 1), 1)];
end
T(1) = params(8)/2;
T(2) = T(1)*(y(18)-y(5))^2;
T(3) = y(5)^params(7);
T(4) = y(19)*T(3);
T(5) = y(15)^(1-params(7));
T(6) = y(15)^params(2);
T(7) = (y(14)-T(6)/params(2))^(-params(1));
T(8) = y(15)^(params(2)-1);
T(9) = 1/y(16);
T(10) = params(2)^(-1);
T(11) = y(14)-T(6)*T(10);
end
