function [M] = MultiplicarMatrices(A,B)
%M=MultiplicarMatrices([1 2 3; 4 5 6],[1 2 3; 4 5 6; 7 8 9])
[p,q]=size(A);
[r,s]=size(B);
if(q~=r)
    display('No se pueden multiplicar estas matrices')
    return
end
M=zeros(p,s);
for fila=1 : p
    for columna=1 :s
        M(fila,columna)=A(fila,:) * B(:,columna);
    end
end
end