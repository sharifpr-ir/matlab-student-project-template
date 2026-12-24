%RUNTESTS Quick checks. Run this before you deliver the project.
root = fileparts(fileparts(mfilename('fullpath')));
addpath(root, fullfile(root, 'src'));
cfg = projectConfig();

study = gridStudy(cfg);
assert(study(end, 3) < 1e-3, 'Error on the finest grid is too large.');
assert(all(abs(study(2:end, 4) - 2) < 0.1), 'The method is not second order.');

[~, T] = solveHeat1d(21, cfg.length, cfg.alpha, cfg.endTime, cfg.dt);
assert(T(1) == 0 && T(end) == 0, 'Boundary values changed.');

rejected = false;
try
    solveHeat1d(21, 1, 1e-4, 10, 3);
catch err
    rejected = strcmp(err.identifier, 'project:badTimeStep');
end
assert(rejected, 'A bad time step was accepted.');

disp('All 4 checks passed.');
