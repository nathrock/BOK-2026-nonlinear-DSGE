function [T_order, T] = static_g1_tt(y, x, params, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = DRT_2018_disaster.static_resid_tt(y, x, params, T_order, T);
T_order = 1;
if size(T, 1) < 23
    T = [T; NaN(23 - size(T, 1), 1)];
end
T(15) = getPowerDeriv(y(1)*T(3)*T(4),(1-params(9))/params(12),1);
T(16) = getPowerDeriv(T(5),params(12)/(1-params(9)),1);
T(17) = getPowerDeriv(T(6)/y(8),1-1/params(12),1);
T(18) = params(8)/2*1/y(10)*2*(T(7)-params(3));
T(19) = getPowerDeriv(y(21)*y(10),params(1),1);
T(20) = params(8)/2*2*(T(7)-params(3))*(-y(9))/(y(10)*y(10));
T(21) = getPowerDeriv(y(27)*y(12),1-params(1),1);
T(22) = 1/params(38);
T(23) = getPowerDeriv(y(23),1-params(9),1);
end
