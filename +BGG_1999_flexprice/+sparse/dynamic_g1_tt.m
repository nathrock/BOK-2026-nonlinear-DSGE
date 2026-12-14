function [T_order, T] = dynamic_g1_tt(y, x, params, steady_state, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = BGG_1999_flexprice.sparse.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
T_order = 1;
if size(T, 1) < 29
    T = [T; NaN(29 - size(T, 1), 1)];
end
T(13) = getPowerDeriv(y(38),params(5),1);
T(14) = getPowerDeriv(y(7),params(3),1);
T(15) = y(57)*T(14);
T(16) = (-y(45))/(y(7)*y(7));
T(17) = 2*(y(45)/y(7)-params(2));
T(18) = T(4)*T(16)*T(17);
T(19) = 2*y(45)/y(7);
T(20) = 1/y(7);
T(21) = T(4)*T(17)*T(20);
T(22) = 1/y(47)/y(23);
T(23) = exp((-(T(7)*T(7)))/2);
T(24) = T(23)/2.506628274631;
T(25) = exp((-((T(7)-y(23))*(T(7)-y(23))))/2);
T(26) = T(25)/2.506628274631;
T(27) = (y(23)*y(23)-T(6))/(y(23)*y(23));
T(28) = 1/params(10);
T(29) = 1/params(18);
end
