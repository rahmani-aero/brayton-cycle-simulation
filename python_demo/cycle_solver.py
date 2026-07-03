# cycle_solver.py
"""
Turbojet Brayton Cycle Solver (Python version)
Author: Reza Rahmani
Version: 1.0

This module computes the performance of a simple turbojet using Brayton cycle analysis with constant gas properties.
Outputs include specific thrust, TSFC, and efficiencies.
"""

import numpy as np

# -----------------------------------
# Gas properties (constant)
# -----------------------------------
def gasprops(T=None):
    """
    Returns constant gas properties.
    For now, cp and gamma are fixed.
    """
    R = 287.0     # J/kg-K
    cp = 1004.0   # J/kg-K
    gamma = 1.4
    return cp, gamma, R

# -----------------------------------
# Isentropic relations
# -----------------------------------
def to_total(T, p, M, gamma):
    """Static -> total temperature and pressure"""
    Tt = T * (1 + (gamma - 1) / 2 * M**2)
    pt = p * (1 + (gamma - 1) / 2 * M**2) ** (gamma / (gamma - 1))
    return Tt, pt

def tau_from_pi(pi, gamma):
    """Temperature ratio from pressure ratio"""
    return pi ** ((gamma - 1) / gamma)

def pi_from_tau(tau, gamma):
    """Pressure ratio from temperature ratio"""
    return tau ** (gamma / (gamma -1))

# ------------------------------------
# Nozzle caculation
# ------------------------------------
def nozzle_calc(pt5, Tt5, p0, gamma, cp, eta_n):
    """
    Compute nozzle exit velocity and conditions.
    Returns dict with Ve, pe, Me, choked flag.
    """
    # Critical pressure ratio for choking
    pcrit_ratio = ((gamma + 1) / 2) ** (gamma / (gamma - 1))
    choked = (pt5 / p0) >= pcrit_ratio

    if choked:
        Me = 1.0
        Te_is = Tt5 * 2 / (gamma + 1)
        pe = pt5 / pcrit_ratio
    else:
        pe = p0
        Te_is = Tt5 * (pe / pt5) ** ((gamma - 1) / gamma)
        Me = np.sqrt(2 / (gamma - 1) * ((Tt5 / Te_is) - 1))
    # Ideal temp drop -> KE with nozzle efficiency
    Ve = np.sqrt(2 * eta_n * cp * (Tt5 - Te_is))
    return {"Ve": Ve, "Te": Te_is, "pe": pe, "Me": Me, "choked": choked}

# ---------------------------------------
# Cycle solver
# ---------------------------------------
def cycle_solver(params):
    """
    Main turbojet Brayton cycle solver.
    Input: params(dict of inputs)
    Output: res(dict of results)
    """
    # Unpack
    T0 = params["T0"]; p0 = params["p0"]; M0 = params["M0"]
    pi_c = params["pi_c"]; eta_c = params["eta_c"]
    pi_d = params["pi_d"]; pi_b = params["pi_b"]; eta_b = params["eta_b"]
    Tt4 = params["Tt4"]; eta_t = params["eta_t"]; eta_m = params["eta_m"]
    eta_n = params["eta_n"]; hPR = params["hPR"]
    
    # Gas props
    cp, gamma, R = gasprops()

    # 0 -> total
    Tt0, pt0, = to_total(T0, p0, M0, gamma)

    # Diffuser
    pt2 = pi_d * pt0
    Tt2 = Tt0

    # Compressor
    pt3 = pt2 * pi_c
    tau_c = tau_from_pi(pi_c, gamma)
    Tt3s = Tt2 * tau_c
    Tt3 = Tt2 + (Tt3s - Tt2) / eta_c

    # Combustor
    pt4 = pt3 * pi_b
    f = cp * (Tt4 - Tt3) / (eta_b * hPR)

    # Turbine (power balance)
    Tt5 = Tt4 - (Tt3 - Tt2) / (eta_m * (1 + f))
    Tt5s = Tt4 - (Tt4 - Tt5) / eta_t
    tau_t_is = Tt5s / Tt4
    pi_t = pi_from_tau(tau_t_is, gamma)
    pt5 = pt4 * pi_t

    # Nozzle
    nz = nozzle_calc(pt5, Tt5, p0, gamma, cp, eta_n)
    Ve = nz["Ve"]; pe = nz["pe"]

    # Flight speed
    a0 =  np.sqrt(gamma * R * T0)
    V0 = M0 * a0

    # Specific thrust
    Fsp = (1 + f) * Ve - V0

    # TSFC
    TSFC = f / Fsp  # [kg/(N*s)]

    # Efficiencies
    eta_th = (((1 + f) * Ve**2 - V0**2) / 2) / (f * hPR)
    eta_p = (2 * V0) / (Ve + V0) if (Ve + V0) > 0 else np.nan
    eta_o = eta_th * eta_p

    return {
        "stations": {
            "Tt0": Tt0, "pt0": pt0,
            "Tt2": Tt2, "pt2": pt2,
            "Tt3": Tt3, "pt3": pt3,
            "Tt4": Tt4, "pt4": pt4,
            "Tt5": Tt5, "pt5": pt5,
            "pe": pe
        },
        "f": f,
        "Ve": Ve,
        "V0": V0,
        "Fsp": Fsp,
        "TSFC": TSFC,
        "eta": {"thermal": eta_th, "propulsive": eta_p, "overall": eta_o},
        "nozzle": nz,
        "inputs": params
    }