f=inline('(tan(pi/3+h)-tan(pi/3))/h');
for i=1:10
    h(i)=10^(-i);
    y(i)=f(h(i));
end
formatSpec='%.6f';
derivadas=[h' y']



sqrt(3);

for i=1:10
    tangentes(i)=tan(pi/3 + 10^-i);
    resultado(i)=(tangentes(i)-sqrt(3))/10^-i;
end
tangentes';
resultado';

for i=2:9
    der(i-1)=abs(resultado(i-1)-resultado(i));
    izq(i-1)=abs(resultado(i)-resultado(i+1));
end
comparar=[izq' der']

for i=1:8
    if(izq(i)>=der(i))
        optimo=i;
        display('Cumple en: ')
        display(i)
    end
end
optimo
