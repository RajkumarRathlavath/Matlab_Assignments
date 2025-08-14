function [f] = rrathlav_pp3(n)
%RRATHLAV_PP3 Factorial of a number using while loop
%
% Inputs:
%   n - it is a number for which we have to find the factorial
%
% Outputs:
%   f - it is the factorial of the given input number

    if n<0
        disp('Invalid input')
    end
    

    f =1;
    i =1;
    while i<=n
        f = f * i;
        i = i + 1;
    end 
end % rrathlav_pp3