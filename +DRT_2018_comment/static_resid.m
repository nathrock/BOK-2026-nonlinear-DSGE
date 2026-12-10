function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(17, 1);
end
[T_order, T] = DRT_2018_comment.static_resid_tt(y, x, params, T_order, T);
residual = NaN(27, 1);
    residual(1) = (y(26)+params(15)) - (T(1)*T(2));
    residual(2) = (y(2)+y(10)*params(14)/y(18)) - (y(10)*params(14)+y(12)*y(25)+y(3));
    residual(3) = (y(25)) - (y(2)*(1-params(6))/params(6)/(1-y(12)));
    residual(4) = (y(23)) - ((params(24)*(1-y(1)*params(2))*T(6)+y(1)*params(2)*T(7))^(params(12)/(1-params(9))));
    residual(5) = (y(8)) - (T(8));
    residual(6) = (y(12)*y(25)) - ((y(26)+params(15))*(1-params(1))/y(11));
    residual(7) = (y(10)*y(21)*y(19)) - ((y(26)+params(15))*params(1)/y(11));
    residual(8) = (y(10)*y(21)*y(16)*y(5)) - ((y(26)+params(15))*params(1)/y(11));
    residual(9) = (y(10)) - (y(9)+y(10)*T(10));
    residual(10) = (y(4)) - (params(3)+params(4)*(y(21)-1)+params(5)/2*(y(21)-1)^2);
    residual(11) = (y(5)) - (params(4)+(y(21)-1)*params(5));
    residual(12) = (y(20)) - (y(1)*params(2)*T(11));
    residual(13) = (1) - (y(18)*y(20));
    residual(14) = (1) - (y(20)*y(17)*T(12));
    residual(15) = (1) - (y(20)*(y(3)+y(13))/y(13));
    residual(16) = (log(y(17))) - ((1-params(16))*(log(params(41))+params(17)*log(T(13)))+log(y(17))*params(16));
    residual(17) = (y(3)) - (y(26)-y(12)*y(25)-y(9)-y(26)*T(14)-params(14)*(y(10)-y(10)/y(18)));
    residual(18) = (1) - (y(20)*(y(21)*y(19)+y(16)*(T(10)+T(9)*T(15)))/y(16));
    residual(19) = (1/y(16)) - (1-T(15));
    residual(20) = (T(13)*params(7)*(T(13)-1)) - (1-params(13)+params(13)/y(11)+T(13)*(T(13)-1)*y(20)*params(7));
    residual(21) = (y(15)) - (y(26)*(y(11)-1)-params(15));
    residual(22) = (y(6)) - ((y(3)+y(13))/y(13));
    residual(23) = (y(7)) - (T(16)/T(17));
    residual(24) = (y(22)) - (y(7)-y(6)^2);
    residual(25) = (y(1)) - ((1-params(19))*params(25)+y(1)*params(19)+y(24)*x(1));
    residual(26) = (y(24)) - (y(24)*params(20)+(1-params(20))*params(48)+params(21)*x(2));
    residual(27) = (y(27)) - ((1-params(22))*params(52)+y(27)*params(22)+params(49)*x(3));
end
