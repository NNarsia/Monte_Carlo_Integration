% This script calculate the integral of sin(ln(x+y+1)) over the surface of
% a disk

clear; clc;
N = 100000;  % Set the number of random points to generate in bounding square

% Generate N random points in 2D in the range -0.5<=(x, y)<=0.5
pts = rand(N, 2) - 0.5;  

% Set the condition for a point to lie on the disk x^2 + y^2 <= 0.25
cond_func = @(pt) pt(1)^2 + pt(2)^2 <= 0.25;

% Call the get_accepted_points function to return the points from the set
% of N on the bounding square that also lie on the disk
accepted_pts = get_accepted_points(pts, cond_func);

% Function handle to be performed on each (x, y) coordinate from
% accepted_pts
integrand_func = @(pt) sin(log(pt(1) + pt(2) + 1));

% Function handle used for standard error for the integral estimate i
integrand_func2 = @(pt) (sin(log(pt(1) + pt(2) + 1)))^2;

% Call the calculate_sum function to sum the value of integrand_func for
% each point in accepted_pts to calculate the value of the integral i
i = calculate_sum(accepted_pts, integrand_func) / N;

% Compute standard error in i to be displayed along i
i_err = sqrt((calculate_sum(accepted_pts, integrand_func2)/N - (i)^2)/N);

fprintf('The value of i is %.4f ± %.4f\n', i, i_err)  % Display the value i

