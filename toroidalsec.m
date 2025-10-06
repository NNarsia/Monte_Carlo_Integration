% This script computes the mass, centre of mass, and moment of inertia for a
% toroidal section using Monte Carlo integration.

clear; clc;
N = 100000;  % Set number of random points to generate in bounding box
pts = zeros(N, 3);  % Initialise matrix to contain random points in 3D
pts(:, 1) = 3*rand(N, 1) + 1;  % N points with x coord 1<=x<=4 assigned to pts
pts(:, 2) = 7*rand(N, 1) - 3;  % N points with y coord -3<=y<=4 assigned to pts
pts(:, 3) = 2*rand(N, 1) - 1;  % N points with z coord -1<=z<=1 assigned to pts

% Set the condition for a point to be within a torus
cond_func = @(pt) (pt(3))^2 + (sqrt((pt(1))^2+(pt(2))^2) - 3)^2 <= 1;

% Call the get_accepted_points function to return a matrix of points that
% satisfy the condtion
accepted_pts = get_accepted_points(pts, cond_func);

% Count the number of accepted points directly by counting number of rows
% of the matrix accepted_pts and assign to M
M = size(accepted_pts, 1);

rho = 1;  % Set density of the shape as unity i.e. density = 1
rho_vec = rho .* ones(M, 1);  % Create a M X 1 vector of rho values for a sum
sum_rho = sum(rho_vec);  % Compute the sum for density at each accepted point
sum_rho2 = sum(rho_vec .^ 2);  % Sum for the square of density at each accepted point

% Function handle to extract the x coordinate from an accepted point
% multiplied by the density at the point
func_xrho = @(pt) pt(1) * rho; 

% Function handle to extract the x coordinate from an accepted point
% multiplied by the density at the point and all squared
func_xrho2 = @(pt) (pt(1) * rho)^2;

% Function handle to extract the y coordinate from an accepted point
% multiplied by the density at the point
func_yrho = @(pt) pt(2) * rho;

% Function handle to extract the y coordinate from an accepted point
% multiplied by the density at the point and all squared
func_yrho2 = @(pt) (pt(2) * rho)^2;

% Function handle to extract the z coordinate from an accepted point
% multiplied by the density at the point
func_zrho = @(pt) pt(3) * rho;

% Function handle to extract the z coordinate from an accepted point
% multiplied by the density at the point and all squared
func_zrho2 = @(pt) (pt(3) * rho)^2;

% Function handle to extract (y^2 + z^2) multiplied by rho
func_Ixx = @(pt) (pt(2)^2 + pt(3)^2) * rho;

% Function handle to extract (y^2 + z^2) multiplied by rho all squared
func_Ixx2 = @(pt) ((pt(2)^2 + pt(3)^2) * rho)^2;

% Function handle to extract (x^2 + z^2) multiplied by rho
func_Iyy = @(pt) (pt(1)^2 + pt(3)^2) * rho;

% Function handle to extract (x^2 + z^2) multiplied by rho all squared
func_Iyy2 = @(pt) ((pt(1)^2 + pt(3)^2) * rho)^2;

% Function handle to extract (x^2 + y^2) multiplied by rho
func_Izz = @(pt) (pt(1)^2 + pt(2)^2) * rho;

% Function handle to extract (x^2 + y^2) multiplied by rho all squared
func_Izz2 = @(pt) ((pt(1)^2 + pt(2)^2) * rho)^2;

