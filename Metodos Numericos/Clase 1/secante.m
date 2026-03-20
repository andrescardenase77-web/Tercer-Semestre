function [raiz n t]=secante(x0,x1,fx)
%[raiz n t]=secante(0.6,1,'x^3+4*x^2+12*x-30')
f=str2func(['@(x)' fx]); %f=inline(fx);
x(1)=x0; %x(0) no existe
x(2)=x1;
tic
n=1;
while abs(x(n+1)-x(n)) > sqrt(eps)
    n=n+1;
    x(n+1)=x(n)-(f(x(n))*(x(n)-x(n-1))) / (f(x(n))-f(x(n-1)));
end
raiz=x(n+1);
n=n-1;
t=toc;
formatSpec='%.8f';
raiz=num2str(raiz,formatSpec);
%Grafico
x=1:0.01:2;
y1=x.^3+4*x.^2+12*x-30;
plot(x,y1)
grid on
end