function [t] = Traza(A)
% t=Traza([1 2 3; 4 5 6; 7 8 9])
[p,q]=size(A);
if p~=q
    display('No es una matriz cuadrada')
    return
end
t=0;
for i=1:p
    t=t+A(i,i);
end
end