function [v] = IC38ACE(a,b,fx,n)
%v=IC38ACE(0,1,'sin(1-x.^2)',10)
h=(b-a)/(n-1);
M=(n-1)/3;
f=str2func(['@(x)' fx]); %f=inline(fx)
x=a:h:b;
y=f(x);
v=(3/8)*h*(y(1)+y(3*M+1));

for k=1:M
    v=v+(9/8)*h*(y(3*k-1)+y(3*k));
end

for k=1:M-1
    v=v+(3/4)*h*(y(3*k+1));
end
end
