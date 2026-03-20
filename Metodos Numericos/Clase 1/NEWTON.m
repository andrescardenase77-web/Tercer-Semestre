function [raiz n t]=NEWTON(x0,fx,gx)
%[raiz n t]=NEWTON(1,'x^3+4*x^2+12*x-30','3*x^2+8*x+12')
f=str2func(['@(x)' fx]); %f=inline(fx);
g=str2func(['@(x)' gx]); %g=inline(gx);
x(1)=x0; %x0=1 si pones x(0) sale ERROR
tic %aqui empieza a contar el tiempo
x(2)=x(1)-f(x(1))/g(x(1)); %x_2 = x_1 - f(x_1) / g(x_1);
n=1;
while n<4%abs(x(n+1)-x(n)) > sqrt(eps)
    n=n+1;
    if g(x(n))==0
        display('El metodo no puede aplicarse')
        return
    end
    x(n+1)=x(n)-f(x(n)) / g(x(n));
end
raiz=x(n+1);
t=toc; %aqui termina de contar el tiempo y lo guarda en t
formatSpec='%.8f';
raiz=num2str(raiz,formatSpec);
%ahora grafiquemos la funcion
x=1:0.01:2;
y1=x.^3+4*x.^2+12*x-30;
plot(x,y1)
grid on
end