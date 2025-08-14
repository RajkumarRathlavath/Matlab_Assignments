function result = rrathlav_pp10(f)
% RRATHLAV_PP10  This function implements a Unit Test for a integration
% function with the same call as PP9 (wriiten with the help of LLM ChatGPT)
%
% Inputs:
%   f - function handle
%
% Outputs:
%   result - value of function after integration

    try
        % Define test inputs and expected output for one test case
        test_func = @(x) sin(x);  % Test function: sin(x)
        grid_locations = linspace(0,pi,100);  % Grid locations: [0, pi]
        expected_output = 2;  % Expected output for the integral of sin(x) over [0, pi]
        
        % Call the function to be tested
        output = f(test_func, grid_locations);
        
        % Check if output matches expected_output within a tolerance
        if abs(output - expected_output) < 10^(-4)
            result = 1; % Output is correct
        else
            result = 0; % Output is incorrect
        end
    catch
        % If an error occurs
        result = -1; 
    end
end % rrathlav_pp10
