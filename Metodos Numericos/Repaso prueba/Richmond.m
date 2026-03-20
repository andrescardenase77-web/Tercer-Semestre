%Elaborado por: Andrés Cárdenas
function [raiz n t] = Richmond(x0,fx,gx,hx)
%[raiz n t] = Richmond(1,'eps(-x)+cos(2*x)+0.5','-eps(-x)-2*sin(2*x)','eps(-x)-4*cos(2*x)')
f=str2func(['@ (x)' fx]);
g=str2func(['@ (x)' gx]);
h=str2func(['@ (x)' hx]);
x(1)=x0;
tic
x(2)=x(1)-(2*f(x(1))*g(x(1))) / (2*(g(x(1)))^2-f(x(1))*h(x(1)));
n=1
while abs(x(n+1)-x(n)) > sqrt(eps)
    n=n+1;
    x(n+1)=x(n)-(2*f(x(n))*g(x(n))) / (2*(g(x(n)))^2-f(x(n))*h(x(n)));
end
t=toc;
raiz=x(n+1);
raiz=num2str(raiz,'%.8f');
end