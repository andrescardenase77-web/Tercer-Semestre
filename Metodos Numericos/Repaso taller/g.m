function g(a,b,c)
%g(pi/2,2*pi,500)
t=linspace(a,b,c);
%x=2*t.*tan(t);
%y=2*t./(t.*t+1);
x=sin(t);
y=cos(t);
plot(x,y)
grid on
end