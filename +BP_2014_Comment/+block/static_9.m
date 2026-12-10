function [y, T] = static_9(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(15)=T(5)-T(10)-T(2);
  y(20)=y(15);
  y(21)=y(11);
  T(11)=exp(y(21));
  T(12)=T(5)+T(5)+T(11);
  y(19)=(y(15)+y(15)+y(20))/T(12);
  y(18)=y(17)/T(5);
  y(16)=y(15)/T(5);
end
