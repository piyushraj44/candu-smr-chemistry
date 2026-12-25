# CANDU, SMR and nuclear chemistry notebooks

Worked problems and fact-checks on the chemistry and physics behind CANDU reactors and small modular reactors (SMRs).

Each notebook starts from first principles, explains the chemistry in plain language, solves the equations in Python, and checks its own answers: against an exact formula, a numerical solution, or published figures.

## Notebooks

| # | Topic | Question | Main idea |
|---|---|---|---|
| 01 | [Coolant chemistry](notebooks/coolant-chemistry/01_pD_and_LiOD.ipynb) | How much LiOD keeps CANDU heavy-water coolant at the right pD? | Acid–base equilibrium in D₂O, and why a pH meter reads differently in heavy water |
| 02 | [Reactor physics](notebooks/reactor-physics/02_xenon_after_shutdown.ipynb) | Why can't a reactor restart right after shutdown? | The I-135 → Xe-135 decay chain and the xenon peak |
| 03 | [Medical isotopes](notebooks/medical-isotopes/03_lu177_production.ipynb) | How is lutetium-177 made in a reactor, and for how long should the target stay in? | Neutron activation, Bateman equations and target burn-up |
| 04 | [Reactor physics, OpenMC](notebooks/reactor-physics/04_openmc_void_reactivity.ipynb) [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/piyushraj44/candu-smr-chemistry/blob/main/notebooks/reactor-physics/04_openmc_void_reactivity.ipynb) | What is the coolant void reactivity of a CANDU-6 lattice cell? | Monte Carlo neutron transport with real nuclear data, cooled vs voided; runs in Google Colab |
| 05 | [Reactor physics](notebooks/reactor-physics/05_samarium_after_shutdown.ipynb) | Does samarium-149 ever go away after a shutdown? | A stable poison: which level depends on flux and which doesn't |
| 06 | [SMR](notebooks/smr/06_decay_heat_and_pool_boiloff.ipynb) | How long can an SMR's pool keep the core cool? | Decay heat and passive cooling by boiling |
| 07 | [Reactor physics](notebooks/reactor-physics/07_point_kinetics_reactor_period.ipynb) | How fast does reactor power rise after a reactivity step? | Delayed neutrons, point kinetics and the inhour equation |
| 08 | [Reactor physics](notebooks/reactor-physics/08_neutron_moderation_monte_carlo.ipynb) | Why does CANDU pay for heavy water? | Monte Carlo collisions and the moderating ratio |
| 09 | [Fuel](notebooks/fuel/09_fuel_centreline_temperature.ipynb) | How hot is the middle of a fuel pellet? | Heat conduction when conductivity falls with temperature |
| 10 | [Heavy water](notebooks/heavy-water/10_tritium_buildup_and_removal.ipynb) ([problem](problems/10_tritium_in_heavy_water.md)) | How much tritium builds up in the moderator, and how do you hold it down? | Production against decay, helium-3 turning back, and a removal plant |
| 11 | [SMR, machine learning](notebooks/smr/11_xenon_digital_twin.ipynb) ([problem](problems/11_xenon_in_a_load_following_smr.md)) | Can you work out hidden xenon in an SMR that follows solar power? | A Kalman filter corrected by a neural network, with a guard that switches the network off outside its training range |

A few results:

- **01:** a meter reading of 10.3 needs about **0.40 mg of lithium per kg** of heavy water. Treating the coolant as normal water would overdose lithium by about 3.5 times.
- **02:** at a flux of 10¹⁴ n/cm²/s, xenon peaks **about 10 hours** after shutdown, at 4.5 times its running level.
- **03:** with burn-up included, Lu-177 activity peaks after **about 20 days** at 10¹⁴ n/cm²/s. The simple textbook formula overestimates it by about a third at that point.
- **10:** with no removal, moderator tritium heads for about **83 Ci/kg**. Holding it at 10 Ci/kg means treating about 110 Mg of heavy water a year.
- **11:** hidden xenon can be estimated to **about 0.9 mk** in simulated normal running. ML alone doesn't beat a Kalman filter, and it fails on a reactor trip it never saw, so the hybrid falls back to physics there.

![SMR digital twin tracking hidden xenon through two solar days and a trip](docs/figures/11_xenon_twin.gif)

The [interactive simulator](docs/simulator/index.html) runs notebook 11's models in your browser. Download the repo and open `docs/simulator/index.html`.

![Moderator tritium over time, and the water that must be treated to hold a target level](docs/figures/10_tritium.png)

## Fact-checks

[`fact-checks/`](fact-checks/) holds short checks of specific claims about CANDU, SMRs and nuclear chemistry. Each one states the claim, where it came from, how it was checked, and the verdict. See the [template](fact-checks/TEMPLATE.md).

First fact-check: [does CANDU's positive void reactivity make it unsafe like Chernobyl?](fact-checks/candu-positive-void-reactivity.md)

Latest: [is tritium's own decay negligible in CANDU?](fact-checks/candu-tritium-decay-negligible.md)

## Running the notebooks

You need Python 3.11 or newer.

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
jupyter lab
```

Notebook 04 uses OpenMC, which isn't on PyPI. The easiest way to run it is the **Open in Colab** button, which installs everything in Google's cloud.

To re-run every notebook from scratch and confirm all the built-in checks still pass:

```bash
./tools/run_all.sh
```

## How the notebooks are written

- **Plain language first.** Each step says what is happening chemically before any equation.
- **Every constant has a source.** Values come from NNDC / IAEA nuclear data, standard textbooks or peer-reviewed papers, cited in a table at the top of each notebook.
- **Answers are checked.** Exact solutions are compared with numerical ones, and the notebooks stop with an error if a check fails.
- **Limits are stated.** Each notebook ends with what it does *not* cover.

## Scope and caveats

These are learning and exploration notebooks, not engineering or safety calculations. Fluxes and some plant figures are illustrative, because the real values for specific reactors are often not public. Please check numbers against primary sources before relying on them.

## License

Code is released under the MIT License (see [LICENSE](LICENSE)).
