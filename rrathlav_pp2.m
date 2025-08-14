function [f] = rrathlav_pp2(n)
%RRATHLAV_PP2 Factorial of a number using for loop
%
% Inputs:
%   n - it is a number for which we have to find the factorial
%
% Outputs:
%   f - it is the factorial of the given input number

    if n<0
        disp('Invalid input')
    end


    f = 1;
    for i = 1:n
        f = f * i;
    end 
end % rrathlav_pp2

