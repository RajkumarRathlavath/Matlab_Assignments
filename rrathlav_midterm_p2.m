function [r, J] = rrathlav_midterm_p2(af, x, y)
% RRATHLAV_MIDTERM_P2 This function computes the residual vector and
% jacobian matrix
%
% Inputs:
%   af - The coefficient list 
%   x - The x locations
%   y - The y locations
%
% Outputs:
%   r - The residual vector
%   J - The Jacobian matrix
    
    % Extract coefficeints
    a1 = af(1);
    a2 = af(2);
    a3 = af(3);
    
    % Initialize variables
    n = length(x);
    r = zeros(n, 1);
    J = zeros(n, 3);
    % Loop over data points
    for i = 1:n
        %r(i) = exp(a2+a3*x(i))
        temp = 1+exp(a2+a3*x(i));% Compute the value of the function
        %r(i) = a1/(1+exp(a2+a3*x));
        r(i) = a1/temp - y(i); % Compute the residual
        
         % Compute the Jacobian matrix
        J(i, 1) = 1/(1+exp(a2+a3*x(i)));
        J(i, 2) = -(a1*exp(a2+a3*x(i)))/((1+exp(a2+a3*x(i))).^2);
        J(i, 3) = -(a1*x(i)*exp(a2+a3*x(i)))/((1+exp(a2+a3*x(i))).^2);
            
        
        
    end
    
end %rrathlav_midterm_p2
