function tablaCEA(c)
%tablaCEA(16)
val_x=16:0.25:17;
syms x;
y=sqrt(x);
y1=diff(y,x);
y2=diff(y1,x);
y3=diff(y2,x);
y4=diff(y3,x);
derivadas=[0 0 0 0 0 ];
derivadas(1)=subs(y,c);
derivadas(2)=subs(y1,c);
derivadas(3)=subs(y2,c);
derivadas(4)=subs(y3,c);
derivadas(5)=subs(y4,c);
val_pol2=[0 0 0 0 0];
for j=1:5
    for k=1:3
        termino=derivadas(k)*(val_x(j)-c)^(k-1);
        val_pol2(j)=val_pol2(j)+termino/factorial(k-1);
    end
end
val_pol4=[0 0 0 0 0];
for j=1:5
    for k=1:5
        termino=derivadas(k)*(val_x(j)-c)^(k-1);
        val_pol4(j)=val_pol4(j)+termino/factorial(k-1);
    end
end
val_raiz=[0 0 0 0 0];
for i=1:5
    val_raiz(i)=subs(y,val_x(i));
end
E1=[0 0 0 0 0];
E2=[0 0 0 0 0];
for i=1:5
    E1(i)=val_raiz(i)-val_pol2(i);
    E2(i)=val_raiz(i)-val_pol4(i);
end
Tabla=table(val_x', val_raiz', val_pol2', val_pol4', E1', E2');
Tabla
end %termina la funcion