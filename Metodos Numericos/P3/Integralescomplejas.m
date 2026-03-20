function Integralescomplejas(a,b,fx,n)
%Integralescomplejas(0.5,1.5,'exp(x.^2-1)./x',9)
format long
M=n-1;
f = str2func(['@(x)' fx]);  
h = (b-a)/M;  
d = 0;  
c = 0;  
e = 0;  

% Trapecio  
T = h*(f(a) + f(b))/2;  % (f0 + f6)*h/2  

for i = 1:M-1  
    T = T + h*f(a + i*h);  % f1 + f2 + f3 + f4 + f5  f1 = f(x+h)  f2 = f(x+2*h)  
end
display('Trapecio:')
T

%Simpson  
S = (h/3)*(f(a)+f(b));  
for i = (a+2*h):2*h:(b-2*h);%Pares  
    d = d + f(i);  
end  
for j=(a+h):2*h:(b-h);%Impares  
    c=c + f(j);  
end  
S = S + (2*h/3)*d + (4*h/3)*c;
display('Simpson')
S
%Punto medio  
for k = (a+(h/2)):h:(b-(h/2));  
    e=e + f(k);  
end  
P = h*e;  
display("Punto medio")
P
Ie = quad(f, a, b);  
display("errores")
Et = abs(Ie - T)
Es = abs(Ie - S) 
Ep = abs(Ie - P)
end