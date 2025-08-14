function [a, n] = rrathlav_midterm_pa2(fdf, ao, x, y, tol)
    currentCoefficients = ao;
    converged = false;

    for iteration = 1:100
        [residualOld, jacobianOld] = fdf(currentCoefficients, x, y);

        step = (jacobianOld' * jacobianOld) \ (jacobianOld' * residualOld);
        currentCoefficients = currentCoefficients - step;

        [residualNew, jacobianNew] = fdf(currentCoefficients, x, y);

        if norm(currentCoefficients - ao) < tol
            converged = true;
            n = iteration;
            a = currentCoefficients;
            break;
        end

        dampingFactor = 1;
        dampingOccurred = false;

        for innerIteration = 1:10
            if norm(residualNew) > norm(residualOld)
                dampingFactor = dampingFactor / 2;
                currentCoefficientsInner = currentCoefficients - dampingFactor * step;
                [residualNew, jacobianNew] = fdf(currentCoefficientsInner, x, y);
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