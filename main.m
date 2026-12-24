%MAIN Run the whole project and write everything to the results folder.
clear; clc;
root = fileparts(mfilename('fullpath'));
addpath(fullfile(root, 'src'));
outDir = fullfile(root, 'results');
if ~exist(outDir, 'dir')
    mkdir(outDir);
end

cfg = projectConfig();
study = gridStudy(cfg);

fid = fopen(fullfile(outDir, 'grid_study.csv'), 'w');
fprintf(fid, 'points,spacing_m,max_error_degC,order\n');
fprintf(fid, '%d,%.6g,%.6e,%.3f\n', study');
fclose(fid);

n = min(cfg.gridPoints);
[x, T] = solveHeat1d(n, cfg.length, cfg.alpha, cfg.endTime, cfg.dt);
xFine = linspace(0, cfg.length, 200)';

fig = figure('Visible', 'off', 'Position', [100 100 900 360]);
subplot(1, 2, 1);
plot(xFine, exactSolution(xFine, cfg.endTime, cfg.length, cfg.alpha), '-', x, T, 'o');
xlabel('x (m)'); ylabel('T (degC)');
title(sprintf('Temperature at t = %g s', cfg.endTime));
legend('Analytical', sprintf('Numerical, %d points', n), 'Location', 'south');
grid on;
subplot(1, 2, 2);
loglog(study(:, 2), study(:, 3), 'o-');
xlabel('Grid spacing (m)'); ylabel('Maximum error (degC)');
title('Grid study');
grid on;
print(fig, fullfile(outDir, 'validation.png'), '-dpng', '-r150');
close(fig);

% Record the version and toolboxes, so others can repeat the run.
v = ver;
fid = fopen(fullfile(outDir, 'versions.txt'), 'w');
for k = 1:numel(v)
    fprintf(fid, '%s %s\n', v(k).Name, v(k).Version);
end
fclose(fid);

fprintf('%6d points  max error = %.3e  order = %.2f\n', study(:, [1 3 4])');
