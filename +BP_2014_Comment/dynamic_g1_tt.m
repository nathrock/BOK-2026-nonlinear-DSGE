function [T_order, T] = dynamic_g1_tt(y, x, params, steady_state, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = BP_2014_Comment.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
T_order = 1;
if size(T, 1) < 39
    T = [T; NaN(39 - size(T, 1), 1)];
end
T(15) = T(9)*getPowerDeriv(T(9),1-params(11),1);
T(16) = (-(T(13)*T(15)));
T(17) = exp(y(7))*getPowerDeriv(exp(y(7)),params(11),1);
T(18) = params(14)*exp(y(50))*(-(params(11)*exp(y(53))*exp(y(28))))/(exp(y(28))*exp(y(28)));
T(19) = exp(y(29))/(1+y(35))-exp(y(29))*params(15)*(y(27)-params(18));
T(20) = (-(exp(y(29))*(1-params(11))*exp(y(32))/exp(y(31))));
T(21) = params(14)*exp(y(50))*params(11)*exp(y(53))/exp(y(28));
T(22) = exp(y(30))*getPowerDeriv(exp(y(30)),(-params(12)),1);
T(23) = exp(y(31))*getPowerDeriv(exp(y(31)),params(20),1);
T(24) = exp(y(29))*(-(exp(y(31))*(1-params(11))*exp(y(32))))/(exp(y(31))*exp(y(31)));
T(25) = (-(exp(y(11))*(y(36)+y(15)+y(20))));
T(26) = T(14)*T(14);
T(27) = exp(y(32))*exp(y(32));
T(28) = exp(y(12))*(-exp(y(12)))-exp(y(12))*(T(2)-exp(y(12)));
T(29) = exp(y(12))*exp(y(12));
T(30) = T(28)/T(29);
T(31) = (-(exp(y(12))*params(16)*T(2)))/T(29);
T(32) = (-(T(2)*exp(y(12))))/T(29);
T(33) = T(2)*T(2);
T(34) = (-(T(2)*exp(y(54))))/T(33);
T(35) = params(16)*params(14)*exp(y(55))*T(34)*2*T(6);
T(36) = T(2)*(-T(2))-T(2)*(exp(y(54))-T(2));
T(37) = T(36)/T(33);
T(38) = (-exp(y(29)))/((1+y(35))*(1+y(35)));
T(39) = (-(1/T(14)));
end
