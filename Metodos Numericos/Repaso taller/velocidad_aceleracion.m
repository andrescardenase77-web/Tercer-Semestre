function [v,a] = velocidad_aceleracion(t)
%[v,a]=velocidad_aceleracion(10)
if(t>=0 && t<=10)
    v=1.4*t;
    a=1.4;
elseif(t>10 && t<=25)
    v=14+5*sin((pi/10)*(t-10));
    a=5*cos((pi/10)*(t-10))*(pi/10);
elseif(t>25 && t<35)
    v=9;
    a=0;
else
    v=9-(9/5)*(t-35);
    a=-9/5;
end 
end