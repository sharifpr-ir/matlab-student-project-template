function result = gridStudy(cfg)
%GRIDSTUDY Rows of [points, spacing (m), maximum error (degC), order].
%   The order of the first row is NaN, because it needs two grids.
count = numel(cfg.gridPoints);
result = nan(count, 4);
for k = 1:count
    n = cfg.gridPoints(k);
    [x, T] = solveHeat1d(n, cfg.length, cfg.alpha, cfg.endTime, cfg.dt);
    reference = exactSolution(x, cfg.endTime, cfg.length, cfg.alpha);
    result(k, 1:3) = [n, cfg.length / (n - 1), max(abs(T - reference))];
    if k > 1
        result(k, 4) = log(result(k-1, 3) / result(k, 3)) / ...
            log(result(k-1, 2) / result(k, 2));
    end
end
end
