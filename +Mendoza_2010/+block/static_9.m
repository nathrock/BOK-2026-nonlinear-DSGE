function [y, T] = static_9(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(10)=y(11)-T(5)*y(16);
  y(12)=params(7)*(T(5)*y(16)+y(3)*y(9));
end
