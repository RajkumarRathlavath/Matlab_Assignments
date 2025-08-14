function [num] = rrathlav_pp7(A,i,j,len)
% RRATHLAV_PP7 Determines the total number of paths of given lengths between two points in graph
%
% Inputs:
%   A - Input Adjacency matrix
%   i - Departure point
%   j - Arrival point
%   len - Maximum Path length
%
% Outputs:
%   num - number of paths of length len or less

    temp = A; % Assigning input matrix to temporary variable
    num = 0;  % Initializing num value to store result
    for k = 1:len  % Iterate  
        A = A^k;        % Power the value till len
        num = num + A(i,j);% Assigns sum of all paths to num
        A = temp;       % Set to default once matrix get multiplied
    end 
end % rrathlav_pp7