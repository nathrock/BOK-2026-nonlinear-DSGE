function [T_order, T] = dynamic_resid_tt(y, x, params, steady_state, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 8
    T = [T; NaN(8 - size(T, 1), 1)];
end
T(1) = y(34)^(-1);
T(2) = params(10)*y(20)^params(9);
T(3) = y(41)^params(6);
T(4) = y(41)^(params(6)-1);
T(5) = (steady_state(7))*(y(25)/params(8))^params(4);
T(6) = y(19)/(steady_state(3));
T(7) = T(6)^params(3);
T(8) = params(2)*y(25)^params(6);
end
