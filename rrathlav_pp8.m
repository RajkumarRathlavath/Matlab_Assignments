function [R] = rrathlav_pp8(A)
%RRATHLAV_PP8 Gives the RREF of a matrix using Gaussian Elimination with Pivoting
%
% Inputs:
%   A - Input matrix
%
% Outputs:
%   R - returns RREF matrix

    [m, n] = size(A);
    i=1; j=1;% Start at first row and first column
    R=A; 
    while i<=m && j<=n % Iterate until either row or column ends
        % Finding the maximum absolute value in the column j starting from row i+1
        max_value = max(abs(R(i+1:m, j)));
        % Check if max_value is not empty
        if ~isempty(max_value)
            maxrow = find(abs(R(i+1:m, j)) == max_value, 1) + i; % Find the row index 
        else
            % If max_value is empty, set maxrow to i
            maxrow = i;
        end

        % Swap rows if the maximum value is found in a row other than i
    
        if maxrow ~= i
             % Perform row swapping
            R(i, :) = R(maxrow, :) + R(i, :);
            R(maxrow, :) = R(i, :) - R(maxrow, :);
            R(i, :) = R(i, :) - R(maxrow, :);
        end

    
        if abs(R(i,j)) > 10^(-16) % Checking if pivot element is zero
            a = R(i,j); % store original pivot value
            for k=j:n % Normalise row i
                R(i,k) = R(i,k)/a;
            end
    
            for k=[1:i-1 i+1:m] % Other rows
                a=R(k,j); % original value in row
                for l=j:n % Other columns
                    R(k,l)=R(k,l)- R(i,l)*a; % Multiply and add
                end
            end
    
            i=i+1; j=j+1; % Move to next element
        else
            j=j+1; % same row, next column
        end
      
    end  
end % rrathlav_pp8

   