clc; clear;
syms x
format long

disp('Metodo de Interpolacion de Lagrange')

% Valores del problema
X = [15 20 25];
Y = [25 40 18];

aprox = 22;
n = length(X);

% Construccion de los polinomios base de Lagrange
for i = 1:n
    numerador = 1;
    denominador = 1;
    
    for j = 1:n
        if j ~= i
            numerador = numerador * (x - X(j));
            denominador = denominador * (X(i) - X(j));
        end
    end
    
    L(i) = numerador/denominador;
    
    fprintf('L%d(x)= \n', i-1);
    pretty(L(i));
end

% Polinomio interpolante
pol = 0;
for i = 1:n
    pol = pol + Y(i)*L(i);
end

fprintf('Polinomio de Lagrange resultante: \n');
pretty(vpa(expand(pol),9))

% Valor aproximado
ValAprox = subs(pol, aprox);

fprintf('El tiempo aproximado de fractura es: %.9f hr\n', double(ValAprox));