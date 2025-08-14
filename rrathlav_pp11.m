function [x] = rrathlav_pp11(g, x0, eps, delta, itermax)
% RRATHLAV_PP11 This function determines the root of function using
% undamped Newton-Raphson's method
%
% Inputs:
%   g - function handle
%   x0 - Intitial guess
%   eps - convergence criteria
%   delta - divergence criteria
%   itermax - maximum number of iterations
%
% Outputs:
%   x - root of function


    x_old = x0; % storing the initial guess
    i = 0; % initializing the counter for iterations

    % Loop until convergence or divergence
    while i < itermax 
        
        result = g(x_old);
        f = result(1); % function
        fx = result(2); % derivative of function
        x_new = x_old - (f/fx); % Update x using Newton-Raphson method
                   
        if abs(x_new - x_old) < eps % Check for convergence
            x = x_new;
            break
        end

        if abs(x_new - x_old) > delta % Check for divergence
            error("Divergence");
        end        

        i = i + 1;
        x_old = x_new;

    end

    if i == itermax % Reached max iterations
        error("Maximum Iterations exceeded")
    end

end % rrathlav_pp11