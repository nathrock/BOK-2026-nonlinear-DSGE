function g1 = dynamic_g1(T, y, x, params, steady_state, it_, T_flag)
% function g1 = dynamic_g1(T, y, x, params, steady_state, it_, T_flag)
%
% File created by Dynare Preprocessor from .mod file
%
% Inputs:
%   T             [#temp variables by 1]     double   vector of temporary terms to be filled by function
%   y             [#dynamic variables by 1]  double   vector of endogenous variables in the order stored
%                                                     in M_.lead_lag_incidence; see the Manual
%   x             [nperiods by M_.exo_nbr]   double   matrix of exogenous variables (in declaration order)
%                                                     for all simulation periods
%   steady_state  [M_.endo_nbr by 1]         double   vector of steady state values
%   params        [M_.param_nbr by 1]        double   vector of parameter values in declaration order
%   it_           scalar                     double   time period for exogenous variables for which
%                                                     to evaluate the model
%   T_flag        boolean                    boolean  flag saying whether or not to calculate temporary terms
%
% Output:
%   g1
%

if T_flag
    T = BGG_1999_flexprice.dynamic_g1_tt(T, y, x, params, steady_state, it_);
end
g1 = zeros(35, 50);
g1(1,8)=(-1)/(y(8)*y(8));
g1(1,43)=(-((-(params(1)*y(18)))/(y(43)*y(43))));
g1(1,18)=(-(params(1)/y(43)));
g1(2,8)=(-(params(6)/(1-y(10))));
g1(2,10)=(-(y(8)*params(6)/((1-y(10))*(1-y(10)))));
g1(2,11)=1;
g1(3,10)=(-(T(2)*T(13)));
g1(3,13)=1;
g1(3,1)=(-(T(3)*T(15)));
g1(3,29)=(-(T(1)*T(3)));
g1(4,10)=(-((-(y(13)*params(5)))/(y(10)*y(10))));
g1(4,11)=1;
g1(4,13)=(-(params(5)/y(10)));
g1(5,12)=1;
g1(5,13)=(-params(4));
g1(6,1)=(-(1-params(2)));
g1(6,14)=1;
g1(6,17)=(-1);
g1(7,1)=(-(T(5)+y(1)*T(18)));
g1(7,17)=(-(y(1)*T(21)));
g1(7,32)=1;
g1(8,1)=(-(params(7)*T(16)));
g1(8,16)=1;
g1(8,17)=(-(params(7)*T(20)));
g1(9,1)=(-(T(4)*T(16)*T(19)));
g1(9,17)=(-(T(4)*T(19)*T(20)));
g1(9,33)=1;
g1(10,13)=(-(params(3)/y(1)/y(2)));
g1(10,1)=(-((-(y(13)*params(3)))/(y(1)*y(1))/y(2)));
g1(10,15)=1;
g1(10,2)=(-((-(y(33)+y(13)*params(3)/y(1)+(1-params(2))*y(16)))/(y(2)*y(2))));
g1(10,16)=(-((1-params(2))/y(2)));
g1(10,33)=(-(1/y(2)));
g1(11,19)=(-(T(22)*T(24)));
g1(11,20)=1;
g1(11,6)=(-(T(24)*T(27)));
g1(12,19)=(-(T(22)*T(26)));
g1(12,21)=1;
g1(12,6)=(-(T(26)*(T(27)-1)));
g1(13,19)=(-(1-y(20)));
g1(13,20)=y(19);
g1(13,21)=(-1);
g1(13,22)=1;
g1(14,20)=1;
g1(14,23)=1;
g1(15,19)=(-(T(12)*T(7)*(-T(22))/y(6)));
g1(15,24)=1;
g1(15,6)=(-((y(6)*T(12)*T(7)*(-T(27))-T(12))/(y(6)*y(6))));
g1(16,23)=(-((y(23)-y(24)*params(9)-y(23))/((y(23)-y(24)*params(9))*(y(23)-y(24)*params(9)))));
g1(16,24)=(-((-(y(23)*(-params(9))))/((y(23)-y(24)*params(9))*(y(23)-y(24)*params(9)))));
g1(16,25)=1;
g1(17,1)=(-y(2));
g1(17,2)=(-y(1));
g1(17,4)=1;
g1(17,27)=1;
g1(18,1)=y(2)*y(15)*(y(22)-y(21)*params(9));
g1(18,15)=y(1)*y(2)*(y(22)-y(21)*params(9));
g1(18,2)=y(1)*y(15)*(y(22)-y(21)*params(9));
g1(18,3)=(-y(27));
g1(18,21)=y(1)*y(2)*y(15)*(-params(9));
g1(18,22)=y(1)*y(15)*y(2);
g1(18,27)=(-y(3));
g1(19,44)=(-((1-y(46))/y(18)+y(47)*(y(46)-params(9)*y(45))/y(18)));
g1(19,18)=(-((-((1-y(46))*y(44)))/(y(18)*y(18))+y(47)*(-(y(44)*(y(46)-params(9)*y(45))))/(y(18)*y(18))));
g1(19,45)=(-(y(47)*y(44)*(-params(9))/y(18)));
g1(19,46)=(-((-y(44))/y(18)+y(47)*y(44)/y(18)));
g1(19,47)=(-(y(44)*(y(46)-params(9)*y(45))/y(18)-1));
g1(20,1)=(-(y(2)*y(15)*y(21)*params(9)));
g1(20,15)=(-(y(1)*y(2)*y(21)*params(9)));
g1(20,2)=(-(y(1)*y(15)*y(21)*params(9)));
g1(20,21)=(-(y(1)*y(2)*y(15)*params(9)));
g1(20,34)=1;
g1(21,1)=(-(y(15)*y(2)));
g1(21,15)=(-(y(1)*y(2)));
g1(21,2)=(-(y(1)*y(15)));
g1(21,3)=y(27);
g1(21,27)=y(3);
g1(21,28)=1;
g1(21,34)=1;
g1(22,12)=(-1);
g1(22,26)=1;
g1(22,28)=(-params(8));
g1(23,9)=1;
g1(23,28)=(-(1-params(8)));
g1(24,8)=(-1);
g1(24,9)=(-1);
g1(24,13)=1;
g1(24,17)=(-1);
g1(24,31)=(-1);
g1(24,32)=(-1);
g1(24,34)=(-1);
g1(25,5)=(-(params(11)*1/y(5)));
g1(25,29)=1/y(29);
g1(25,48)=(-1);
g1(26,6)=(-(params(12)*T(28)/T(9)));
g1(26,30)=T(28)/T(8);
g1(26,49)=(-1);
g1(27,7)=(-(params(13)*T(29)/T(11)));
g1(27,31)=T(29)/T(10);
g1(27,50)=(-1);
g1(28,1)=(-(y(2)*y(15)*y(19)/y(27)));
g1(28,15)=(-(y(1)*y(2)*y(19)/y(27)));
g1(28,2)=(-(y(1)*y(15)*y(19)/y(27)));
g1(28,19)=(-(y(1)*y(15)*y(2)/y(27)));
g1(28,27)=(-((-(y(1)*y(2)*y(15)*y(19)))/(y(27)*y(27))));
g1(28,36)=1;
g1(29,3)=1;
g1(29,36)=(-1);
g1(29,37)=1;
g1(30,27)=(-((-y(34))/(y(27)*y(27))));
g1(30,34)=(-(1/y(27)));
g1(30,40)=1;
g1(31,35)=1;
g1(31,40)=(-1);
g1(32,44)=(-1);
g1(32,18)=1;
g1(32,38)=1;
g1(33,44)=(-(1/y(18)));
g1(33,18)=(-((-y(44))/(y(18)*y(18))));
g1(33,39)=1;
g1(34,20)=(-(4*(1-y(20))^3));
g1(34,41)=1;
g1(35,1)=(-((-(y(2)*y(27)))/(y(1)*y(2)*y(1)*y(2))));
g1(35,2)=(-((-(y(1)*y(27)))/(y(1)*y(2)*y(1)*y(2))));
g1(35,27)=(-(1/(y(1)*y(2))));
g1(35,42)=1;

end
