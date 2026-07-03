function sweep_pc(base_params, vec_pi_c, outdir)
% sweep_pc.m - Compressor pressure ratio sweep
% Version: v1.0

if ~exist(outdir, 'dir'), mkdir(outdir); end
figdir = fullfile(outdir, 'figures'); if ~exist(figdir, 'dir'), mkdir(figdir);  end
csvdir = fullfile(outdir, 'csv');
if ~exist(csvdir, 'dir'), mkdir(csvdir); end

n = numel(vec_pi_c);
Fsp = zeros(n,1);
TSFC = zeros(n,1);
eta_o = zeros(n,1);

for i=1:n
    P = base_params; P.pi_c = vec_pi_c(i);
    R = cycle_solver(P);
    Fsp(i) = R.Fsp;
    TSFC(i) = R.TSFC;
    eta_o(i) = R.eta.overall;
end 

T = table(vec_pi_c(:), Fsp, TSFC, 1e6*TSFC, TSFC*3600*2.20462, eta_o, ...
    'VariableNames', {'pi_c', 'Fsp', 'TSFC_SI', 'TSFC_mgNs', 'TSFC_lb_lbf_hr', 'eta_overall'});
writetable(T, fullfile(csvdir, 'sweep_pc.csv'));

figure; plot(vec_pi_c, Fsp, 'o-');
xlabel('\\pi_c'); ylabel('Specific Thrust [N.s/kg]'); title('Fsp vs \\pi_c'); grid on;
exportgraphics(gcf, fullfile(figdir, 'Fsp_vs_pi_c.png'), 'Resolution', 300);

figure; plot(vec_pi_c, TSFC, 'o-');
xlabel('\\pi_c'); ylabel('TSFC [kg/N/s]'); title('TSFC vs \\pi_c'); grid on;
exportgraphics(gcf, fullfile(figdir, 'TSFC_vs_pi_c.png'), 'Resolution', 300);

figure; plot(vec_pi_c, eta_o, 'o-');
xlabel('\\pi_c'); ylabel('\\eta_{overall}'); title('\\eta_{overall} vs \\pi_c'); grid on;
exportgraphics(gcf, fullfile(figdir, 'eta_overall_vs_pi_c.png'), 'Resolution', 300);
end