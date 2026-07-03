function sweep_Mach(base_params, vec_M0, outdir)
% sweep_Mach.m - Flight Mach number sweep
% Version: v1.0

if ~exist(outdir, 'dir'), mkdir(outdir); end
figdir = fullfile(outdir, 'figures'); if ~exist(figdir, 'dir'), mkdir(figdir); end
csvdir = fullfile(outdir, 'csv');
if ~exist(csvdir, 'dir'), mkdir(csvdir); end

n = numel(vec_M0);
Fsp = zeros(n,1);
TSFC = zeros(n,1);
eta_o = zeros(n,1);

for i=1:n
    P = base_params; P.M0 = vec_M0(i);
    R = cycle_solver(P);
    Fsp(i) = R.Fsp;
    TSFC(i) = R.TSFC;
    eta_o(i) = R.eta.overall;
end

T = table(vec_M0(:), Fsp, TSFC, 1e6*TSFC, TSFC*3600*2.20462, eta_o, ...
    'VariableNames', {'M0', 'Fsp', 'TSFC_SI', 'TSFC_mgNs', 'TSFC_lb_lbf_hr', 'eta_overall'});
writetable(T, fullfile(csvdir, 'sweep_Mach.csv'));

figure; plot(vec_M0, Fsp, 'o-');
xlabel('M_0'); ylabel('Specific Thrust [N.s/kg]'); title('Fsp vs M_0'); grid on;
exportgraphics(gcf, fullfile(figdir, 'Fsp_vs_M0.png'), 'Resolution', 300);

figure; plot(vec_M0, TSFC, 'o-');
xlabel('M_0'); ylabel('TSFC [kg/N/s]'); title('TSFC vs M_0'); grid on;
exportgraphics(gcf, fullfile(figdir, 'TSFC_ vs_ M_0.png'), 'Resolution', 300);

figure; plot(vec_M0, eta_o, 'o-');
xlabel('M_0'); ylabel('\\eta_{overall}'); title('\\eta_{overall} vs M_0'); grid on;
exportgraphics(gcf, fullfile(figdir, 'eta_overall_vs_M0.png'), 'Resolution', 300);
end
