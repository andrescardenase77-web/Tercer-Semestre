%programa que permite intercambiar 2 filas donde i,j son las filas a
%cambiar
function [B] = cambiofilas(A,i,j)
%[B] = cambiofilas([1 2 3; 4 5 6; 7 8 9],1,2)
B=A; %Matriz temporal
B(i,:)=A(j,:);
B(j,:)=A(i,:);
end