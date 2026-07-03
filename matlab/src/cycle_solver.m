function res = cycle_solver(params)
% cycle_solver.m - Turbojet Brayton single-pint solver
% Version: v1.0
% Required fields in params:
% T0, p0, M0, pi_d, pi_c, eta_c, pi_b, eta_b, Tt4, eta_t, eta_m, eta_n, hPR
% Optional: A_e (m^2), mdot_a (kg/s) for pressure thrust term
% Gas properties (constamt for now)
[cp, gamma, R] = gasprops(params.T0);
% 0 -> total
[Tt0, pt0] = to_total(params.T0, params.p0, params.M0, gamma);

% Diffuser (total pressure loss via pi_d < 1)
pt2 = params.pi_d * pt0;
Tt2 = Tt0; %adiabatic diffuser - no total temperature loss

% Compressor
pt3 = pt2 * params.pi_c;
tau_c = tau_from_pi(params.pi_c, gamma);
Tt3s = Tt2 * tau_c;
Tt3 = Tt2 + (Tt3s - Tt2)/params.eta_c; % eta_c = (Tt3s-Tt2)/(Tt3-Tt2)

% Combuster (pressure loss pi_b < 1)
pt4 = pt3 * params.pi_b;
Tt4 = params.Tt4;
% more accurate f: (1+f)cpTt4 = cpTt3 + f eta_b hPR -> f(eta_b hPR - cp
% Tt4) = cp(Tt4-Tt3)
den = params.eta_b*params.hPR - cp*Tt4;
if den <= 0
    f = cp*(Tt4 - Tt3)/(params.eta_b*params.hPR); % fallback simple
else
    f = cp*(Tt4 - Tt3)/den;
end

% Turbine: power balance to drive compressor (includes mechanical efficiency)
Tt5 = Tt4 - (Tt3 - Tt2)/(params.eta_m*(1+f));
% Turbine efficiency maps temperature drop to pressure ratio
Tt5s = Tt4 - (Tt4 - Tt5)/params.eta_t; % eta_t = (T4-T5)/(T4-T5s)
tau_t_is = Tt5s / Tt4;
pi_t = pi_from_tau(tau_t_is, gamma);
pt5 = pt4 * pi_t;

% Nozzle
nz = nozzle_calc(pt5, Tt5, params.p0, gamma, cp, params.eta_n);
Ve = nz.Ve; pe = nz.pe;

% Flight speed
a0 = sqrt(gamma*R*params.T0);
V0 = params.M0 * a0;

% Specific thrust (n.s/kg_air). Optional pressure thrust term.
if isfield(params, 'A_e') && isfield(params, 'mdot_a') ...
        && ~isempty(params.A_e) && ~isempty(params.mdot_a)
    pressure_term = (pe - params.p0) * params.A_e / params.mdot_a;
    Fsp = ((1+f)*Ve - V0) + pressure_term;
else
    pressure_term = 0;
    Fsp = (1+f)*Ve - V0;
end

%TSFC (kg/N/s)
TSFC = f / Fsp;

% Efficiencies
jet_power = ((1+f)*Ve^2 - V0^2)/2; % per kg_air
fuel_power = f * params.hPR;
% chemical (not burner_adjusted)
eta_th = jet_power / fuel_power;
if V0 > 0
    eta_p = (2*V0) / (Ve + V0);
% approx. (perfectly expanded)
else
    eta_p = 0;
end
eta_o = eta_th * eta_p;

% Pack
S = struct( ...
    'Tt0', Tt0, 'pt0', pt0, ...
    'Tt2', Tt2, 'pt2', pt2, ...
    'Tt3', Tt3, 'pt3', pt3, ...
    'Tt4', Tt4, 'pt4', pt4, ...
    'Tt5', Tt5, 'pt5', pt5, ...
    'pe', pe);
res = struct();
res.stations = S;
res.f = f;
res.Ve = Ve;
res.V0 = V0;
res.Fsp = Fsp;
res.pressure_term = pressure_term;
res.TSFC = TSFC;
res.eta = struct('thermal', eta_th, 'propulsive', eta_p, 'overall', eta_o);
res.nozzle = nz;
res.inputs = params;
end