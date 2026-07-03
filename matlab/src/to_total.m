function [Tt, pt] = to_total(T, p, M, gamma)
% to_total.m - Static to total conditions for isentropic flow
% version: v1.0
Tt = T * (1 + (gamma-1)/2 * M^2);
pt = p * (1 + (gamma-1)/2 * M^2)^(gamma/(gamma-1));
end