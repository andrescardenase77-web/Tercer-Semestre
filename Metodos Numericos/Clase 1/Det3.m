function [D3]=Det3(A)
%[D3]=Det3([2 1 4 ; 3 -2 1; 1 5 0])
D3=-A(1,2)*Det2(A(2:3,[1 3]))+A(2,2)*Det2(A([1;3],[1 3]))-A(3,2)*Det2(A(1:2,[1 3]));
%aqui estas usando el metodo de cofactores para resolver 
end