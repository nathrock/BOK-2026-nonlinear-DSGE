function T = dynamic_resid_tt(T, y, x, params, steady_state, it_)
% function T = dynamic_resid_tt(T, y, x, params, steady_state, it_)
%
% File created by Dynare Preprocessor from .mod file
%
% Inputs:
%   T             [#temp variables by 1]     double  vector of temporary terms to be filled by function
%   y             [#dynamic variables by 1]  double  vector of endogenous variables in the order stored
%                                                    in M_.lead_lag_incidence; see the Manual
%   x             [nperiods by M_.exo_nbr]   double  matrix of exogenous variables (in declaration order)
%                                                    for all simulation periods
%   steady_state  [M_.endo_nbr by 1]         double  vector of steady state values
%   params        [M_.param_nbr by 1]        double  vector of parameter values in declaration order
%   it_           scalar                     double  time period for exogenous variables for which
%                                                    to evaluate the model
%
% Output:
%   T           [#temp variables by 1]       double  vector of temporary terms
%

assert(length(T) >= 12);

T(1) = y(1)^params(3);
T(2) = y(29)*T(1);
T(3) = y(10)^params(5);
T(4) = params(7)/2;
T(5) = T(4)*(y(17)/y(1)-params(2))^2;
T(6) = log(y(19))+y(6)^2/2;
T(7) = T(6)/y(6);
T(8) = y(30)/params(10);
T(9) = y(6)/params(10);
T(10) = y(31)/params(18);
T(11) = y(7)/params(18);
T(12) = normpdf(T(7),0,1);

end
