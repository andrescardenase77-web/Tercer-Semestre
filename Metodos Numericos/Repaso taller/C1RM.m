function C1RM(a,b,n)
%C1RM(1,100,1000)
t=linspace(a,b,n); 
x=1+3.*cos(t);
y=1-sin(t).*cos(t);
plot(x,y);
grid on;
end

