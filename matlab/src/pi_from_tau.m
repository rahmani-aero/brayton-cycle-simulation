function pi_out = pi_from_tau(tau, gamma)
% pi_from_tau.m - Pressure ratio from tempreture ratio
% Version: v1.0
% Prevent negative or zeros
if tau <= 0
        error('pi_from_tau: tau must be > 0');
end
pi_out = tau^(gamma/(gamma-1));
end