function [T_order, T] = static_resid_tt(y, x, params, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 7
    T = [T; NaN(7 - size(T, 1), 1)];
end
T(1) = y(2)^(-1);
T(2) = params(10)*y(4)^params(9);
T(3) = y(9)^params(6);
T(4) = y(9)^(params(6)-1);
T(5) = (y(9)/params(8))^params(4);
T(6) = (y(7))*T(5);
T(7) = (y(3)/(y(3)))^params(3);
end
