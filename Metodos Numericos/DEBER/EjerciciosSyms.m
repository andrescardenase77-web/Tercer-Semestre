syms x
f=(x^3-x) / (x^2-1)%Define la función
f_2=subs(f,2) %Evalua la función con x=2
f=simplify(f) %Simplifica la función
y=diff(f) %Derivada de f


%syms x
g=log(x)+1/x %Define la función
y=int(g,x) %Calcular la integral indefinida de g
h=diff(y) %Comprobar si la integral indefinida calculada es correcta
v=int(g,x,1,exp(1)); %Calcular la integral definida de g entre 1 y e
double(v) 


%syms x
P=x^5-3*x^4-23*x^3+51*x^2+94*x-120 %Define un polinomio de grado 5
solve(P,x) %Resuelve la ecuación P=0
Q=factor(P) %Factoriza el polinomio
R=P/(x-1) 
R=simplify(R) %Simplifica la fraccion R

