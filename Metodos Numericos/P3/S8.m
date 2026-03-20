function [v] = S8(a,b,fx,n)
%v=S8(3,8,'x.^2+1',7)
h=(b-a)/(n-1);
M=(n-1)/3;
x=a:h:b;
f=str2func(['@(x)' fx]);
y=f(x);
v=3*(h/8)*(y(1)+y(3*M+1)); %ese +1 es porque los indices en matlab inician en 1
for k=1:M-1
    v=v+3*(h/4)*(y(3*k+1));
end

for k=1:M
    v=v+9*(h/8)*(y(3*k-1)+y(3*k));
end
end
