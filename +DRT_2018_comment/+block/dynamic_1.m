function [y, T] = dynamic_1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(51)=y(24)*params(20)+(1-params(20))*params(48)+params(21)*x(2);
  y(54)=(1-params(22))*params(52)+params(22)*y(27)+params(49)*x(3);
  y(28)=(1-params(19))*params(25)+y(1)*params(19)+y(24)*x(1);
end
