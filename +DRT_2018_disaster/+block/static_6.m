function [y, T] = static_6(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(7)=(y(3)+y(13))^2/y(13)^2;
  y(6)=(y(3)+y(13))/y(13);
  y(22)=y(7)-y(6)^2;
  y(15)=y(26)*(y(11)-1)-params(15);
end
