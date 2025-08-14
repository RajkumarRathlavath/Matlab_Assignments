function [optimalCoefficients, iterations] = rrathlav_midterm_pa1(residualAndJacobian, initialGuess, inputData, outputData, tolerance)
    currentCoefficients = initialGuess;
    converged = false;

    for iteration = 1:100
        [residualOld, jacobianOld] = residualAndJacobian(currentCoefficients, inputData, outputData);

        step = (jacobianOld' * jacobianOld) \ (jacobianOld' * residualOld);
        currentCoefficients = currentCoefficients - step;

        [residualNew, jacobianNew] = residualAndJacobian(currentCoefficients, inputData, outputData);

        if norm(currentCoefficients - initialGuess) < tolerance
            converged = true;
            iterations = iteration;
            optimalCoefficients = currentCoefficients;
            break;
        end

        dampingFactor = 1;
        dampingOccurred = false;

        for innerIteration = 1:10
            if norm(residualNew) > norm(residualOld)
                dampingFactor = dampingFactor / 2;
                currentCoefficientsInner = currentCoefficients - dampingFactor * step;
                [residualNew, jacobianNew] = residualAndJacobian(currentCoefficientsInner, inputData, outputData);
                dampingOccurred = true;
            end
        end

        if ~dampingOccurred
            currentCoefficients = currentCoefficients;
        else
            currentCoefficients = currentCoefficientsInner;
        end
    end

    if ~converged
        error('Optimal solution for coefficients not found');
    end

end
