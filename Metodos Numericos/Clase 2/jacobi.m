function X=jacobi(A, B, P, delta, miter)
%X=jacobi([8 3 1 -2; 3 -15 -6 4; 5 2 -14 -5; 1 4 -3 -9],[-2 5 -3 1]', [-1 5 -5 6]', sqrt(eps), 20)
%X=jacobi([5 1 2; 1 3 -1; 3 1 3],[1 -2 -1]',[1 1 0]', sqrt(eps),20)
%X = jacobi([1 3 5 -2; 2 -2 4 1; 2 3 -4 5; 4 3 -2 1],[2 1 -3 -2]', [1 1 1 0]', sqrt(eps),20)
%jacobi([10 2 1 1; 3 20 2 3; 2 3 10 2; 1 2 3 10],[17 -18 25 -20]',[1 0 -1 1]', sqrt(eps),3)
%jacobi([5 -2 1 -1; 0.5 -3 -0.25 1; 0.75 0.25 -3.25 -1.5; 1 -1.5 0.75 -5],[2 -4 -3 1]',[1 1 1 0]',sqrt(eps),3)

N = length(B);
for k=1:miter
    for j=1:N
        X(j)=(B(j)-A(j,[1:j-1,j+1:N])*P([1:j-1,j+1:N]))/A(j,j);
    end
    err=abs(norm(X'-P));
    relerr=err/(norm(X)+eps);
    P=X'
    if(err<delta)||(relerr<delta)
        break
    end
end
X=X';
end