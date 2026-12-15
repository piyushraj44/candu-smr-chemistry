# Claim: CANDU reactors have a positive void reactivity, so they are unsafe in the same way as Chernobyl

**Verdict:** The first half is **true**. The second half is **misleading**.

Natural-uranium CANDU reactors, including the Enhanced CANDU 6 that AtkinsRéalis is taking to the US regulator, do have a positive coolant void reactivity. But the comparison with Chernobyl leaves out why the effect is manageable in CANDU and wasn't in the Chernobyl reactor (an RBMK).

## Where the claim comes from

It's a long-standing criticism of CANDU, and it resurfaces whenever CANDU is proposed somewhere new. A Romanian paper on CANDU fuel puts it plainly: CANDU's positive coolant void reactivity is "an important criticism" of the design ([UPB Scientific Bulletin](https://scientificbulletin.upb.ro/static/pdfs/full9260.pdf)). Comparisons with Chernobyl follow because the RBMK also had a positive void coefficient.

## What it would take to be true

**Void reactivity** is the change in reactivity when the coolant boils away or leaks out, leaving "voids" (steam or empty space) in the fuel channels:

$$\Delta\rho_\text{void} = \frac{1}{k_\text{cooled}} - \frac{1}{k_\text{voided}}$$

Here *k* is the multiplication factor: how many neutrons one generation produces per neutron in the generation before. If Δρ is **positive**, losing coolant makes the chain reaction *stronger*. That's the opposite of what you'd like during an accident in which coolant is lost.

### Why it's negative in most reactors

In a normal light-water reactor (most reactors in the US), the same water is both coolant and moderator. The moderator is what slows neutrons down so they can cause more fissions. If the water boils away, the moderator goes too, neutrons stay fast, and the chain reaction slows down. So the void reactivity is **negative**. The design shuts itself down.

### Why it's positive in CANDU

CANDU keeps the two jobs **separate**:

- **Coolant:** hot, pressurised heavy water flowing through pressure tubes around the fuel.
- **Moderator:** a large tank (the calandria) of cool, low-pressure heavy water surrounding the pressure tubes.

If the coolant is lost, the moderator is still there, so neutrons are still slowed down. Losing the coolant then changes the neutron balance in three ways. In terms of the factors in *k* = ε·*p*·*f*·η·*P*_FNL·*P*_TNL:

1. **More fast fission (ε goes up).** Without coolant inside the fuel bundle, fast neutrons travel more freely between fuel pins and cause more fissions in uranium-238.
2. **Fewer neutrons lost to resonance capture (*p* goes up).** With coolant present, some neutrons slow down *inside* the bundle, right next to uranium-238. There they pass through the energies where U-238 absorbs them strongly ("resonances"). Without coolant, they slow down out in the moderator instead, away from the fuel, and more survive.
3. **A change in the thermal neutron spectrum.** Hot coolant shifts thermal neutrons to slightly higher energies, near a resonance in plutonium-239. Removing the coolant changes this. This effect partly *cancels* the first two in used fuel that has built up plutonium.

Effects 1 and 2 win, so the total is positive.

## Evidence

| Source | What it says | Type |
|---|---|---|
| [Similarity of a CANDU-6 lattice cell to criticality benchmarks (Zenodo)](https://zenodo.org/records/23245176) | For a 37-element natural-uranium CANDU-6 lattice cell: k = 1.12531 cooled, 1.14636 voided, giving CVR = **16.32 ± 0.13 mk** with ENDF/B-VIII.1 nuclear data | Computational study |
| [UNENE, *The Essential CANDU*, Reactor Statics](https://unene.ca/essentialcandu/pdf/4%20-%20Reactor%20Statics.pdf) | The positive void effect comes from spectral changes, mainly in the fast-fission factor and the resonance escape probability | Textbook (educational) |
| [UNENE, Reactor Safety Design](https://unene.ca/wp-content/uploads/2025/11/13-Reactor-Safety-Design-and-Safety-Analysis.pdf) | CANDU has been criticised for its positive void coefficient; a loss of coolant in a light-water reactor shuts it down instead | Textbook (educational) |
| [CANTEACH, Shutdown Systems](https://canteach.candu.org/Content%20Library/20053813.pdf) | Two independent shutdown systems: SDS1 drops absorber rods; SDS2 injects liquid poison into the moderator | Training material |
| [RMC thesis on burnable absorbers](https://espace.rmc-cmr.ca/jspui/bitstream/11264/1862/1/Couture%20Final%20MASc%20Submission.pdf) | A large loss-of-coolant accident is the limiting case for shutdown speed, because of the positive void coefficient and how fast void forms | Master's thesis |
| [Canadian Nuclear FAQ, Section D](https://www.nuclearfaq.ca/cnf_sectionD.htm) | In the RBMK, the void coefficient depended on power level and core configuration and was about **six times** higher just before the accident; in CANDU it is stable and covered by two fast shutdown systems | Secondary (expert FAQ) |
| [NRC presentation on ACR-700](https://www.nrc.gov/docs/ML0427/ML042780640.pdf) | The Advanced CANDU design used slightly enriched fuel to make the total void reactivity about **−7 mk** | Regulator document |

## Check

**1. Does the published value add up?** Using the two *k* values from the Zenodo study:

$$\Delta\rho_\text{void} = \frac{1}{1.12531} - \frac{1}{1.14636} = 0.016318 = 16.32\ \text{mk}$$

(1 mk is one milli-k: a reactivity of 0.001.) This reproduces the reported value exactly. To compute the void reactivity from scratch with Monte Carlo neutron transport, see the [OpenMC notebook](../notebooks/reactor-physics/04_openmc_void_reactivity.ipynb).

**2. Is 16 mk a lot?** The useful yardstick is the **delayed neutron fraction**, β, the small share of neutrons that appear seconds after fission instead of instantly. For uranium-235 it's about 6.5 mk; in CANDU's equilibrium fuel it's somewhat lower, because plutonium has fewer delayed neutrons. While added reactivity stays below β, power rises slowly enough for control systems to act. **16 mk is about 2.5 times β**, so full, instant voiding of the whole core would be serious.

**3. Why that isn't the whole story.**

- The 16 mk is for a *single lattice cell* with *all* its coolant gone. In a real large break, coolant voids over a few seconds and not uniformly across the core.
- CANDU's heavy-water moderator gives a long neutron generation time, so power changes are slower than in light-water reactors ([UNENE](https://unene.ca/wp-content/uploads/2025/11/13-Reactor-Safety-Design-and-Safety-Analysis.pdf)).
- Two independent, fast shutdown systems are designed specifically for this case.

## Verdict and why

**True:** natural-uranium CANDU reactors, including the EC6, have a positive coolant void reactivity. A modern lattice calculation puts it at about +16 mk for fresh natural-uranium fuel, and textbooks explain why from basic reactor physics.

**Misleading:** "unsafe like Chernobyl" leaves out the differences that matter:

- In the RBMK, the void coefficient grew with operating conditions and reached about six times its usual value before the accident.
- In CANDU it is stable and bounded, and the design credits two independent, fast-acting shutdown systems for exactly this event.
- Later CANDU designs, such as the ACR, showed the effect can be made **negative** by using slightly enriched fuel and an absorbing central element. The EC6 keeps natural uranium and relies on its shutdown systems instead.

The fair summary: positive void reactivity is a real design weakness that CANDU *accepts and engineers around*. It is not an unmanaged hazard.

## Limits

- I relied on published calculations and educational sources, not plant safety analyses, which are mostly not public.
- The 16.32 mk figure is for fresh natural-uranium fuel in one lattice cell. Whole-core values depend on fuel burnup and how much of the core voids. I didn't find a public whole-core EC6 figure.
- I didn't find a reliable public value for CANDU's neutron generation time or effective β, so check those against a primary text such as *The Essential CANDU* before quoting numbers.
- What a regulator would accept, for example the NRC in its first-ever heavy-water reactor review, is a separate question that this fact-check doesn't answer.
