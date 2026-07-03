function tau = tau_from_pi(pi_in, gamma)
% tau_from_pi.m - Temperature ratio from pressure ratio
% version; v1.0
% Prevent negatives or zeros
if pi_in <= 0
        error('tau_from_pi: pi must be > 0');
end
tau = pi_in^((gamma-1)/gamma);
end