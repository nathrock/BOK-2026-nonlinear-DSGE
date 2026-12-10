function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(35, 1);
end
[T_order, T] = DRT_2018_comment.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(27, 1);
    residual(1) = (y(53)+params(15)) - (T(1)*T(2));
    residual(2) = (y(29)+params(14)*y(37)/y(45)) - (y(39)*y(52)+y(30)+y(10)*params(14));
    residual(3) = (y(52)) - (y(29)*T(3)/(1-y(39)));
    residual(4) = (y(50)) - ((params(24)*(1-y(28)*params(2))*T(8)+y(28)*params(2)*T(10))^T(11));
    residual(5) = (y(35)) - (y(77)^(1-params(9)));
    residual(6) = (y(39)*y(52)) - ((y(53)+params(15))*(1-params(1))/y(38));
    residual(7) = (y(10)*y(48)*y(46)) - ((y(53)+params(15))*params(1)/y(38));
    residual(8) = (y(10)*y(48)*y(43)*y(32)) - ((y(53)+params(15))*params(1)/y(38));
    residual(9) = (y(37)) - (y(36)+y(10)*T(13));
    residual(10) = (y(31)) - (params(3)+params(4)*(y(48)-1)+params(5)/2*(y(48)-1)^2);
    residual(11) = (y(32)) - (params(4)+(y(48)-1)*params(5));
    residual(12) = (y(47)) - (T(14)*T(19)*T(20)*T(23));
    residual(13) = (1) - (y(45)*y(74));
    residual(14) = (1) - (y(74)*y(44)*T(24));
    residual(15) = (1) - (y(74)*(y(57)+y(67))/y(40));
    residual(16) = (log(y(44))) - ((1-params(16))*(log(params(41))+params(17)*log(T(25))+params(18)*log(T(26)))+params(16)*log(y(17)));
    residual(17) = (y(30)) - (y(53)-y(39)*y(52)-y(36)-y(53)*T(27)-params(14)*(y(10)-y(37)/y(45)));
    residual(18) = (1) - (T(30)/y(43));
    residual(19) = (1/y(43)) - (1-params(8)*(y(36)/y(10)-params(3)));
    residual(20) = (T(25)*params(7)*(T(25)-1)) - (1-params(13)+params(13)/y(38)+T(31)*T(33));
    residual(21) = (y(42)) - (y(53)*(y(38)-1)-params(15));
    residual(22) = (y(33)) - ((y(57)+y(67))/y(40));
    residual(23) = (y(34)) - (T(34)/T(35));
    residual(24) = (y(49)) - (y(34)-y(33)^2);
    residual(25) = (y(28)) - ((1-params(19))*params(25)+y(1)*params(19)+y(24)*x(1));
    residual(26) = (y(51)) - (y(24)*params(20)+(1-params(20))*params(48)+params(21)*x(2));
    residual(27) = (y(54)) - ((1-params(22))*params(52)+params(22)*y(27)+params(49)*x(3));
end