% Use of calculate_sum function for different function handles
sum_xrho = calculate_sum(accepted_pts, func_xrho);  % Computed Σ(xrho)
sum_xrho2 = calculate_sum(accepted_pts, func_xrho2);  % Computed Σ(xrho)^2
sum_yrho = calculate_sum(accepted_pts, func_yrho);  % Computed Σ(yrho)
sum_yrho2 = calculate_sum(accepted_pts, func_yrho2);  % Computed Σ(yrho)^2
sum_zrho = calculate_sum(accepted_pts, func_zrho);  % Computed Σ(zrho)
sum_zrho2 = calculate_sum(accepted_pts, func_zrho2);  % Computed Σ(zrho)^2
sum_Ixx = calculate_sum(accepted_pts, func_Ixx);  % Computed Σ(y^2+z^2)rho
sum_Ixx2 = calculate_sum(accepted_pts, func_Ixx2);  % Computed Σ((y^2+z^2)rho)^2
sum_Iyy = calculate_sum(accepted_pts, func_Iyy);  % Computed Σ(x^2+z^2)rho
sum_Iyy2 = calculate_sum(accepted_pts, func_Iyy2);  % Computed Σ((x^2+z^2)rho)^2
sum_Izz = calculate_sum(accepted_pts, func_Izz);  % Computed Σ(x^2+y^2)rho
sum_Izz2 = calculate_sum(accepted_pts, func_Izz2);  % Computed Σ((x^2+y^2)rho)^2

% Volume of bounding box that totally encloses part of torus of interest
% where V_box = 3*7*2 = 42
V_box = 42;

% Mass estinate through Monte Carlo method:
% mass = V_box * fraction of accepted points
% fraction of accepted points = sum_rho/N as rho = 1
mass = V_box * (sum_rho/N);

rho_err = sqrt(((sum_rho2/N)-(sum_rho/N)^2)/N);  % Standard error of rho values
mass_err = V_box * rho_err;  % Error in the mass estimate

% Centre of mass (xcm, ycm, zcm):

% xcm = (V_box * (sum_xrho / N)) / mass
xcm = (V_box * sum_xrho / N) / mass;

xrho_err = sqrt(((sum_xrho2/N)-(sum_xrho/N)^2)/N);  % Standard error in xrho
xcm_err = (V_box * xrho_err) / mass;  % Error in xcm value
ycm = (V_box * sum_yrho / N) / mass;  % ycm = (V_box * (sum_yrho / N)) / mass
yrho_err = sqrt(((sum_yrho2/N)-(sum_yrho/N)^2)/N);  % Standard error in yrho
ycm_err = (V_box * yrho_err) / mass;  % Error in ycm value
zcm = (V_box * sum_zrho / N) / mass;  % zcm = (V_box * (sum_zrho / N)) / mass
zrho_err = sqrt(((sum_zrho2/N)-(sum_zrho/N)^2)/N);  % Standard error in zrho
zcm_err = (V_box * zrho_err) / mass;  % Error in zcm value
Ixx = V_box * sum_Ixx / N;  % Estimate of moment of inertia about x-axis
Ixx_err = sqrt(((sum_Ixx2/N)-(sum_Ixx/N)^2)/N);  % Standard error in (y^2+z^2)rho
Ixx_err = V_box * Ixx_err;  % Error in moment of inertia about x-axis
Iyy = V_box * sum_Iyy / N;  % Estimate of moment of inertia about y-axis
Iyy_err = sqrt(((sum_Iyy2/N)-(sum_Iyy/N)^2)/N);  % Standard error in (x^2+z^2)rho
Iyy_err = V_box * Iyy_err;  % Error in moment of inertia about y-axis
Izz = V_box * sum_Izz / N;  % Estimate of moment of inertia about z-axis
Izz_err = sqrt(((sum_Izz2/N)-(sum_Izz/N)^2)/N);  % Standard error in (x^2+y^2)rho
Izz_err = V_box * Izz_err;  % Error in moment of inertia about z-axis

% Display the final values
fprintf('Mass of toroidal section = %.4f ± %.4f\n', mass, mass_err)
fprintf('Toroidal section COM coordinates = (%.4f ± %.4f, %.4f ± %.4f, %.4f ± %.4f)\n' ...
    , xcm, xcm_err, ycm, ycm_err, zcm, zcm_err)
fprintf('x moment of inertia of toroidal section = %.4f ± %.4f\n', Ixx, Ixx_err)
fprintf('y moment of inertia of toroidal section = %.4f ± %.4f\n', Iyy, Iyy_err)
fprintf('z moment of inertia of toroidal section = %.4f ± %.4f\n', Izz, Izz_err)

