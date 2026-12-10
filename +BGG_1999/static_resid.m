function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(8, 1);
end
[T_order, T] = BGG_1999.static_resid_tt(y, x, params, T_order, T);
residual = NaN(16, 1);
    residual(1) = (params(1)*y(10)) - (1);
    residual(2) = (y(1)) - (y(3)*y(2)+y(9)-y(10)*y(9)+(1-params(6))*T(2)-params(3));
    residual(3) = (y(3)) - (y(1)/(1-y(2)));
    residual(4) = (y(5)) - (y(8)+y(5)*(1-params(2)));
    residual(5) = (y(7)) - (1+params(5)*(y(8)/y(5)-params(2)));
    residual(6) = (y(4)) - (T(3)*T(4));
    residual(7) = (y(6)) - ((y(7)*(1-params(2))+y(4)*params(4)/y(5))/y(7));
    residual(8) = (y(3)) - (y(4)*(1-params(4))/y(2));
    residual(9) = (y(15)) - (params(3)+params(6)*T(2));
    residual(10) = (0) - (y(5)*y(7)*T(5)/y(15)-(y(7)*y(5)/y(15)-1));
    residual(11) = (0) - (y(6)*(1-(y(13)+y(11)*(1-y(14))))/y(10)+T(8)*(T(5)-1));
    residual(12) = (y(13)) - (normcdf(T(6)-params(8),0,1));
    residual(13) = (y(14)) - (normcdf(T(6),0,1));
    residual(14) = (y(12)) - (y(5)*y(7)*y(6)*params(7)*y(13)/(y(7)*y(5)-y(15)));
    residual(15) = (y(4)+y(16)) - (y(1)+y(8)+(y(7)*y(5)-y(15))*y(12));
    residual(16) = (0) - (y(9)+y(7)*y(5)-y(15));
end
