# IIR Filter Analyzer

A Lazarus/Free Pascal GUI application for designing and visualizing **second-order IIR (Infinite Impulse Response) digital filters**. Supports four filter types — LPF, HPF, BSF, and BPF — with interactive pole-zero placement on the Z-plane, real-time frequency response plots, and noisy signal filtering.

---

## Overview

All four filters share the same **second-order biquad denominator** derived from a conjugate pole pair at `r·e^(±jθ)`:

```
Denominator: 1 - 2r·cos(θ)·z⁻¹ + r²·z⁻²
```

The numerator differs per filter type, placing zeros at specific points on the unit circle to shape the passband:

| Filter | Numerator               | Zeros at            | Characteristic           |
|--------|-------------------------|---------------------|--------------------------|
| LPF    | `(1 + z⁻¹)²`           | z = −1 (Nyquist)    | Lowpass, DC passthrough  |
| HPF    | `(1 − z⁻¹)²`           | z = +1 (DC)         | Highpass, Nyquist pass   |
| BSF    | `1 − 2cos(θ)z⁻¹ + z⁻²` | `e^(±jθ)` on circle | Notch at frequency θ     |
| BPF    | `1 − z⁻²`              | z = ±1 (DC+Nyquist) | Bandpass around θ        |

The pole angle `θ` and radius `r` are set interactively via TrackBars. Stability requires `r < 1` (poles strictly inside the unit circle).

---

## Features

- **Z-plane pole-zero plot** (Chart 1) with live update as TrackBars change
  - Unit circle drawn on startup
  - Conjugate pole pair shown as arrows from origin
  - Zeros placed per filter type selection (RadioButtons)
- **Input signal generator** (Button 1): composite sinusoid + Gaussian noise
  - Two independently configurable sinusoidal components (amplitude, frequency)
  - Gaussian noise (configurable mean and standard deviation)
  - Plots: clean sinusoid (Chart 2), noise signal (Chart 3), mixed input (Chart 4)
- **Filter execution** (Button 2 / TrackBar 3): applies selected IIR filter to the input
  - Time-domain filter output (Chart 5)
  - Magnitude response in linear scale (Chart 6, 0 to fs/2)
  - Phase response in degrees vs. normalized angular frequency (Chart 7)
  - Cutoff frequency indicator (constant line on Chart 6)
- **Cutoff frequency display**: Edit8 shows computed cutoff frequency in Hz

---

## Filter Difference Equations

**LPF:**
```
y[n] = x[n] + 2x[n-1] + x[n-2] + 2r·cos(θ)·y[n-1] - r²·y[n-2]
```

**HPF:**
```
y[n] = x[n] - 2x[n-1] + x[n-2] + 2r·cos(θ)·y[n-1] - r²·y[n-2]
```

**BSF:**
```
y[n] = x[n] - 2cos(θ)·x[n-1] + x[n-2] + 2r·cos(θ)·y[n-1] - r²·y[n-2]
```

**BPF:**
```
y[n] = x[n] - x[n-2] + 2r·cos(θ)·y[n-1] - r²·y[n-2]
```

---

## Prerequisites

| Requirement | Notes |
|---|---|
| [Lazarus IDE](https://www.lazarus-ide.org/) | Object Pascal / FPC |
| Free Pascal Compiler (FPC) | `{$mode objfpc}{$H+}` |
| TAChart package | Ships with Lazarus by default |
| `math` unit | For `arctan2`, `power`, `sqr`, `randg` |
| `ExtCtrls` unit | For `TRadioButton`, layout controls |

No external dependencies required.

---

## Usage

### Step 1 — Generate Input Signal

Fill in the signal parameters and click **Generate Signal**:

| Field | Description |
|---|---|
| Edit1 | Frequency of sinusoid 1 (Hz) |
| Edit2 | Frequency of sinusoid 2 (Hz) |
| Edit3 | Amplitude of sinusoid 1 |
| Edit4 | Amplitude of sinusoid 2 |
| Edit5 | Gaussian noise mean |
| Edit6 | Gaussian noise standard deviation |
| Edit7 | Sample rate `fs` (Hz) |

### Step 2 — Configure Filter

- Select filter type: **LPF / HPF / BSF / BPF** via RadioButtons
- Adjust **TrackBar1** → pole radius `r` (0.0 – 1.0, step 0.1). Keep `r < 1` for stability
- Adjust **TrackBar2** → pole angle `θ` in degrees
- Alternatively, use **TrackBar3** to set cutoff frequency directly in Hz (auto-converts to `θ`)

### Step 3 — Apply Filter

Click **Apply Filter** (Button 2) or move TrackBar 3 to run the selected filter and update all response charts.

---

## Project Structure

```
.
├── unit1.pas       # Main form logic: frequency response, impulse, output
├── unit1.frm       # Lazarus form definition (linked via {$R *.frm})
├── *.ctpr          # Lazarus project file
├── *.ctps          # Lazarus project file
├── *.ppr           # Lazarus project file
├── project1.exe    # Application
└── README.md
```

---

## Author

**Windy Deftia M**  
Created in: 2018

Biomedical Engineering  
Institut Teknologi Sepuluh Nopember (ITS)
