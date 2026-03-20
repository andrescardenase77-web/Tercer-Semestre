%Cálculo de una serie
function [suma] = ejemplo04(x,n)
%[suma] = ejemplo04(2,10)

%OJO es obligatorio poner el comentario para que el inge sepa como probar el
%ejercicio. suma es el resultado y ejemplo04 el nombre del archivo

suma=0;
for k=0:n
    suma=suma +x^k/factorial(k);
end
end %este end es de la funcion
