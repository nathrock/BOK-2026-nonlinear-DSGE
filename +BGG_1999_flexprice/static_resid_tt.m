function T = static_resid_tt(T, y, x, params)
% function T = static_resid_tt(T, y, x, params)
%
% File created by Dynare Preprocessor from .mod file
%
% Inputs:
%   T         [#temp variables by 1]  double   vector of temporary terms to be filled by function
%   y         [M_.endo_nbr by 1]      double   vector of endogenous variables in declaration order
%   x         [M_.exo_nbr by 1]       double   vector of exogenous variables in declaration order
%   params    [M_.param_nbr by 1]     double   vector of parameter values in declaration order
%
% Output:
%   T         [#temp variables by 1]  double   vector of temporary terms
%

assert(length(T) >= 8);

T(1) = log(y(12))+y(23)^2/2;
T(2) = T(1)/y(23);
T(3) = y(7)^params(3);
T(4) = y(22)*T(3);
T(5) = y(3)^params(5);
T(6) = params(7)/2;
T(7) = T(6)*(y(10)/y(7)-params(2))^2;
T(8) = normpdf(T(2),0,1);

end
