function [n] = Norma(A)
% n=Norma([3 4 0])
q=length(A);
suma=0;
for i=1:q
    suma=suma+A(i)^2;
end
n=sqrt(suma);
n=rats(n);
end