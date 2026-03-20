t=linspace(0,40,100);
v=1:100;
a=1:100;
m=[10 20 30];
n=[15 16 19];
for i=1 : 100
    if t(i)>=0 && t(i)<=10
        v(i)=1.4*t(i);
        a(i)=1.4;
    elseif t(i)>10 && t(i)<=25 
        v(i)=14+5*sin((pi/10)*(t(i)-10));
        a(i)=5*cos((pi/10)*(t(i)-10))*(pi/10);
    elseif t(i)>25 && t(i)<35 
         v(i)=9;
         a(i)=0;
    else
         v(i)=9-(9/5)*(t(i)-35);
         a(i)=-9/5;
    end 
end
plot(t,v,'b')
hold on
plot(t,a,'r')
plot(20,15,'or')
hold off
grid on