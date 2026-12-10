function [y, T] = dynamic_1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(26)=params(13)*y(5)+exp(params(17))*x(1);
  y(23)=(1-params(8))*params(7)+params(8)*y(2)+params(9)*x(4);
  y(22)=(1-params(4))*params(3)+params(4)*y(1)+params(5)*x(5);
  T(1)=exp(y(23))*x(2);
  y(25)=params(6)*y(4)+T(1);
  T(2)=exp(y(22))*x(3);
  y(24)=params(2)*y(3)+T(2);
  y(35)=exp(params(1))+y(25)+y(24);
end
