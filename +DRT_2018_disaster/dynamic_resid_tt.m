function [T_order, T] = dynamic_resid_tt(y, x, params, steady_state, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 34
    T = [T; NaN(34 - size(T, 1), 1)];
end
T(1) = params(23)*(y(54)*y(39))^(1-params(1));
T(2) = (y(48)*y(10))^params(1);
T(3) = (1-params(6))/params(6);
T(4) = y(29)^params(6);
T(5) = (1-y(39))^(1-params(6));
T(6) = (1-params(9))/params(12);
T(7) = 1/params(12);
T(8) = params(24)*(y(28)*T(4)*T(5))^T(6)+params(2)*y(35)^T(7);
T(9) = params(12)/(1-params(9));
T(10) = params(8)/2;
T(11) = 1-y(31)-T(10)*(y(36)/y(10)-params(3))^2;
T(12) = y(28)/y(1);
T(13) = T(12)*T(4)*T(5);
T(14) = y(2)^params(6);
T(15) = (1-y(12))^(1-params(6));
T(16) = T(14)*T(15);
T(17) = T(13)/T(16);
T(18) = params(2)*T(17)^T(6);
T(19) = y(2)/y(29);
T(20) = y(50)^(1-params(9));
T(21) = T(20)/y(8);
T(22) = T(21)^(1-T(7));
T(23) = y(68)^(-1);
T(24) = y(41)/params(38);
T(25) = y(53)/y(26);
T(26) = params(7)/2*(T(24)-1)^2;
T(27) = y(63)/y(37);
T(28) = 1-y(58)-T(10)*(T(27)-params(3))^2+T(27)*params(8)*(T(27)-params(3));
T(29) = y(74)*(y(75)*y(73)+y(70)*T(28));
T(30) = y(68)/params(38);
T(31) = y(80)/y(53);
T(32) = y(74)*params(7)*(T(30)-1)*T(31);
T(33) = (y(57)+y(67))^2;
T(34) = y(40)^2;
end
