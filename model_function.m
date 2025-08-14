function output = model_function(x)
%     if isempty(x)
%         % Return the number of output variables
%         output = 1; % Assuming the function produces a single output value
%     else
        % Assume x is a matrix with any number of columns corresponding to input variables
        output = sum(x.^2, 2); % Example: sum of squares of all input variables
    end
% end
