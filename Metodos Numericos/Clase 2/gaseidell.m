
function [x] = gaseidell(A, b, x0, tol, max_iter)
%[x] = gaseidell([1 3 5 -2; 2 -2 4 1; 2 3 -4 5; 4 3 -2 1], [2 1 -3 -2]', [1 1 1 1]', sqrt(eps), 20)
% gaseidell Método de Gauss-Seidel para resolver A * x = b
%gaseidell([5 -2 1 -1; 0.5 -3 -0.25 1; 0.75 0.25 -3.25 -1.5; 1 -1.5 0.75 -5],[2 -4 -3 1]',[1 1 1 0]',sqrt(eps),3)

% A: matriz de coeficientes
% b: vector del lado derecho
% x0: vector inicial
% tol: tolerancia para convergencia
% max_iter: número máximo de iteraciones

n = length(b);
x = x0;
iter = 0;

for k = 1:max_iter
    x_old = x;
    for i = 1:n
        sigma = 0;
        for j = 1:n
            if j ~= i
                sigma = sigma + A(i,j) * x(j);
            end
        end
        x(i)=(1/A(i,i))*(b(i)-sigma);
    end
    iter=iter+1;
    x
    %criterio de convergencia
    if norm(x-x_old,inf)<tol
        break;
    end
end
end
