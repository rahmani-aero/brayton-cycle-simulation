function demo_run()
% demo_run.m - One-point run + sweeps + sanity checks
% Version: v1.0

clc; % CommandWindow

% Base params (reasonable student-level turbojet)
P = struct();
P.T0 = 288; P.p0 = 101325; P.M0 = 0.0;
% Ambient
P.pi_d = 0.98;
% Diffuser total oressure ratio (<1)
P.pi_c = 10; P.eta_c = 0.85;
% Compressor
P.pi_b = 0.95; P.eta_b = 0.98;
P.Tt4 = 1400; % Combustor (TIT)
P.eta_t = 0.88; P.eta_m = 0.99;
P.eta_n = 0.96; % Turbine/mech/nozzle
P.hPR = 43e6; % Jet-A heating value (J/kg)

% Optional: enable for pressure-thrust term demo
% P.A_e = 0.012; % m^2 (example)
% P.mdot_a = 20; % kg/s (example)

% Solve one operating point
R = cycle_solver(P);

% Sanity checks: ballparks (not strict)
fprintf('--- Sanity checks ---\n');
fprintf('f = %.4f (expected ~0.01-0.04 for Tt4=1400K)\n', R.f);
fprintf('Fsp = %.2f N.s/kg\n', R.Fsp);
fprintf('TSFC = %.5f kg/N/s (%.1f mg/N/s, %.2f lbm/lbf/hr)\n', ...
    R.TSFC, 1e6*R.TSFC, R.TSFC*3600*2.20462);
fprintf('Nozzle choked? %d (1=yes, 0=no). pe=%.0f Pa\n', ...
    R.nozzle.choked, R.nozzle.pe);

% Save point CSVs
cycle_plots(R, fullfile('results', 'point_case'));

% Sweeps
vec_pc = 4:2:20; sweep_pc(P, vec_pc, fullfile('results', 'sweep_pc'));
vec_M = 0:0.1:0.9; sweep_Mach(P, vec_M, fullfile('results', 'sweep_Mach'));
end 