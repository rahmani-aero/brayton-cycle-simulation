from cycle_solver import cycle_solver

# Define base params
P = {
    "T0": 288, "p0": 101325, "M0": 0.0,
    "pi_c": 10, "eta_c": 0.85,
    "pi_d": 0.98, "pi_b": 0.95, "eta_b": 0.98,
    "Tt4": 1400, "eta_t": 0.88, "eta_m": 0.99,
    "eta_n": 0.96, "hPR": 43e6
    }

R = cycle_solver(P)
print("Specific Thrust:", R["Fsp"])
print("TSFC [kg/N/s]:", R["TSFC"])
print("Thermal Efficiency:", R["eta"]["thermal"])
print("Overall Efficiency:", R["eta"]["overall"])