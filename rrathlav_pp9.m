function val = rrathlav_pp9(f, x)
% RRATHLAV_PP9 This function integrates f over x using midpoint rule
%
% Inputs:
%   f - function handle
%   x - Grid locations
%
% Outputs:
%   val - value of function after integration

    if isrow(x) % Check if x is a row or column vector
        x = x';
    end
    
    n = length(x);
    val = 0; % Intialising the variable for integration
    
    
    if n>1
        i=1; % Intialising the iteration step
        while i< length(x)
            xi = (x(i) + x(i+1))/2; % Compute midpoint of each interval
            val = val + (x(i+1) - x(i)) * f(xi);  %  Using midpoint rule
            i = i+1; % Iterate over intervals
        end
    end
end % rrathlav_pp9
