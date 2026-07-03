function cycle_plots(res, outdir)
% cycle_plots.m - Save point summary CSV (+ console print)
% Version: v1.0

if ~exist(outdir, 'dir'), mkdir(outdir); end
figdir = fullfile(outdir, 'figures'); if ~exist(figdir,'dir'), mkdir(figdir); end
csvdir = fullfile(outdir, 'csv');
if ~exist(csvdir, 'dir'), mkdir(csvdir); end

E = res.eta;
TSFC_mgNs = 1e6 * res.TSFC;
TSFC_lb_lbf_hr = 3600 * 2.20462 * res.TSFC;

T = table(res.inputs.pi_c, res.inputs.M0, res.Fsp, res.pressure_term, ...
    res.TSFC, TSFC_mgNs, TSFC_lb_lbf_hr, ...
    E.thermal, E.propulsive, E.overall, ...
    'VariableNames', {'pi_c', 'M0', 'Fsp', 'pressure_term', 'TSFC_SI', ...
    'TSFC_mgNs', 'TSFC_lb_lbf_hr', 'eta_th', 'eta_p', 'eta_o'});

writetable(T, fullfile(csvdir, 'point_summary.csv'));

% Save station totals (for report/ reproducibility)
S = res.stations;
Station = ["0t"; "2t"; "3t"; "4t"; "5t"; "9"];
Tt = [S.Tt0; S.Tt2; S.Tt3; S.Tt4; S.Tt5; NaN];
pt = [S.pt0; S.pt2; S.pt3; S.pt4; S.pt5; res.nozzle.pe];
StationsTbl = table(Station, Tt, pt);
writetable(StationsTbl, fullfile(csvdir, 'Stations_total.csv'));

% Console log
disp('--- Point Summary ---');
disp(T);
end