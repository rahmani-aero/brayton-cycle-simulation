# Python Demo: Turbojet Brayton Cycle
This folder contains a **Python demonstration** of the turbojet Brayton cycle model.
It serves as a validation and lightweight version of the main MATLAB implementation.
---
## Contents
- `cycle_solver.py` -> Core solver functions (thermodynamic relations and cycle analysis).
- `notebook.ipynb` -> Jupyter Notebook for running parameter sweeps and generating plot.
- `figures/` -> High-resolution plots generated from the notebook.
---

## How to Run
### 1.Run the notebook
open the notebook in Jupyter:
```bash
jupyter notebook notebook.ipynb
```
or run it directly in VS Code with the Jupyter extension.
### 2. To use solver as a standalone Python script, import it in your code:
```bash
from cycle_solver import cycle_solver
```
### 3. Generated plots will be saved automaticlly in the figures/ directory.
---

## Notes
• This is simplified version of the MATLAB solver.
• Results (specific thrust, TSFC, efficiencies) are consistent with the MATLAB implementation.
• Intended for reproducibility, data export, and visualization in a modern workflow.

---

### 👤 Author

Reza Rahmani  
📧 r.rahmani.eng@gmail.com  
🌐
[LinkedIn]()

---

### 📄 License

This project is released for academic and educational purposes only.  
Any commercial use, redistribution, publication, or reuse on public platforms **requires prior written permission** from the author.

---

### 📚 Citation

If you use this project, please cite it as:

Reza Rahmani. _"Turbojet Brayton Cycle"_, GitHub, 2025. [GitHub Repository]()

