function [y, T, residual, g1] = static_3(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(1, 1);
  T(3)=log(y(24)/params(18));
  residual(1)=(T(3))-(T(3)*params(13)+x(3));
if nargout > 3
    g1_v = NaN(1, 1);
g1_v(1)=1/params(18)/(y(24)/params(18))-params(13)*1/params(18)/(y(24)/params(18));
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 1, 1);
end
end
