# Problem 10: tritium in CANDU's heavy water

## Background

CANDU reactors are moderated by a few hundred tonnes of heavy water, D₂O. Deuterium sometimes captures a neutron and becomes tritium, which is radioactive (half-life 12.32 years) and stays in the water as DTO. When water escapes, workers and the environment get a dose from it, so Ontario built a plant at Darlington to take the tritium out.

## The problem

A CANDU-size reactor starts with fresh heavy water and runs at full power.

1. How does the tritium level in the moderator change over 40 years if nothing is removed? Is there a ceiling?
2. How much of the production is cancelled by tritium's own decay?
3. Tritium decays to helium-3, which can catch a neutron and turn back into tritium. How much does that add?
4. How much water must a removal plant treat each year to hold the moderator at 10 Ci/kg?

## Given

| Quantity | Value |
|---|---|
| Effective neutron flux in the heavy water | 10¹⁴ n/cm²/s |
| Moderator mass | 260 Mg (illustrative) |
| Tritium left after one pass through the plant | 1/35.7 |
| Plant feed rate | 360 kg/h |

Sources and cross-sections are listed in the notebook.

## Assume

- The moderator is well mixed.
- Flux is constant and there are no outages.
- No leaks and no fresh heavy water added.

## A good answer should

- match a numerical solution of the rate equations
- give a production rate within the 1.4–2.0 kCi per MW(e) per year that plants report
- give a ceiling within the published 60–100 Ci/kg
- reproduce the helium-3 effect published by Holford and Osborne in 1979

## Solution

[Notebook 10](../notebooks/heavy-water/10_tritium_buildup_and_removal.ipynb)
