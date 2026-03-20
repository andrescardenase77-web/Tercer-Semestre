function [x]= MInversa(A,b)
%[x] = MInversa([1 3 5 -2; 2 -2 4 1; 2 3 -4 5; 4 3 -2 1],[2 1 -3 -2]');
[n,n]=size(A);
I=eye(n);
AI=[A I]; %matriz ampliada con la identidad
for k=1:n-1
    [p,q]=max(abs(AI(k:n,k))); %numero maximo entre las columnas, osea el elemento pivot
    %p=valor pivot, q=ubicacion del pivot
    m=k+q-1; % real ubicacion del elemento pivot
    AI=cambiofilas(AI,k,m); %SE REALIZA EL PIVOTEO
    for j=k+1:n %Gauss
        AI=combinacionfilas(AI,k,j,-AI(j,k) / AI(k,k));
    end
end
%continuamos haciendo la matriz identidad en la izquierda
for k=n:-1:2 %fila pivote
    for j=k-1:-1:1 %fila para hacer ceros
        AI=combinacionfilas(AI,k,j,-AI(j,k) / AI(k,k));
    end
end
for k=1:n
    AI(k,1:2*n)=AI(k,1:2*n)/AI(k,k);
AI; %ahora AI es la matriz que contiene la identidad (unos en la diagonal) y a su derecha la inversa
Inv=AI(:,n+1:2*n); %sacamos la matriz inversa
x=Inv*b;
rats(x);
end
