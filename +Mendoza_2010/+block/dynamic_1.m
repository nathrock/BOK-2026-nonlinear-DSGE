function [y, T] = dynamic_1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(47)=params(15)*y(17)+params(18)*x(1)+params(21)*x(3);
  y(48)=params(16)*y(18)+params(19)*x(2);
  y(49)=params(17)*y(19)+x(1)*params(21)+x(3)*params(20);
  T(1)=(1+params(13))*exp(y(49));
  y(38)=T(1);
end
