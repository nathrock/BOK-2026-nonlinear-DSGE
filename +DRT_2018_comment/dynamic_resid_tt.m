function [T_order, T] = dynamic_resid_tt(y, x, params, steady_state, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 35
    T = [T; NaN(35 - size(T, 1), 1)];
end
T(1) = params(23)*(y(54)*y(39))^(1-params(1));
T(2) = (y(48)*y(10))^params(1);
T(3) = (1-params(6))/params(6);
T(4) = y(29)^params(6);
T(5) = (1-y(39))^(1-params(6));
T(6) = T(4)*T(5);
T(7) = (1-params(9))/params(12);
T(8) = T(6)^T(7);
T(9) = 1/params(12);
T(10) = y(35)^T(9);
T(11) = params(12)/(1-params(9));
T(12) = params(8)/2;
T(13) = 1-y(31)-T(12)*(y(36)/y(10)-params(3))^2;
T(14) = params(2)*y(1)*(1-y(28)*params(2))/(1-params(2)*y(1));
T(15) = y(2)^params(6);
T(16) = (1-y(12))^(1-params(6));
T(17) = T(15)*T(16);
T(18) = T(6)/T(17);
T(19) = T(18)^T(7);
T(20) = y(2)/y(29);
T(21) = y(50)^(1-params(9));
T(22) = T(21)/y(8);
T(23) = T(22)^(1-T(9));
T(24) = y(68)^(-1);
T(25) = y(41)/params(38);
T(26) = y(53)/y(26);
T(27) = params(7)/2*(T(25)-1)^2;
T(28) = y(63)/y(37);
T(29) = 1-y(58)-T(12)*(T(28)-params(3))^2+T(28)*params(8)*(T(28)-params(3));
T(30) = y(74)*(y(75)*y(73)+y(70)*T(29));
T(31) = y(68)/params(38);
T(32) = y(80)/y(53);
T(33) = y(74)*params(7)*(T(31)-1)*T(32);
T(34) = (y(57)+y(67))^2;
T(35) = y(40)^2;
end
