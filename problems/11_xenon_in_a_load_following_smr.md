# Problem 11: seeing hidden xenon in a load-following SMR

## Background

Small modular reactors are meant to share the grid with solar and wind, so their power has to move up and down. GE Vernova's BWRX-300, being built at Darlington, is designed to go from 100% to 50% and back every day at 0.5% per minute, using control rods only.

Each time power drops, xenon-135 builds up and absorbs neutrons. Operators can't measure it directly. They see power and control rod position, and both readings have errors.

## The problem

1. How much does xenon rise after a drop to 50% power, and after a trip?
2. Can its level be worked out from 48 hours of noisy power and rod readings?
3. Does machine learning do this better than a Kalman filter, the standard method?
4. After a trip, when is there enough control rod reserve to restart?

## Given

| Quantity | Value |
|---|---|
| Average thermal neutron flux at full power | 3 × 10¹³ n/cm²/s (illustrative) |
| Rod reserve at full power | 8 mk (illustrative) |
| Power sensor noise | 1% |
| Rod worth noise | 0.2 mk |
| Reading interval | 1 hour |

Other uncertainties and all sources are listed in the notebook.

## Assume

- The core behaves as a single point.
- Power changes slowly enough for reactivity to stay balanced.
- All data is simulated.

## A good answer should

- match the exact solution for xenon after a trip
- give the Kalman filter the same physics and readings as the ML model
- test on conditions the ML model never saw
- say where ML fails

## Solution

[Notebook 11](../notebooks/smr/11_xenon_digital_twin.ipynb) and the [interactive simulator](../docs/simulator/index.html)
