function [T_order, T] = dynamic_g1_tt(y, x, params, steady_state, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = DRT_2018_disaster.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
T_order = 1;
if size(T, 1) < 79
    T = [T; NaN(79 - size(T, 1), 1)];
end
T(35) = (-y(28))/(y(1)*y(1));
T(36) = T(4)*T(5)*T(35);
T(37) = T(36)/T(16);
T(38) = getPowerDeriv(T(17),T(6),1);
T(39) = getPowerDeriv(y(28)*T(4)*T(5),T(6),1);
T(40) = params(24)*T(4)*T(5)*T(39);
T(41) = getPowerDeriv(T(8),T(9),1);
T(42) = 1/y(1);
T(43) = T(4)*T(5)*T(42);
T(44) = T(43)/T(16);
T(45) = getPowerDeriv(y(2),params(6),1);
T(46) = T(15)*T(45);
T(47) = T(16)*T(16);
T(48) = (-(T(13)*T(46)))/T(47);
T(49) = 1/y(29);
T(50) = getPowerDeriv(y(29),params(6),1);
T(51) = params(24)*T(39)*T(5)*y(28)*T(50);
T(52) = T(12)*T(5)*T(50)/T(16);
T(53) = (-y(2))/(y(29)*y(29));
T(54) = (-(1/y(40)));
T(55) = (-T(20))/(y(8)*y(8));
T(56) = getPowerDeriv(T(21),1-T(7),1);
T(57) = T(55)*T(56);
T(58) = params(2)*getPowerDeriv(y(35),T(7),1);
T(59) = 1/y(10);
T(60) = 2*(y(36)/y(10)-params(3));
T(61) = 1/y(37);
T(62) = getPowerDeriv(y(48)*y(10),params(1),1);
T(63) = (-y(36))/(y(10)*y(10));
T(64) = (-y(63))/(y(37)*y(37));
T(65) = (-(getPowerDeriv(1-y(12),1-params(6),1)));
T(66) = T(14)*T(65);
T(67) = (-(T(13)*T(66)))/T(47);
T(68) = getPowerDeriv(y(54)*y(39),1-params(1),1);
T(69) = (-(getPowerDeriv(1-y(39),1-params(6),1)));
T(70) = T(12)*T(4)*T(69)/T(16);
T(71) = 1/params(38);
T(72) = getPowerDeriv(y(68),(-1),1);
T(73) = getPowerDeriv(y(50),1-params(9),1);
T(74) = T(73)/y(8);
T(75) = T(56)*T(74);
T(76) = (-y(53))/(y(26)*y(26));
T(77) = 1/y(26);
T(78) = (-y(80))/(y(53)*y(53));
T(79) = 1/y(53);
end
