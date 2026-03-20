f=str2func(['@(x)' 'exp(x.^2-1)./x']);
x=0.5:0.125:1.5;
y=f(x);
format long
a=[x' y']
suma=0;
for i=2:2:8
    i-1
    suma=suma+y(i);
end
suma=0;

for i=1:(length(y)-1)
    suma=suma+f((x(i)+x(i+1))/2);
end

quad(f, 0.5, 1.5)

