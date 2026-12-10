function [y, T] = dynamic_3(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(21)=((y(14)-T(3)*params(2)^(-1))^(1-params(1))-1)/(1-params(1));
  y(24)=1/y(16)*(y(9)-y(22));
  y(23)=1-(T(7)+y(14)+y(17))/y(16);
end
