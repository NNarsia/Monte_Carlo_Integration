% This script computes the volume of the unit 10-dimensional sphere

clear; clc;
N = 1000000;  % Set number of random points of xi
pts  = 2*rand(N, 10)-1;  % Generate N random points for -1<=xi<=1 in 10D

% Sets the condition of a point to be in a sphere if the sum of the squares
% of its coordinates is <= 1
cond_func = @(pt) (sum(pt.^2) <= 1);

% Call the get_accepted_points function to return a matrix of points that
% satisfy the condtion
accepted_pts = get_accepted_points(pts, cond_func);

% Count the number of accepted points directly by counting number of rows
% of the matrix accepted_pts
num_accepted = size(accepted_pts, 1); 

R = num_accepted / N; % Calculate the ratio of all points inside the hypersphere

cube_vol = 2^10;  % 2^n where n=10 for 10D and this is 1024
sphere_vol = R*cube_vol;  % Compute an estimate of the sphere volume

% Find standard error for volume
sphere_vol_err = cube_vol * sqrt((num_accepted/N -(num_accepted/N)^2)/N);

% Display the result
fprintf('Estimated volume of unit hypersphere in 10D: %f ± %f\n', sphere_vol, sphere_vol_err)

% Create array of N values to loop over for a plot to show convergence
N_set = linspace(5000,100000,20);  

for j = 1:length(N_set)  % Loop over each N value
    N = N_set(j);  % Within this loop, let N equal each value from N_set
    pts_N = 2*rand(N, 10)-1;  % Generating random points for each N
    
    % Finding accepted points for each N
    accepted_pts_N = get_accepted_points(pts_N, cond_func);  
    
    % Finding how many points are accepted for each N
    num_accepted_N = size(accepted_pts_N, 1);  
    R_N = num_accepted_N / N_set(j);  % Ratio of accepted points for each N
    sphere_vol_N(j) = R_N*cube_vol;  % Sphere volume for each N
    
    % Error in sphere volume for each N
    errors(j) = cube_vol * sqrt((num_accepted_N/N -(num_accepted_N/N)^2)/N);
end

% Plot the estimated sphere volume vs. N with error bars
figure;
errorbar(N_set, sphere_vol_N, errors, 'o-', 'LineWidth', 1.5);
xlabel('Number of points, N');
ylabel('Estimated volume of hypersphere');
title('Convergence of estimated volume with increasing N of 10D hypersphere');
set(gca, 'XScale', 'log');  % Use log scale for clarity 
grid on;

