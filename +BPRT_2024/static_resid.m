function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(10, 1);
end
[T_order, T] = BPRT_2024.static_resid_tt(y, x, params, T_order, T);
residual = NaN(21, 1);
    residual(1) = (y(9)) - (y(17)^2);
residual(2) = y(18);
    residual(3) = (y(1)) - (y(1)*(1-params(8))+y(4));
    residual(4) = (y(10)) - (1-y(1));
    residual(5) = (y(11)) - (y(10)+y(1)*params(8)*params(9));
    residual(6) = (y(2)) - (y(9)/y(11));
    residual(7) = (y(3)) - (T(1)*T(2));
    residual(8) = (y(4)) - (y(3));
    residual(9) = (y(6)) - (y(4)/y(9));
    residual(10) = (y(5)) - (y(4)/y(11));
    residual(11) = (y(12)) - (params(12)*(y(13)+y(2)*params(14)*(1-params(8)*params(9))*y(14))+(1-params(12))*params(13));
    residual(12) = (params(14)/y(6)) - (y(13)-y(12)+params(14)*(1-params(8))*y(14)/y(6));
    residual(13) = (y(8)) - (T(4)*T(5));
    residual(14) = (y(7)+y(19)+y(9)*params(14)) - (y(8));
    residual(15) = (y(14)) - (params(1));
    residual(16) = (T(7)/params(7)) - (y(14)*T(8));
    residual(17) = (y(20)) - (y(20)*(1-params(4))+y(20)*T(10));
    residual(18) = (y(21)) - (y(8)*params(3)/y(20));
    residual(19) = (y(13)) - (y(8)*(1-params(3))/y(1));
    residual(20) = (log(y(16))) - ((1-params(21))*log(params(16))+log(y(16))*params(21)+y(15)*x(1));
    residual(21) = (log(y(15))) - ((1-params(22))*log(params(20))+log(y(15))*params(22)+params(23)*x(2));
end
