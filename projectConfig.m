function cfg = projectConfig()
%PROJECTCONFIG All inputs of the project in one place, in SI units.
cfg.length = 1.0;              % slab thickness, m
cfg.alpha = 1e-4;              % thermal diffusivity, m^2/s
cfg.endTime = 600;             % s
cfg.dt = 1;                    % s
cfg.gridPoints = [11 21 41];   % for the grid study
end
