function [x, T] = solveHeat1d(n, L, alpha, endTime, dt)
%SOLVEHEAT1D Transient conduction in a slab, both ends held at 0 degC.
%   [x, T] = SOLVEHEAT1D(n, L, alpha, endTime, dt) uses Crank-Nicolson on n
%   grid points. Replace this file with your own model, and keep the pattern:
%   numbers in, arrays out, no plotting and no file access.
if n < 3
    error('project:gridTooSmall', 'n must be at least 3.');
end
steps = round(endTime / dt);
if steps < 1 || abs(steps * dt - endTime) > 1e-9 * endTime
    error('project:badTimeStep', 'endTime must be a whole number of time steps.');
end

x = linspace(0, L, n)';
T = sin(pi * x / L);
r = alpha * dt / (2 * (x(2) - x(1))^2);

% Only the inner points are unknown; the two ends stay at zero.
m = n - 2;
e = ones(m, 1);
D = spdiags([e, -2 * e, e], -1:1, m, m);
A = speye(m) - r * D;
B = speye(m) + r * D;
inner = T(2:end-1);
for k = 1:steps
    inner = A \ (B * inner);
end
T(2:end-1) = inner;
T([1, end]) = 0;
end
