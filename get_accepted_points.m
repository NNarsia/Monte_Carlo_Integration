function [accepted_pts] = get_accepted_points(pts, cond_func)
% Author: Nikoloz Narsia, Date: 23/02/2025
% get_accepted_points returns a matrix of points that satisfy a given condition 
% Inputs:
% * pts: an N X D matrix of N points in each row with dimension D
% * cond_func: a function handle that takes a 1 X D vector and returns true
%              if a certain condition is satisfied or false otherwise
%
% Output:
% * accepted_pts: an M X D matrix containing M rows of points that do
%                 satisfy the cond_func function
%
% Example:
% >> pts = rand(10000, 6);  % 10000 points with 6 dimensions
% >> cond_func = @(pt) (sum(pt.^2,2) <= 1);  % only accepts radius with <=1
% >> accepted_pts = get_accepted_points(pts, cond_func);
    accepted_pts = [];  % Initialise empty matrix to store accepted points
    [N, ~] = size(pts);  % Store number of rows in pts inside N  
    for i = 1:N  % Loop over each point
        if cond_func(pts(i,:))  % Check if ith point satisfies the condition
            % If true, this point is appended as a row to accepted_pts
            accepted_pts = [accepted_pts; pts(i,:)];
        end
    end
end

    

