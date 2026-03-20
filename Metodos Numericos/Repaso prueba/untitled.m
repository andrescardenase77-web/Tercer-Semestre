syms x;
y=sqrt(x);
y1=diff(y);
y2=diff(y1);
y3=diff(y2);
y4=diff(y3);
valores_x=9:0.25:10;
val_raiz=1:5;
for i=1 : 5
    val_raiz(i)=subs(y,valores_x(i));
end

val_pol2=1:5;

for i=1 : 5
    val_pol2(i)=subs(y,9);
    val_pol2(i)=val_pol2(i)+subs(y1,9)*(valores_x(i)-9);
    val_pol2(i)=val_pol2(i)+subs(y2,9)*(valores_x(i)-9)^2*(1/factorial(2));
end

val_pol4= [0 0 0 0 0];
derivadas=1:5;
derivadas(1)=subs(y,9);
derivadas(2)=subs(y1,9);
derivadas(3)=subs(y2,9);
derivadas(4)=subs(y3,9);
derivadas(5)=subs(y4,9);
for i=1 : 5 %i controla los valores de x
    for j=1 : 5 %j controla los terminos de la serie
        val_pol4(i)=val_pol4(i)+derivadas(j)*((valores_x(i)-9)^(j-1))/factorial(j-1);
    end
end
E1=1:5;
E2=1:5;
for i=1 : 5
    E1(i)=val_raiz(i) - val_pol2(i);
    E2(i)=val_raiz(i) - val_pol4(i);
end
A=[valores_x' val_raiz' val_pol2' val_pol4' E1' E2'];
A
T = table(valores_x', val_raiz', val_pol2', val_pol4', E1', E2')