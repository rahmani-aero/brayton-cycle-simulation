# Turbojet Brayton Cycle - MATLAB & Python
This project models a **turbojet engine** based on the **ideal Brayton cycle**.
It was developed as modular and reproducible framework for  educational and research purposes.  
The **main implementation** is in **MATLAB** (fully modular, with parametric sweeps, figures, and csv outputs).  
A lightweight **Python demo** is included for validation, visualization, and comparison.

---

## 📂 Project Structure
```bash
turbojet_brayton_cycle/
├── matlab/
│	└── src
├── python_demo/
│	├── cycle_solver.py
│	├── notebook.ipynb
│	├── README.md
│	└── figures/
├── results/
├── README.md
└── report/
	└── report.pdf

```
---

## 🚀 Features
- Complete ** Brayton cycle turbojet model** (diffuser, compressor, combuster, turbine, nozzle).
- Calculates:
    - Specific thrust
    - Thrust specific fuel consumption (TSFC)
    - Thermal, propulsive, and overall efficiencies
- Parametric sweeps:
    - Compressor pressure ratio (π_c)
    - Flight Mach number (M_0)
- Automatic export of:
    - CSV data tables
    - High-quality plots (PNG, 300, dpi)
- Report-ready workflow

---

## 🔧 How to Run
### MATLAB
1. Open MATLAB and set the current folder to:
`turbojet_brayton_cycle/matlab/src/`
2. Run the demo script:
```matlab
demo_run
```
3. Rsults(CSV + plots) will be saved in:
`turbojet_brayton_cycle/results/matlab_results`
### Python
1. Open the notebook in Jupyter:
`jupyter notebook python_demo/notebook.ipynb`
Or run it directly in VS code with the Jupyter extension.
2. Generated plots will be saved under:
`turbojet_brayton_cycle/python_demo/figures/`
And CSVs
`turbojet_brayton_cycle/results/python_results`

---

## 📊 Results
- MATLAB implementation: main source of results (full parametric sweeps).
- Python demo: validates consistency with MATLAB outputs.

---

## 📑 Report
A detailed technical report is available in PDF format:
`report/report.pdf`
The report covers:
- Background on the Brayton cycle
- Assumptions and input parameters
- Governing equations
- MATLAB results
- Python results
- Conclusions

---

## 📄 Notes
- Constant gas properties are used for simplicity.
    -> A variable-property extension is planned as a future enhancement.
- Pressure thrust is neglected by default; optional extension is provided
- Results are representative of a simple turbojet, not a real engine design.

---

### 👤 Author

Reza Rahmani  
📧 r.rahmani.eng@gmail.com  
🌐
[LinkedIn](https://www.linkedin.com/in/rahmani-aero/)

---

### 📄 License

This project is released for academic and educational purposes only.  
Any commercial use, redistribution, publication, or reuse on public platforms **requires prior written permission** from the author.

---

### 📚 Citation

If you use this project, please cite it as:

Reza Rahmani. _"Turbojet Brayton Cycle"_, GitHub, 2025. [GitHub Repository](https://github.com/rahmani-aero/brayton-cycle-simulation.git)