function [l, v] = rrathlav_pp14(A, v0, tol, itermax)
% RRATHLAV_PP14 This function implements the Rayleigh-Quotient iteration 
% to calculate an eigenvalue and eigenvector pair.
%
% Inputs:
%   A - reala nd square matrix
%   v0 - initial vector
%   tol - tolerance for conevergence
%   itermax - maximum number of iterations
%
% Outputs:
%   l - eigenvalue
%   v - eigenvector

    % Check if A is square
    [m, n] = size(A);
    
    %     if m ~= n
    %         error('Input matrix A must be square');
    %     end
    %     

    % Initialize variables
    prev_lambda = 0;
    v = v0;
    
    % Rayleigh quotient iteration
    for iter = 1:itermax
        l = (v' * A * v) / (v' * v); % Rayleigh quotient
        
        % Calculate new eigenvector
        v = (A - l*eye(n)) \ v;
        v = v / norm(v); % Normalize eigenvector
        
        % Check convergence
        if iter > 1
            conv_criteria = abs((l - prev_lambda) / l);
            if conv_criteria < tol
                return;
            end
        end
        
        % Update previous eigenvalue
        prev_lambda = l;
    end
    
    % If maximum number of iterations exceeded, throw an error
    error('Maximum number of iterations is exceeded');
end % rrathlav_pp14
