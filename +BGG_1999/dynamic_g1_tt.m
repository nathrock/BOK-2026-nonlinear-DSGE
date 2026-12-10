function [T_order, T] = dynamic_g1_tt(y, x, params, steady_state, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = BGG_1999.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
T_order = 1;
if size(T, 1) < 31
    T = [T; NaN(31 - size(T, 1), 1)];
end
T(11) = getPowerDeriv(y(18),1-params(4),1);
T(12) = (T(6)*y(7)*params(7)*y(29)*y(6)-y(7)*y(5)*y(7)*params(7)*y(29)*y(6))/(T(6)*T(6));
T(13) = y(7)*y(6)-(y(7)*T(7)+T(6)*T(12));
T(14) = getPowerDeriv(y(5),params(4),1);
T(15) = (y(27)*(1-y(30))+y(29)*(1-params(7)))/y(26);
T(16) = (T(6)*y(5)*params(7)*y(29)*y(6)-y(5)*y(5)*y(7)*params(7)*y(29)*y(6))/(T(6)*T(6));
T(17) = y(6)*y(5)-(y(5)*T(7)+T(6)*T(16));
T(18) = (-(y(22)*(y(27)*(1-y(30))+y(29)*(1-params(7)))))/(y(26)*y(26));
T(19) = y(22)*(1-y(30))/y(26);
T(20) = 1/y(27)/params(8);
T(21) = (y(27)*T(3)*T(2)*(-T(20))-T(3))/(y(27)*y(27))/params(8);
T(22) = (1-y(30)-params(7)*y(27)*T(4))*(1-y(30)-params(7)*y(27)*T(4));
T(23) = (-((1-y(30))*(-(params(7)*T(4)+params(7)*y(27)*T(21)))))/T(22);
T(24) = exp((-((T(2)-params(8))*(T(2)-params(8))))/2)/2.506628274631;
T(25) = exp((-(T(2)*T(2)))/2)/2.506628274631;
T(26) = y(5)*y(7)*params(7)*y(6)/T(6);
T(27) = y(22)*(1-params(7))/y(26);
T(28) = y(22)*(-y(27))/y(26);
T(29) = (1-y(30)-(1-y(30)-params(7)*y(27)*T(4)))/T(22);
T(30) = y(5)*y(7)*params(7)*y(29)*y(6)/(T(6)*T(6));
T(31) = (-(T(6)*T(30)-T(7)));
end
