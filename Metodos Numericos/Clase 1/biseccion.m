%Programa para calcular las raices de una funcion usando el metodo
%de la biseccion conociendo el intervalo y la funcion
function [raiz n t]=biseccion(a,b,fx)
%[raiz n t] = biseccion(1,2,'x^3+4*x^2+12*x-30')

%antes de nada voy a guardar el vector x para no perder el intervalo
%original y poder graficar, lo que es un extra
x=a:0.01:b;

f=str2func(['@(x)' fx]); %f=inline(fx);
if f(a) * f(b) > 0      %regla de Descartes
    display('No hay raiz en el intervalo')
    return
end
tic
n=0;
while abs(a-b) > sqrt(eps) %tolerancia de 10^-8 eps = 10^-16
if f(a) * f(b) < 0
    c=(a+b)/2;
elseif f(c)==0
    break
end
if f(a) * f(c) < 0
    b=c;
else
    a=c;
end
n=n+1;
end
raiz=c;
t=toc;
formatSpec = '%.8f';
raiz=num2str(raiz,formatSpec);
%Grafico
y1=x.^3+4*x.^2+12*x-30;
plot(x,y1)
grid on
end