function an=C3RM(n)
%an=C3RM(72)
a(1)=1;
for i=2:n
    a(i)=2*a(i-1)+0.5;
end
an=a(n);
end
