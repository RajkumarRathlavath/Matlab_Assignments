function [a, n] = rrathlav_midterm_p1(fdf, a0, x, y, tol)
% RRATHLAV_MIDTERM_P1 Gauss-Newton algorithm for nonlinear regression.
%
% Inputs:
%   fdf - An external function which returns the residual vector and jacobian matrix
%   a0 - Initial guess at coefficients, column vector
%   x - The data to fit, column vector
%   y - The data to fit, column vector
%   tol - Tolerance to solve.
%
% Outputs:
%   a - A column array the same length as a0 with converged coefficents.
%   n - The number of iteration it took converge

    % Initialize variables
    currentCoefficients = a0;
    hasconverged = false;

    for iterationCount = 1:100 % Main iteration loop
        [rOld, jOld] = fdf(currentCoefficients, x, y); % Evaluate residual and jacobian at current coefficients

        step = (jOld' * jOld) \ (jOld' * rOld); % Compute step using Gauss-Newton formula
        currentCoefficients = currentCoefficients - step; % Update coefficents

        [rNew, jNew] = fdf(currentCoefficients, x, y); % Evaluate residual and jacobian at updated coeffecients

        % Check for convergence based on tolerance
        if norm(currentCoefficients - a0) < tol
            hasconverged = true;
            n = iterationCount;
            a = currentCoefficients;
            break;
        end

        % Damping step
        dampingFactor = 1;
        isdampingOccurred = false;

        % Inner loop for damping
        for innerIterationCount = 1:10
            % If the new residual is not improving, reduce damping factor
            if norm(rNew) > norm(rOld)
                dampingFactor = dampingFactor / 2;
                currentCoefficientsInner = currentCoefficients - dampingFactor * step;
                [rNew, jNew] = fdf(currentCoefficientsInner, x, y);
                isdampingOccurred = true;
            end
        end

        % Update the current coeffiecents based on damping
        if ~isdampingOccurred
            currentCoefficients = currentCoefficients;
        else
            currentCoefficients = currentCoefficientsInner;
        end
    end

    % Throw an error if convergence is not achieved within 100 iterations
    if ~hasconverged
        error('Optimal solution for coefficients not found');
    end

end %rrathlav_midterm_p1
