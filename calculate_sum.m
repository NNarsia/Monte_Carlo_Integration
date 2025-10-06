function [val] = calculate_sum(accepted_pts, func)
% Author: Nikoloz Narsia, Date: 23/02/2025
% calculate_sum: finds the sum of func(pt) for a given function and for
%                every point in accepted_pts and returns the value
% Inputs: 
% * accepted_pts: an M X D matrix with rows as accepted points for the
%                 calculation
% * func: a function that takes in a point (a 1 X D vector) and returns a 
%         scalar
%
% Output: 
% * val: it is the sum of func(pt) evaluated for each row of accepted_pts
%
% Example: 
% >> % Calculating the y-distance of the centre of mass in the first octant
% >> % of a uniformly dense unit sphere in 3 dimensions
% >> pts = rand(100000, 3);  % 100000 points in 3 dimensions 
% >> cond_func = @(pt) (sum(pt.^2,2) <= 1);  % only accepts radius with <=1
% >> accepted_pts = get_accepted_points(pts, cond_func);
% >> func = @(pt) pt(2)  % get the y-coordinate of the point
% >> ycm = calculate_sum(accepted_pts, func) / size(accepted_pts, 1);

    [M, ~] = size(accepted_pts);  % Store the number of accepted points in M
    val = 0;  % Initialise the sum of func(pt)
    for i = 1:M  % Loop over each accepted point
        
        % Evaluate function on each accepted point and continually sum
        val = val + func(accepted_pts(i,:));          
    end
end

