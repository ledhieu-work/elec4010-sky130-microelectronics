# Pre-Project: CMOS Inverter Design, Simulation, Layout, DRC & LVS (SKY130)

Step-by-step instructions and verified results for the **ELEC4010** CMOS inverter (`Inverter1`) built with the open-source **SkyWater 130 nm PDK (`sky130A`)** using `Xschem`, `Ngspice`, `Magic VLSI`, and `Netgen`.

---

## 1. Prerequisites & Folder Structure

* **EDA Tools:** `Xschem`, `Ngspice`, `Magic VLSI`, `Netgen` (v1.5+)
* **PDK:** `sky130A` (configured via `$PDK_ROOT`)

```text
pre-project-cmos-inverter/
├── README.md
├── schematic/          # Inverter1.sch, Inv_test1.sch
├── layout/             # Inverter1.mag + subcell .mag files
├── simulation/         # Inverter1.spice, Inv_test1.spice
├── verification/       # Inverter1_layout.spice, comp_inv.out
└── report/             # Screenshots & LaTeX report PDF
```

---

## 2. Design Specifications

| Parameter | Value |
| :--- | :--- |
| **PDK Technology** | `sky130A` |
| **Supply Voltage ($V_{DD}$)** | `1.8 V` |
| **PMOS (`M1`)** | `sky130_fd_pr__pfet_01v8` — `W = 1 µm`, `L = 0.15 µm`, `nf = 1`, `M = 1` |
| **NMOS (`M2`)** | `sky130_fd_pr__nfet_01v8` — `W = 1 µm`, `L = 0.15 µm`, `nf = 1`, `M = 1` |
| **Ports** | `VDD`, `GND`, `A`, `VOUT` |

---

## 3. Step-by-Step Instructions

### Step 1: Schematic Capture (Xschem)
1. Create `schematic/Inverter1.sch` with `sky130_fd_pr__pfet_01v8` (`M1`) on top and `sky130_fd_pr__nfet_01v8` (`M2`) on the bottom (`W = 1`, `L = 0.15`, `nf = 1`).
2. Wire both gates to `A`, both drains to `VOUT`, PMOS source/bulk to `VDD`, and NMOS source/bulk to `GND`.
3. Enable **Simulation → LVS → LVS netlist: Top level is a .subckt** and click **Netlist** to generate `Inverter1.spice`.

![CMOS Inverter Schematic](./report/XschemDesign.png)

### Step 2: DC VTC Simulation (Ngspice)
1. Create `schematic/Inv_test1.sch` instantiating the `Inverter1` symbol with `V2 = 1.8 V` (`VDD`), `V1 = 0` (`A`), and the `sky130` `tt` corner model.
2. Add the SPICE control block:
   ```spice
   .dc V1 0 1.8 0.01
   .control
   run
   plot v(VOUT) vs v(A)
   .endc
   ```
3. Click **Netlist**, then **Simulate** to plot $V_{\text{OUT}}$ vs. $V_A$.

![DC Sweep Testbench](./report/TestDesign.png)
![DC VTC Simulation Result](./report/SimulatedResult.png)

* **Extracted DC Metrics (`tt` corner, $V_{DD} = 1.8\text{ V}$):**
  * $V_{OH} = 1.80\text{ V}$, $V_{OL} = 0.00\text{ V}$
  * $V_M \approx 0.86\text{ V}$ (slightly below $0.90\text{ V}$ because $\mu_n > \mu_p$ with equal sizing $W_p = W_n = 1\text{ }\mu\text{m}$)
  * $V_{IL} \approx 0.74\text{ V}$, $V_{IH} \approx 0.96\text{ V}$ ($NM_L \approx 0.74\text{ V}$, $NM_H \approx 0.84\text{ V}$)

### Step 3: Physical Layout (Magic VLSI)
1. Open Magic with the `sky130A` tech setup and create `layout/Inverter1.mag`.
2. Place `sky130_fd_pr__pfet_01v8` above `sky130_fd_pr__nfet_01v8` (`W = 1`, `L = 0.150`, `Fingers = 1`, `M = 1`) with guard rings enabled and facing inner guard-ring contacts disabled.

![Two-FET Placement in Magic](./report/Layout_twoFET.png)

3. Route all four nets on `met1` (width $\ge 0.14\text{ }\mu\text{m}$, spacing $\ge 0.14\text{ }\mu\text{m}$): PMOS source up to `VDD` (`ntap`), NMOS source down to `GND` (`ptap`), inner gates vertically for `A`, and right drains vertically for `VOUT`.
4. Label and create ports directly on top-cell `met1`:
   ```tcl
   label VDD c met1
   port make
   label GND c met1
   port make
   label A c met1
   port make
   label VOUT c met1
   port make
   save Inverter1.mag
   ```

![Final Physical Layout](./report/MagicLayout.png)

### Step 4: Design Rule Checking (DRC)
Run inside Magic's `tkcon`:
```tcl
drc check
drc catchup
drc count
```
* **Result:** `Total DRC errors found: 0` (`DRC=0`).

![DRC Clean Verification](./report/DRCCheck.png)

### Step 5: Extraction & LVS Verification (Netgen)
1. Remove any stale `.ext` files, then extract from Magic `tkcon`:
   ```tcl
   extract all
   ext2spice lvs
   ext2spice -o Inverter1_layout.spice
   ```
2. Run Netgen in batch mode:
   ```bash
   netgen -batch lvs \
     "Inverter1_layout.spice Inverter1" \
     "../simulation/Inverter1.spice Inverter1" \
     "$PDK_ROOT/sky130A/libs.tech/netgen/sky130A_setup.tcl" \
     comp_inv.out
   ```
* **Result:** `Cell pin lists are equivalent.` / **`Final result: Circuits match uniquely.`** (2 devices, 4 nets, 4 matched ports: `VDD`, `GND`, `A`, `VOUT`).

![Netgen LVS Pass](./report/LVSCheck.png)
