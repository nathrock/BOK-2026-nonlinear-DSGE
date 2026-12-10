function [T_order, T] = dynamic_g2_tt(y, x, params, steady_state, T_order, T)
if T_order >= 2
    return
end
[T_order, T] = BP_2014_Comment.dynamic_g1_tt(y, x, params, steady_state, T_order, T);
T_order = 2;
if size(T, 1) < 83
    T = [T; NaN(83 - size(T, 1), 1)];
end
T(40) = exp(y(30))*getPowerDeriv(exp(y(30)),(-params(12)),2);
T(41) = exp(y(30))*T(40);
T(42) = T(22)+T(41);
T(43) = (1+y(35))*(1+y(35))*(1+y(35))*(1+y(35));
T(44) = (-((-exp(y(29)))*(1+y(35)+1+y(35))))/T(43);
T(45) = exp(y(28))*exp(y(28))+exp(y(28))*exp(y(28));
T(46) = (-(params(11)*exp(y(53))*exp(y(28))))*T(45);
T(47) = exp(y(28))*exp(y(28))*exp(y(28))*exp(y(28));
T(48) = params(14)*exp(y(50))*((-(params(11)*exp(y(53))*exp(y(28))))*exp(y(28))*exp(y(28))-T(46))/T(47);
T(49) = exp(y(31))*getPowerDeriv(exp(y(31)),params(20),2);
T(50) = exp(y(31))*T(49);
T(51) = T(23)+T(50);
T(52) = exp(y(31))*exp(y(31))+exp(y(31))*exp(y(31));
T(53) = (-(exp(y(31))*(1-params(11))*exp(y(32))))*T(52);
T(54) = exp(y(31))*exp(y(31))*exp(y(31))*exp(y(31));
T(55) = exp(y(29))*((-(exp(y(31))*(1-params(11))*exp(y(32))))*exp(y(31))*exp(y(31))-T(53))/T(54);
T(56) = exp(y(12))*(-exp(y(12)))+exp(y(12))*(-exp(y(12)));
T(57) = T(56)-(exp(y(12))*(-exp(y(12)))+exp(y(12))*(T(2)-exp(y(12))));
T(58) = (T(29)*T(57)-T(28)*(T(29)+T(29)))/(T(29)*T(29));
T(59) = (T(29)*(-(exp(y(12))*params(16)*T(2)))-(-(exp(y(12))*params(16)*T(2)))*(T(29)+T(29)))/(T(29)*T(29));
T(60) = T(33)+T(33);
T(61) = (-(T(2)*exp(y(54))))*T(60);
T(62) = ((-(T(2)*exp(y(54))))*T(33)-T(61))/(T(33)*T(33));
T(63) = params(16)*params(14)*exp(y(55))*(2*T(6)*T(62)+T(34)*2*T(34));
T(64) = T(2)*(-T(2))+T(2)*(-T(2));
T(65) = T(64)-(T(2)*(-T(2))+T(2)*(exp(y(54))-T(2)));
T(66) = (T(33)*T(65)-T(36)*T(60))/(T(33)*T(33));
T(67) = T(6)*T(35)+T(8)*params(16)*params(14)*exp(y(55))*(T(34)*2*T(6)+T(34)*2*T(6))+T(37)*params(16)*params(14)*exp(y(55))*T(6)*2*T(6)+T(7)*T(34);
T(68) = T(6)*params(16)*params(14)*exp(y(55))*T(6)*2*T(6)+T(8)*params(16)*params(14)*exp(y(55))*(T(6)*2*T(6)+T(6)*2*T(6))+T(6)*T(7)+T(6)*params(16)*params(14)*exp(y(55))*T(6)*2*T(6);
T(69) = T(9)*getPowerDeriv(T(9),1-params(11),2);
T(70) = T(9)*T(69);
T(71) = T(15)+T(70);
T(72) = (-(T(13)*T(71)));
T(73) = exp(y(7))*getPowerDeriv(exp(y(7)),params(11),2);
T(74) = exp(y(7))*T(73);
T(75) = T(17)+T(74);
T(76) = (T(29)*(-(T(2)*exp(y(12))))-(-(T(2)*exp(y(12))))*(T(29)+T(29)))/(T(29)*T(29));
T(77) = T(12)+T(2)*(-(T(1)*T(11)*2*(T(11)-1)))+T(2)*(-(T(1)*T(11)*2*(T(11)-1)))+T(2)*(-(T(1)*(T(11)*2*(T(11)-1)+T(11)*2*T(11))));
T(78) = T(25)*T(26)-T(25)*(exp(y(11))*T(14)+exp(y(11))*T(14));
T(79) = (-((-exp(y(11)))/T(26)));
T(80) = exp(y(21))*T(14)+exp(y(21))*T(14);
T(81) = T(26)*(-(exp(y(32))*(y(36)+y(15)+y(20))))-(-(exp(y(32))*(y(36)+y(15)+y(20))))*(exp(y(32))*T(14)+exp(y(32))*T(14));
T(82) = (-((-exp(y(32)))/T(26)));
T(83) = (-((-exp(y(21)))/T(26)));
end
