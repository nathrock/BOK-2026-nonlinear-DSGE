function [y, T] = static_3(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(16)=100*(y(3)/(y(3))-1);
  y(14)=400*(y(9)-(y(9)));
  y(15)=(y(7)-params(11))*400;
end
