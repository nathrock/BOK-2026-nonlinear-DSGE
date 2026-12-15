function [T_order, T] = dynamic_resid_tt(y, x, params, steady_state, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 9
    T = [T; NaN(9 - size(T, 1), 1)];
end
T(1) = params(2)*y(64)/y(34);
T(2) = params(9)/2;
T(3) = 1+y(67)-params(3)+params(9)*(y(74)/y(44)-1)+T(2)*(y(74)/y(44)-1)^2;
T(4) = y(31)-params(12)*y(33)^params(8)/params(8);
T(5) = 1+T(2)*(y(44)/y(14)-1);
T(6) = params(11)*exp(y(47))*y(14)^params(1);
T(7) = y(33)^params(6);
T(8) = y(45)/y(38)-y(38)*y(42);
T(9) = y(46)^(1-params(1)-params(6));
end
