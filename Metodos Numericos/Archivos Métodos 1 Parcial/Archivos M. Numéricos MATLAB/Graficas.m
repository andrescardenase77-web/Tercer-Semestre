x=0:pi/24:pi/2;
y=exp(-x);
f=sqrt(1+exp(-2*x));
plot(x,y,'LineWidth',2,x,f,'LineWidth',3)%Grafica puntos
grid on
ylabel('Grafica de y=exp(-x),y=sqrt(1+exp(-2*x))')
title('Graficas de la funcion y la integral que representa la longitud de la curva')
legend('y=exp(-x)','f=sqrt(1+exp(-2*x))')
