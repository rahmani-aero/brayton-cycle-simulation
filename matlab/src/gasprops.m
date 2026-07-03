function [cp, gamma, R] = gasprops(~)
% gasprops.m - Gas properties (constant version)
% version: v1.0
% Returns constant values for air. Upgradeable to T-dependent later.
R = 287;       % J/kg-K
cp = 1004;     % J/kg-K
gamma = 1.4;   % dimensionless
end