function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(14, 1);
end
[T_order, T] = BP_2014_Comment.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(21, 1);
    residual(1) = (exp(y(30))^(-params(12))) - (exp(y(29)));
    residual(2) = (exp(y(29))/(1+y(35))) - (params(14)*exp(y(50))+exp(y(29))*params(15)*(y(27)-params(18)));
residual(3) = params(14)*((1-params(10))*exp(y(55))+exp(y(50))*params(11)*exp(y(53))/exp(y(28)))-exp(y(34));
    residual(4) = (params(19)*exp(y(31))^params(20)) - (exp(y(29))*(1-params(11))*exp(y(32))/exp(y(31)));
    residual(5) = (T(5)+T(7)*T(8)) - (exp(y(29)));
    residual(6) = (exp(y(32))) - (T(10)*T(13));
    residual(7) = (y(26)) - (params(13)*y(5)+exp(params(17))*x(1));
    residual(8) = (exp(y(28))) - (T(12)+(1-params(10))*exp(y(7)));
    residual(9) = (y(36)) - (exp(y(32))-exp(y(30))-T(2));
    residual(10) = (y(37)) - (y(36)/exp(y(32)));
    residual(11) = (y(38)) - (y(6)-y(27));
    residual(12) = (y(39)) - (y(38)/exp(y(32)));
    residual(13) = (y(40)) - ((y(36)+y(15)+y(20))/T(14));
    residual(14) = (exp(y(32))-exp(y(30))-T(2)) - (y(6)-y(27)/(1+y(35))+params(15)/2*(y(27)-params(18))^2);
    residual(15) = (y(35)) - (exp(params(1))+y(25)+y(24));
    residual(16) = (y(25)) - (params(6)*y(4)+exp(y(23))*x(2));
    residual(17) = (y(23)) - ((1-params(8))*params(7)+params(8)*y(2)+params(9)*x(4));
    residual(18) = (y(24)) - (params(2)*y(3)+exp(y(22))*x(3));
    residual(19) = (y(22)) - ((1-params(4))*params(3)+params(4)*y(1)+params(5)*x(5));
    residual(20) = (y(41)) - (y(15));
    residual(21) = (y(42)) - (y(11));
end
