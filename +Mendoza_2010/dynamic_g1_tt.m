function [T_order, T] = dynamic_g1_tt(y, x, params, steady_state, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = Mendoza_2010.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
T_order = 1;
if size(T, 1) < 26
    T = [T; NaN(26 - size(T, 1), 1)];
end
T(10) = getPowerDeriv(T(4),(-params(4)),1);
T(11) = (-(1/y(40)));
T(12) = (-(params(12)*getPowerDeriv(y(33),params(8),1)/params(8)));
T(13) = getPowerDeriv(y(33),params(6),1);
T(14) = (-(params(2)*y(64)))/(y(34)*y(34));
T(15) = params(2)/y(34);
T(16) = (-y(45))/(y(38)*y(38))-y(42);
T(17) = T(2)*(-y(44))/(y(14)*y(14));
T(18) = params(11)*exp(y(47))*getPowerDeriv(y(14),params(1),1);
T(19) = (-y(74))/(y(44)*y(44));
T(20) = 2*(y(74)/y(44)-1);
T(21) = params(9)*T(19)+T(2)*T(19)*T(20);
T(22) = T(2)*1/y(14);
T(23) = 1/y(44);
T(24) = params(9)*T(23)+T(2)*T(20)*T(23);
T(25) = 1/y(38);
T(26) = getPowerDeriv(y(46),1-params(1)-params(6),1);
end
