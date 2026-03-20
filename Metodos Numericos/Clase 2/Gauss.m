function [x] = Gauss(A, b)
%[x] = Gauss([1 3 5 -2; 2 -2 4 1; 2 3 -4 5; 4 3 -2 1],[2 1 -3 -2]');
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
Ab; %Ahora en Ab esta guardada la matriz triangular superior
x=matrizTrianSup(Ab(:,1:n),Ab(:,n+1)); %recuerda que matrizTrianSup resuelve un sistema de ecuaciones si le mandas la m.t.superior
rats(x); %el rats transforma a fracciones los valores, los racionaliza vaya
end
