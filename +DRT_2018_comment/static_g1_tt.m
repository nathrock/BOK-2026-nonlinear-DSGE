function [T_order, T] = static_g1_tt(y, x, params, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = DRT_2018_comment.static_resid_tt(y, x, params, T_order, T);
T_order = 1;
if size(T, 1) < 26
    T = [T; NaN(26 - size(T, 1), 1)];
end
T(18) = getPowerDeriv(params(24)*(1-y(1)*params(2))*T(6)+y(1)*params(2)*T(7),params(12)/(1-params(9)),1);
T(19) = getPowerDeriv(T(5),(1-params(9))/params(12),1);
T(20) = getPowerDeriv(T(8)/y(8),1-1/params(12),1);
T(21) = params(8)/2*1/y(10)*2*(T(9)-params(3));
T(22) = getPowerDeriv(y(21)*y(10),params(1),1);
T(23) = params(8)/2*2*(T(9)-params(3))*(-y(9))/(y(10)*y(10));
T(24) = getPowerDeriv(y(27)*y(12),1-params(1),1);
T(25) = 1/params(38);
T(26) = getPowerDeriv(y(23),1-params(9),1);
end
