function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(2, 1);
end
[T_order, T] = BP_2014_Comment.static_resid_tt(y, x, params, T_order, T);
residual = NaN(21, 1);
    residual(1) = (exp(y(9))^(-params(12))) - (exp(y(8)));
    residual(2) = (exp(y(8))/(1+y(14))) - (exp(y(8))*params(14)+exp(y(8))*params(15)*(y(6)-params(18)));
residual(3) = params(14)*((1-params(10))*exp(y(13))+exp(y(8))*params(11)*exp(y(11))/exp(y(7)))-exp(y(13));
    residual(4) = (params(19)*exp(y(10))^params(20)) - (exp(y(8))*exp(y(11))*(1-params(11))/exp(y(10)));
    residual(5) = (exp(y(13))) - (exp(y(8)));
    residual(6) = (exp(y(11))) - (T(1)*T(2));
    residual(7) = (y(5)) - (y(5)*params(13)+exp(params(17))*x(1));
    residual(8) = (exp(y(7))) - (exp(y(12))+(1-params(10))*exp(y(7)));
    residual(9) = (y(15)) - (exp(y(11))-exp(y(9))-exp(y(12)));
    residual(10) = (y(16)) - (y(15)/exp(y(11)));
residual(11) = y(17);
    residual(12) = (y(18)) - (y(17)/exp(y(11)));
    residual(13) = (y(19)) - ((y(15)+y(15)+y(20))/(exp(y(11))+exp(y(11))+exp(y(21))));
    residual(14) = (exp(y(11))-exp(y(9))-exp(y(12))) - (y(6)-y(6)/(1+y(14))+params(15)/2*(y(6)-params(18))^2);
    residual(15) = (y(14)) - (exp(params(1))+y(4)+y(3));
    residual(16) = (y(4)) - (y(4)*params(6)+exp(y(2))*x(2));
    residual(17) = (y(2)) - ((1-params(8))*params(7)+y(2)*params(8)+params(9)*x(4));
    residual(18) = (y(3)) - (y(3)*params(2)+exp(y(1))*x(3));
    residual(19) = (y(1)) - ((1-params(4))*params(3)+y(1)*params(4)+params(5)*x(5));
    residual(20) = (y(20)) - (y(15));
    residual(21) = (y(21)) - (y(11));
end
