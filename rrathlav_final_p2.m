function x = rrathlav_final_p2(pdList, m)
% RRATHLAV_FINAL_P2 Input vlaues to external model using random sampling
%
% Inputs:
%   pdList - A cell-array containing probability distribution functions
%   m - Number of samples to pull
%
% Outputs:
%   x - Input values to be passed to external model using random sampling

    nIn = length(pdList); % Number of input variables
   
    x = zeros(m, nIn); % Initialize the output array
    
    % Generate n random samples for each input variable
    for i = 1:nIn
        x(:, i) = random(pdList{i}, m, 1);
    end

end %rrathlav_final_p2
