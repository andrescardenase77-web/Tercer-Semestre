function [valores] = valPropios(M)
%valores=valPropios([1 2 ; 2 1])
syms x;
[p,q]=size(M);
if p~=q
    display('No es una matriz cuadrada')
    return
end
I=eye(p);
A=M-x*I;
polinomio=det(A);
valores=solve(polinomio==0,x);
valores=double(valores);
valores=sort(valores);
end