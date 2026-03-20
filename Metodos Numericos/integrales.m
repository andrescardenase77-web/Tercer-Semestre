function [T S3 S8 B] = integrales(a,b,fx)
%[T S3 S8 B] = integrales(0,1,'x^2+2*x+2')
f=inline(fx);
hT=(b-a)/(2-1);
hS3=(b-a)/(3-1);
hS8=(b-a)/(4-1);
hB=(b-a)/(5-1);
xT=a:hT:b;
xS3=a:hS3:b;
xS8=a:hS8:b;
xB=a:hB:b;
T=(hT/2)*(f(xT(1))+f(xT(2)));
S3=(hS3/3)*(f(xS3(1))+4*f(xS3(2))+f(xS3(3)));
S8=(3*hS8/8)*(f(xS8(1))+3*f(xS8(2))+3*f(xS8(3))+f(xS8(4)));
B=2*hB/45;
B=B*(7*f(xB(1))+32*f(xB(2))+12*f(xB(3))+32*f(xB(4))+7*f(xB(5)));
end