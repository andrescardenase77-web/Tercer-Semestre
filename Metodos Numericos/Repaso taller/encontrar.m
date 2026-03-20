function [T] = encontrar(n)
%T=encontrar(80)
F(1)=1;
for k=2:n
    F(k)=(0.5*F(k-1))+1;
end
T=F(n);
end