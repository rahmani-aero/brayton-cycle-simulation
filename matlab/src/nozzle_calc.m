function out = nozzle_calc(pt5, Tt5, p0, gamma, cp, eta_n)
% nozzle_calc.m - Nozzle performance (choked / unchoked)
% Version: v1.0
% Inputs: pt5, Tt5 (nozzle inlet total), ambient p0, gas (gamma, cp), eta_n
% Outputs: Ve, Te (ideal static), pe, Me, choked flag
% Critical pressure ratio for choking (pt/pe_crit)
pcrit_ratio = ((gamma+1)/2)^(gamma/(gamma-1));
choked = (pt5/p0) >= pcrit_ratio;
if choked
    % Perfectly expanded to critical pressure at Me=1
    pe = pt5/pcrit_ratio;
    Te_is = Tt5 * 2/(gamma+1);
    Me = 1.0;
else
    %Isentropic expansion to ambient
    pe = p0;
    Te_is = Tt5 * (pe/pt5)^((gamma-1)/gamma);
    Me = sqrt(2/(gamma-1) * (Tt5/Te_is - 1));
end
% Nozzle efficiency converts ideal temperature drop to kinetic energy
Ve = sqrt(2 * eta_n * cp * (Tt5 - Te_is));
out = struct('Ve', Ve, 'Te', Te_is, 'pe', pe, 'Me', Me, 'choked', choked, 'pcrit_ratio', pcrit_ratio);
end