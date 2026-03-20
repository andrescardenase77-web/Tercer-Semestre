% Grafico de una funcion con parametro a
x=-5:0.01:5;
for a=-10:10:100 %esa a hace que sea una familia
    % de funciones, recuerda las integrales indefinidas    
y1=cosh(-x)-sin(-x)+a;
pause(2)
hold on;
plot(x,y1);
end 
grid on
