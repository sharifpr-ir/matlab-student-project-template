function T = exactSolution(x, t, L, alpha)
%EXACTSOLUTION Analytical solution for the initial profile sin(pi*x/L).
T = exp(-alpha * (pi / L)^2 * t) * sin(pi * x / L);
end
