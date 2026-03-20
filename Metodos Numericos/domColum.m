%Elaborado por Andres Cardenas
function domColum(A)
%domColum([4 1 1; 1 4 1; 1 1 4])
[n,n]=size(A);
for k=1:n
    suma=0;
    elemento=0;
    for j=1:n
        if(j~=k)
            suma=suma+abs(A(j,k));
        end
    end
    elemento = abs(A(k,k));
    if(elemento<=suma)
        display('No es dominante por columnas');
        return;
    end
end
display('Es dominante por columnas');
end