function [T_order, T] = dynamic_resid_tt(y, x, params, steady_state, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 12
    T = [T; NaN(12 - size(T, 1), 1)];
end
T(1) = params(11)*y(32)^params(10);
T(2) = y(30)^(1-params(10));
T(3) = y(20)^params(3);
T(4) = y(37)*T(3);
T(5) = y(22)^(1-params(3));
T(6) = y(7)/y(28);
T(7) = y(40)/y(20);
T(8) = 1/params(5);
T(9) = y(61)/y(41);
T(10) = y(63)+T(9)^T(8)*(1-params(4)+params(6))/params(7)+T(9)/(params(5)-1);
T(11) = params(7)/(1-T(8));
T(12) = params(6)+T(11)*T(7)^(1-T(8));
end
