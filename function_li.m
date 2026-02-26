addpath("./src/");
clear;

% --- Setup ---
% Using y = log10(x)
x_vals = [1, 10, 100, 1000]
y_vals = [0, 1, 2, 3];       

%converting to logarithmic values
x_log = log10(x_vals);

% --- Apply Method ---
poly_coeffs = Function_Lagrance_Interpolation(x_log, y_vals);

% --- Display Results ---
disp('polynomial coefficients');
disp(poly_coeffs);

% --- Visualizations ---
target_x = 50;
y_new = polyval(poly_coeffs, log10(target_x));
fprintf('The value at x=50 is %.4f\n', y_new);

% --- Plot ---
x_range = linspace(min(x_vals), max(x_vals), 500);
x_plot_log = log10(x_range);
y_range = polyval(poly_coeffs, x_plot_log);

figure;
plot(x_vals, y_vals, 'ro', 'MarkerSize', 8, 'LineWidth', 2); % Original points
hold on;
plot(x_range, y_range, 'b-', 'LineWidth', 1.5);    % Lagrange curve

grid on;
xlabel('Original X values');
ylabel('Y values');
title('Lagrange Interpolation log(x)');
legend('Data Points', 'Lagrange Polynomial Fit');