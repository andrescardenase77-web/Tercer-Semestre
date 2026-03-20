function [x] = GaussJordan(A,b)
%[x] = GaussJordan([1 3 5 -2; 2 -2 4 1; 2 3 -4 5; 4 3 -2 1],[2 1 -3 -2]');
%[x] = GaussJordan([5 -2 1 -1; 0.5 -3 -0.25 1; 0.75 0.25 -3.25 -1.5; 1 -1.5
%0.75 -5],[2 -4 -3 1]');
[n,n]=size(A);
Ab=[A b]; %Matriz ampliada entre A y b
for k=1:n-1
    [p,q]=max(abs(Ab(k:n,k))); %numero maximo entre las columnas, osea el elemento pivot
    %p=valor pivot, q=ubicacion del pivot
    m=k+q-1; % real ubicacion del elemento pivot
    Ab=cambiofilas(Ab,k,m); %SE REALIZA EL PIVOTEO
    for j=k+1:n %Gauss
        Ab=combinacionfilas(Ab,k,j,-Ab(j,k) / Ab(k,k));
    end
end
%continuamos con Gauss Jordan teniendo en Ab la m.t. superior
for k=n:-1:2 %fila pivote
    for j=k-1:-1:1 %fila para hacer ceros
        Ab=combinacionfilas(Ab,k,j,-Ab(j,k) / Ab(k,k));
    end
end
%ahora Ab es una m.t.sup y m.t.inf, pero aun no tiene unos en la diagonal
for k=1:n
    Ab(k,:)=Ab(k,:)/Ab(k,k);
end
Ab; %ahora Ab es la matriz escalonada reducida por filas (con unos en la diagonal)
x=matrizTrianSup(Ab(:,1:n),Ab(:,n+1));
%puedes utilizar el mismo codigo pues sigue siendo una m.t.superior
rats(x)
end