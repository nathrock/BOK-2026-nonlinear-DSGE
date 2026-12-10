function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(7, 1);
end
[T_order, T] = GI_2015.static_resid_tt(y, x, params, T_order, T);
residual = NaN(16, 1);
    residual(1) = (T(1)) - (T(1)*y(1)*y(7)/y(9));
    residual(2) = (y(6)) - (y(5));
    residual(3) = (y(5)) - (y(2)*T(2));
    residual(4) = (params(6)*y(11)) - ((params(6)-1)*y(12));
    residual(5) = (y(11)) - (y(6)*y(3)/y(2)+y(11)*y(1)*params(2)*T(3));
    residual(6) = (y(12)/y(10)) - (y(3)/y(2)+y(12)*y(1)*params(2)*T(4)/y(10));
residual(7) = y(7)-T(6)*T(7);
    residual(8) = (y(8)) - (y(3)*params(7));
    residual(9) = (1) - (params(2)*T(4)+(1-params(2))*y(10)^(1-params(6)));
    residual(10) = (y(13)) - (y(13)*params(2)*T(3)+(1-params(2))*y(10)^(-params(6)));
    residual(11) = (y(3)) - (y(2)+y(8));
    residual(12) = (y(3)) - (y(4)/y(13));
    residual(13) = (log(y(1))) - ((1-params(5))*log(params(1))+log(y(1))*params(5)+x(1));
    residual(14) = (y(15)) - ((y(7)-params(11))*400);
    residual(15) = (y(14)) - (400*(y(9)-(y(9))));
    residual(16) = (y(16)) - (100*(y(3)/(y(3))-1));
end
