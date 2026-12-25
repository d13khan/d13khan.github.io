[← Featured portfolio](../../README.md)

# Engineering journey: experiments and analysis

Toronto Metropolitan University | Aerospace Engineering

[Browse the recovered MATLAB engineering utilities](../matlab-recovery/).

This collection documents engineering experiments, computational studies and lessons from my undergraduate work. Featured design projects are maintained separately in the [interactive portfolio](https://d13khan.github.io/).

## Spring 2024 — Materials characterization: alloy cooling curve
**MTL200 · Materials science · Coursework data analysis**

The materials-laboratory dataset contains 99 temperature readings for an unidentified alloy, sampled at 30-second intervals from 0 to 2,940 s. Plotting the series reveals a change in the cooling response.

![Annotated cooling curve: temperature versus elapsed time.](alloy-cooling.svg)

| Observation | Value |
|---|---:|
| Initial temperature | 267.0 °C |
| Local minimum | 177.6 °C at 2,550 s |
| Subsequent local maximum | 183.2 °C at 2,700 s |
| Temperature rebound | 5.6 °C |

**Engineering takeaway:** The temperature rebound and short thermal arrest are consistent with undercooling followed by recalescence during solidification. The curve alone does not establish the composition of the alloy. These are recorded coursework data; the individual experimental role and original measurement attribution have not been established.

## Fall 2024 — Pressure measurement and instrument calibration
**AER309 · Basic Thermodynamics · Team laboratory**

The experiment examined atmospheric, gauge and vacuum pressure and compared the responses of a barometer, U-tube manometer and Bourdon pressure gauge.

**Team results**
- Atmospheric pressure: 98.3 kPa.
- Gauge and vacuum pressure: approximately +1.20 kPa and −1.13 kPa, respectively, relative to ambient pressure.
- The calibration response differed between increasing and decreasing load.

**Engineering takeaway:** Instrument calibration and loading history matter when interpreting experimental measurements.

## Fall 2024 — Fuel calorimetry
**AER309 · Basic Thermodynamics · Team laboratory**

The team analysed temperature measurements from a calorimetry experiment to estimate the higher heating value (HHV) of diesel fuel and compared the result with a reference value.

| Quantity | Value |
|---|---:|
| Experimental HHV | approximately 44.14 MJ/kg |
| Reference HHV | approximately 46.23 MJ/kg |
| Difference | 4.52% below reference |

**Engineering takeaway:** The comparison illustrates how heat loss and measurement uncertainty can affect experimental energy balances.

## Winter 2025 — Structural material and geometry trade study
**AER404 · Introduction to Aerospace Engineering · Individual computational study**

I developed a MATLAB study to compare material and cross-section options for the spar of a small model aircraft. The program screened design candidates against the assigned structural constraints and compared the estimated mass and cost of valid options using visualizations.

**Outcome:** Within the assumptions and material options of the study, the lowest-cost valid candidate was a carbon-fibre tube, with a modelled mass of about 2.33 kg and an estimated cost of $128.05. These are analytical estimates, not measurements from a manufactured part.

**Engineering takeaway:** Numerical screening is useful for comparing design tradeoffs, but computational results depend on the assumptions of the model.

---

Team laboratory results are identified as such. This collection summarizes engineering learning and results rather than reproducing course submissions, assessment materials, lab manuals or other students' work.
