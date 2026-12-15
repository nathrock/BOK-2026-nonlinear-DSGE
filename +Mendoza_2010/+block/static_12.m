function [y, T, residual, g1] = static_12(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(2, 1);
  residual(1)=(y(1)+y(2)+y(29)+y(15)/y(8))-(y(15)+y(11)-T(5)*y(16)-(y(8)-1)*y(12));
  residual(2)=(y(29))-(y(1)*params(5));
if nargout > 3
    g1_v = NaN(4, 1);
g1_v(1)=1;
g1_v(2)=(-params(5));
g1_v(3)=1;
g1_v(4)=1;
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 2, 2);
end
end
