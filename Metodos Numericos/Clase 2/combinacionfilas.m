%programa que permite sumar dos filas, una de ellas multiplicando por c
function [B] = combinacionfilas(A,i,j,c)
%i es la fila pivote, j la fila que vas a modificar (hacer 0 a un elemento) y c es el
%elemento que multiplicas para hacer el 0
%[B]=combinacionfilas([1 2 3 4; 2 3 4 5; 3 4 5 6; 4 5 6 7 ],2,4,-2)
B=A;
B(j,:)=A(j,:)+c*A(i,:);
end