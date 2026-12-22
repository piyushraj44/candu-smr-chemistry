# Claim: tritium's own decay is negligible during a CANDU reactor's life

**Verdict:** **Misleading.** It holds for a reactor kept clean, but not for one that is never cleaned.

## Where the claim comes from

A paper on tritium management at Ontario Hydro says the decay term is "negligible and will hardly offset the production term" ([Fernandes](https://proceedings.cns-snc.ca/index.php/pcns/article/download/2758/2757/2793), page 8). It is used to argue that tritium has to be removed on purpose.

## What it would take to be true

At constant flux, tritium activity grows as A∞(1 − e^(−λt)). The share of production cancelled by decay is 1 − e^(−λt). It depends only on the half-life (12.32 years) and time, not on the flux or the amount of water. For the claim to hold, this share must stay small for the whole life of the reactor.

## Evidence

| Source | What it says | Type |
|---|---|---|
| [Fernandes, Ontario Hydro](https://proceedings.cns-snc.ca/index.php/pcns/article/download/2758/2757/2793) | Decay is negligible; aim for about 10 Ci/kg in the moderator | conference paper |
| [Rodrigo, Williams & Fusca, 2011](https://proceedings.cns-snc.ca/index.php/pcns/article/download/4299/4298/4334) | Without removal, moderators level off at 60–100 Ci/kg | conference paper |

## Check

From [notebook 10](../notebooks/heavy-water/10_tritium_buildup_and_removal.ipynb):

| Situation | Production cancelled by decay |
|---|---|
| Year 1, never cleaned | 5% |
| Year 10, never cleaned | 43% |
| Year 30, never cleaned | 82% |
| Held at 10 Ci/kg | 12% |

## Verdict and why

The expected levelling-off at 60–100 Ci/kg is itself evidence that decay matters: with no removal, decay is the main thing that can stop the rise. The paper's practical point still stands. Decay alone settles near 80 Ci/kg, far above the 10 Ci/kg target, so the tritium does have to be removed.

## Limits

- Constant flux, no outages, no leaks or fresh heavy water.
- "Negligible" may have been meant only for the early years or for a cleaned reactor. The paper doesn't say.
