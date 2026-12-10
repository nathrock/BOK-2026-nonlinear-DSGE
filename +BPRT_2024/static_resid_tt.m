function [T_order, T] = static_resid_tt(y, x, params, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 10
    T = [T; NaN(10 - size(T, 1), 1)];
end
T(1) = params(11)*y(11)^params(10);
T(2) = y(9)^(1-params(10));
T(3) = y(20)^params(3);
T(4) = y(16)*T(3);
T(5) = y(1)^(1-params(3));
T(6) = y(19)/y(20);
T(7) = T(6)^(1/params(5));
T(8) = y(21)+T(7)*(1-params(4)+params(6))/params(7)+T(6)/(params(5)-1);
T(9) = params(7)/(1-1/params(5));
T(10) = params(6)+T(9)*T(6)^(1-1/params(5));
end
