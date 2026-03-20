%Elaborado por: Andres Cardenas
function [V] = coefLog(x,y)
%[V] = coefLog([90 86 67 89 81 75], [62 45 40 55 64 53])
n=length(x);
M=zeros(n,5);
M(:,1)=x';
M(:,2)=y';
for i=1:n
    M(i,3)=log(M(i,1));
    M(i,4)=M(i,2)*M(i,3);
    M(i,5)=M(i,3)^2;
end
suma=[0 0 0 0 0];
for i=1:5
    for j=1:n
        suma(i)=suma(i)+M(j,i);
    end
end
A=[[n suma(3)]; [suma(3) suma(5)]];
b=[suma(2) suma(4)]';
V=A\b;
end