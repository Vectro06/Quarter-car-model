disp('-----------------------------------------------------')
disp('Newton-Raphsons method for solving f(x)=0.')
disp('-----------------------------------------------------')
disp(' ')

format long;     % output with many decimals

f=@(x)  x.^2 - 4*sin(x) - 1;
% define f(x) in nonlinear equation f(x)=0
fprim= @(x)  2*x - 4*cos(x);
% derivative f'(x)
%%f and fprim are "handles" or pointers to the functions 
%fprim must be the derivative of f for the method to work. 
%If you change f, also change fprim. 

clf; 
fplot(f,[-5 5]);  % plot figure
hold on
plot([-5 5],[0 0], '--')
hold off
xlabel('x');
ylabel('f(x)');
title('f(x) = x^2 - 4*sin(x) - 1');

% Let the user give an initial guess. 
x = input('Give an x-value as initial guess: ');
tol = 1e-15; 
diffx=10*tol; 

iter=0; 
maxiter=100;
xvector=[x];
disp('x_(n+1)               abs(x_(n+1)-x_(n))');
while (diffx>tol & iter<maxiter)
    iter = iter + 1;
    x = x - f(x)/fprim(x); % New x-value with Newton-Raphson's method
    xvector(iter+1) = x;   % Store the new x value in a vector.
    diffx=abs(xvector(iter+1)-xvector(iter));
    disp([x diffx]);
    %Difference to previous value                                                
end
if (iter==maxiter)
    disp('========='); 
    disp('Warning: max no of iters reached.'); 
    disp('========='); 
end

disp(['Number of iterations : ' num2str(iter) '.']); 

xbar=xvector(end);
disp(['Funktion value f(x) for final value of x: ' num2str(f(xbar)) '.']); 
disp('===='); 
disp('Hit any key to continue.'); 
pause;
disp('===='); 
ev=abs(xvector(1:end-1)-xbar);

disp(''); 
disp('xbar set to last iterate.') 
disp('e(n)=abs(x_n-xbar) for each iteration:');
disp(ev(:));

disp('===='); 
disp('Hit any key to continue.'); 
pause;
disp('===='); 
disp(''); 
disp('e(n+1)/e(n)^2:');
Mv=ev(2:end)./ev(1:end-1).^2;
disp(Mv(:))



