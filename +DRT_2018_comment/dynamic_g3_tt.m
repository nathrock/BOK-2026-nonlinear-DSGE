function [T_order, T] = dynamic_g3_tt(y, x, params, steady_state, T_order, T)
if T_order >= 3
    return
end
[T_order, T] = DRT_2018_comment.dynamic_g2_tt(y, x, params, steady_state, T_order, T);
T_order = 3;
if size(T, 1) < 168
    T = [T; NaN(168 - size(T, 1), 1)];
end
T(151) = getPowerDeriv(y(48)*y(10),params(1),3);
T(152) = getPowerDeriv(y(54)*y(39),1-params(1),3);
T(153) = getPowerDeriv(params(24)*(1-y(28)*params(2))*T(8)+y(28)*params(2)*T(10),T(11),3);
T(154) = T(87)*params(24)*(1-y(28)*params(2))*(T(72)*T(72)*T(91)+T(52)*T(95))+params(24)*(1-y(28)*params(2))*T(52)*T(72)*params(24)*(1-y(28)*params(2))*T(52)*T(72)*T(153);
T(155) = T(5)*getPowerDeriv(y(29),params(6),3);
T(156) = getPowerDeriv(T(6),T(7),3);
T(157) = T(4)*(-(getPowerDeriv(1-y(39),1-params(6),3)));
T(158) = (-((y(38)*y(38)*y(38)*y(38)*(-(2*(-((y(53)+params(15))*params(1)))))-(-((-((y(53)+params(15))*params(1)))*(y(38)+y(38))))*(y(38)*y(38)*(y(38)+y(38))+y(38)*y(38)*(y(38)+y(38))))/(y(38)*y(38)*y(38)*y(38)*y(38)*y(38)*y(38)*y(38))));
T(159) = (y(10)*y(10)*y(10)*y(10)*(-(2*(-y(36))))-(-((-y(36))*(y(10)+y(10))))*(y(10)*y(10)*(y(10)+y(10))+y(10)*y(10)*(y(10)+y(10))))/(y(10)*y(10)*y(10)*y(10)*y(10)*y(10)*y(10)*y(10));
T(160) = params(2)*(-((-params(2))*(-params(2))))/((1-params(2)*y(1))*(1-params(2)*y(1)));
T(161) = getPowerDeriv(T(18),T(7),3);
T(162) = T(108)*T(95)/T(17)+T(73)*T(73)*T(161);
T(163) = getPowerDeriv(T(22),1-T(9),3);
T(164) = T(81)*T(140);
T(165) = (y(37)+y(37))/(y(37)*y(37)*y(37)*y(37));
T(166) = (y(37)*y(37)*y(37)*y(37)*(-(2*(-y(63))))-(-((-y(63))*(y(37)+y(37))))*(y(37)*y(37)*(y(37)+y(37))+y(37)*y(37)*(y(37)+y(37))))/(y(37)*y(37)*y(37)*y(37)*y(37)*y(37)*y(37)*y(37));
T(167) = (-((-(2*2*y(40)))/(T(35)*T(35))));
T(168) = (-((T(35)*T(35)*(-(2*2*(y(57)+y(67))))-(-(2*(y(57)+y(67))*2*y(40)))*(T(35)*2*y(40)+T(35)*2*y(40)))/(T(35)*T(35)*T(35)*T(35))));
end
