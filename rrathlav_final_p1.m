function D = rrathlav_final_p1(f, pdList, N, sampleFcn, m)
% RRATHLAV_FINAL_P1 Monte Carlo method
%
% Inputs:
%   f - A function handle to model
%   pdList - A cell-array containing probability distribution functions
%   N - The number of trials to perform
%   sampleFcn - Function handle to the type of sampling to use
%   m - Number of random input values to pull from sampleFcn at one time
%
% Outputs:
%   D - An array containing the dataset from a model f using Monte Carlo
    
    % Determine the number of output variables
    try
        % Call the function with a sample input to determine the output size
        sample_output = f(random(pdList{1}, 1, length(pdList)));
        nout = length(sample_output);
    catch
        % If the function does not accept any inputs, try calling it without arguments
        try
            output = f();
            if ~isempty(output)
                nout = numel(output);
            else
                nout=1;
            end    
        catch % Typeerror
            nout=1;
        end
    end
    
    D = zeros(N, nout); % Initialize the dataset array
    
    total_realizations = 0; % Initialize the total number of realizations counter
    
    % Perform trials
    while total_realizations < N
        % Determine the number of realizations to generate in this iteration
        remaining_trials = N - total_realizations;
        trials_needed = min(m, remaining_trials);
        
        % Sample input values
        X = sampleFcn(pdList, trials_needed);
        
        % Evaluate the model for each set of input values
        for i = 1:trials_needed
            D(total_realizations + i, :) = f(X(i, :));
        end
        
        % Update the total number of realizations counter
        total_realizations = total_realizations + trials_needed;
    end

end %rrathlav_final_p1
