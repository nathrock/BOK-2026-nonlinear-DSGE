function [y, T] = static_4(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(8)=((y(1)-T(2)*params(2)^(-1))^(1-params(1))-1)/(1-params(1));
  y(10)=1-(y(1)+y(4))/y(3);
end
