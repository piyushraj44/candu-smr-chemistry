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
