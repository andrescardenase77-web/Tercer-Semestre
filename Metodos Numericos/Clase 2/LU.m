function [x L U y A P] = LU(A,b)
%[x] = LU([1 3 5 -2; 2 -2 4 1; 2 3 -4 5; 4 3 -2 1],[2 1 -3 -2]')
%[x L U y A P] = LU([10 2 1 1; 3 20 2 3; 2 3 10 2; 1 2 3 10],[17 -18 25 -20]')
%[x L U y A P] = LU([5 -2 1 -1; 0.5 -3 -0.25 1; 0.75 0.25 -3.25 -1.5; 1 -1.5 0.75 -5],[2 -4 -3 1]')
[n,n]=size(A);
P=eye(n); %se crea la matriz identidad para hacer la de permjutacion P
L=zeros(n); %se crea una matriz de ceros para luego la trian inferior
for k=1:n-1
    [p,q]=max(abs(A(k:n,k)));
    m=k+q-1;
    A=cambiofilas(A,k,m);
    P=cambiofilas(P,k,m);
    L=cambiofilas(L,k,m);
    for j=k+1:n
        L(j,k)=A(j,k)/A(k,k); %se crea la matriz L con coeficientes de A
        A=combinacionfilas(A,k,j,-A(j,k)/A(k,k));
    end
    rats(A)
end
for j=1:n
    L(j,j)=1; %se termina de formar la matriz L con unos en la diagonal
end
U=A;
y1=P*b; %resultado parcial para obtener los resultados de y
y=L\y1; %se obtienen los valores de y por Gauss
x=U\y; %se obtiene la respuesta del sistema
x=rats(x);
end


