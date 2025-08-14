function x = rrathlav_final_p3(pdList, m)
% RRATHLAV_FINAL_P3 Input values to external model using Latin Hypercube
% sampling
%
% Inputs:
%   pdList - A cell-array containing probability distribution functions
%   m - Number of samples to pull
%
% Outputs:
%   x - Input values to be passed to model using Latin Hypercube sampling
    
    nIn = length(pdList);% Number of input variables
    
    x = zeros(m, nIn);% Initialize the output array
    
    % Generate Latin Hypercube samples
    for i = 1:nIn
        % Create a uniform grid
        u = linspace(0, 1, m + 1);
        % Compute the step size
        step_size = 1 / m;
        
        % Compute midpoints of each segment
        midpoints = u(1:end-1) + step_size / 2;
        
        % Randomly permute the midpoints
        midpoints = midpoints(randperm(m));
        
        % Use the inverse CDF to obtain samples
        x(:, i) = icdf(pdList{i}, midpoints');
    end

end %rrathlav_final_p3
