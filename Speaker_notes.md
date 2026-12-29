# Electrothermal Microgripper

Ten-minute script for [presentation.pptx](presentation.pptx). The same script appears in PowerPoint’s Notes pane, with sources and technical details below each slide. The time windows are rehearsal targets.

## Dividing the talk

With **four speakers**, take one section each. With **three speakers**, use slides 1–4, 5–8 and 9–12. Change speakers at 3:20 and 6:40.

| Section | Slides | Time | What to show |
|---|---|---|---|
| Paper summary | 1–3 | 0:00–2:30 | Trace the narrow arm and point out the four hole patterns. |
| Simulation workflow | 4–6 | 2:30–5:00 | Use the signed jaw displacements to calculate travel and final gap. |
| Results comparison | 7–9 | 5:00–7:30 | Compare the two curves, then show where the stress ranking changes. |
| Critical analysis | 10–12 | 7:30–10:00 | Explain the calibration and the limits of the mesh study. |

Leave time for the audience to read the tables. On slide 8, focus on the highlighted design. On slide 11, compare the percentage changes in travel, stress and energy. Finish on slide 12.

## 1. Paper summary

### Slide 1 · Electrothermal Microgripper  (0:00–0:20)

We reproduced an electrothermal microgripper in COMSOL. The design uses small holes in the heated arms to change how far the jaws open and how hot the tips become. We also checked how much the calculated stress depends on the mesh.

### Slide 2 · Operating principle  (0:20–1:20)

Pour and colleagues studied a polysilicon gripper made from two mirrored actuators. They checked their actuator model against published experiments, then used it to predict gripper performance. On the drawing, the anchors are on the left and the jaws are on the right. Follow one actuator from the wider arm around to the narrow arm. The same current passes through both, but the narrow arm has a higher current density and heats more. It expands more than the wider arm. Because the two arms are joined at the end, that difference makes the structure bend. Mirroring the actuator makes the two jaws move apart. With the voltage off, the gap returns toward its initial ten micrometres.

### Slide 3 · Perforation designs  (1:20–2:30)

The authors compared a plain gripper with four perforated versions. They varied two features, the shape of the holes and the number of rows. A five-micrometre square and a circle with a radius of 2.82 micrometres remove almost the same area. That makes the square and circular designs comparable within each row count. A second row doubles the number of holes.

In the paper, two rows of squares gave the greatest opening and the lowest tip temperature at eight volts. The extra opening increased from 9.885 to 11.240 micrometres. The authors also reported a lower peak stress for the double circular design. We checked all three predictions in our reconstruction.

## 2. Simulation workflow

### Slide 4 · Geometry and material model  (2:30–3:20)

We rebuilt the gripper from the published dimensions in COMSOL 6.4. The paper used version 5.6. Each hot arm is 400 micrometres long, including a 150-micrometre gripping extension. The perforations occupy the active portion of the arm. We positioned 24 holes per row at a pitch of ten micrometres. We kept the material model and the external dimensions consistent across the five designs. Some anchor dimensions and offsets had to be inferred from the drawings, so the geometry is an independent reconstruction.

### Slide 5 · Electrical, thermal and mechanical coupling  (3:20–4:15)

First we applied the same voltage to the two outer pads and grounded the middle pad. The dot product of current density J and electric field E gives the local heat generated per unit volume. The heat-transfer problem then gives the temperature distribution, which drives thermal expansion in the mechanical model.

The drawing shows the published arrangement. In our selected model, we applied convection to the beam faces at z equal to zero and insulated the other faces. We fixed the four beam roots. The ambient temperature was 295.15 kelvin. The substrate enters through these boundary conditions. Later we will show how much those choices affect the result.

### Slide 6 · Stationary studies and jaw travel  (4:15–5:00)

We ran a stationary study at eight volts and a second study at one-volt intervals from one to eight volts. The outlines show the initial jaw positions. The upper jaw moves up and the lower one moves down. We average vertical displacement over each end face and subtract the signed lower value from the upper one. This gives the increase in opening, or jaw travel. To obtain the final gap, we add the original ten micrometres. This distinction matters because Table 4 reports the increase, whereas Figure 16 includes the initial clearance.

## 3. Results comparison

### Slide 7 · Voltage response  (5:00–5:45)

These curves come from our stationary solutions. The markers show each voltage we solved. On the left, the gripper with two rows of square holes opens farther than the plain gripper. On the right, the mean upper tip temperature is lower for the perforated design. The difference is small at low voltage and becomes much more visible as the voltage increases. At eight volts we obtain about 1.12 micrometres of additional travel and a reduction of 252 degrees Celsius in tip temperature relative to the plain design.

### Slide 8 · Jaw travel and tip temperature at 8 V  (5:45–6:40)

Here we compare all five designs at the same voltage. The two studies rank the designs in the same order for travel and temperature. For two rows of square holes, we obtain 11.010 micrometres of travel, compared with 11.240 in the paper. That is a difference of minus 2.04 percent. The upper tip temperature is 5.05 degrees Celsius lower than reported. Across all five designs the largest absolute travel error is 2.38 percent. The largest temperature difference is 8.68 degrees Celsius. These are comparisons between simulations. The authors’ gripper values in Table 4 are numerical predictions.

### Slide 9 · Peak von Mises stress at 8 V  (6:40–7:30)

The stress comparison gives a different ranking. The paper reports the lowest peak for two rows of circular holes, at 1.89 gigapascals. Our nominal mesh puts the two rows of square holes first, at 1.878 gigapascals. The published image locates the high stresses near the junction with the support. A maximum there can depend strongly on how the corner and restraint are represented. Before making a recommendation about strength, we therefore checked the boundary conditions and refined the mesh.

## 4. Critical analysis

### Slide 10 · Boundary-condition sensitivity  (7:30–8:15)

The paper leaves some face selections unspecified. We varied those selections while keeping the double-square geometry, voltage and mesh fixed. Compare the first two rows. Restricting cooling to the bottom faces raises the predicted tip temperature from about 89 to 726 degrees Celsius. Now compare the next two rows. Moving the restraints from the pads to the beam roots increases travel without changing temperature. We chose the last configuration because it matched the publication most closely. This makes agreement at eight volts partly a result of calibration.

### Slide 11 · Mesh sensitivity of stress and strain energy  (8:15–9:15)

The authors chose their mesh using displacement and temperature at five volts. We tested stress at eight volts by almost doubling the element count for the double-square gripper. Jaw travel changed by only 0.30 percent. Peak von Mises stress rose by nearly 30 percent. Its maximum lies at a sharp fixed corner, where a finer mesh resolves a more localized stress field.

We also integrated the elastic strain energy density over the entire gripper. Evaluating it on the same saved solutions gave 2.285 and 2.222 nanojoules, a reduction of 2.77 percent. We checked the global value against a volume integral of the energy density. The energy comparison is less sensitive to this refinement, but two meshes cannot demonstrate convergence.

### Slide 12 · Conclusions and limitations  (9:15–10:00)

For jaw travel and temperature, the original paper and the reconstruction both favour two rows of square holes. At eight volts, the final gap is 21.01 micrometres, compared with 21.24 in the paper. A cooler tip still reaches over 700 degrees Celsius. A specific application would need a separate thermal limit.

For strength, the change in stress ranking and the sensitivity to mesh size prevent a reliable conclusion. A useful next test would be to model the actual corner radius and check stress over a defined region as the mesh is refined.

## Likely questions

**Why does the paper give both 11.24 µm and 21.24 µm?**

The first number is the increase in opening. The second includes the initial 10 µm gap. In the reconstruction, the corresponding values are 11.01 µm and 21.01 µm. Use the same definition on both sides of any error calculation.

**How independent is the reproduction?**

We reconstructed the geometry and physics from the paper. We used its 8 V results to choose between three sets of boundary conditions. An independent check would fix those choices first, then compare the predictions with measurements at other voltages.

**Does the smaller energy change prove that the local stress is accurate?**

No. The total energy integrates contributions from the whole gripper. The peak stress reflects a small region at the fixed corner. Even on the same nominal mesh the peak changes from 1.878 GPa to 1.587 GPa when sampled at integration points. A strength study would need the actual corner radius and further local refinement.

**Which design would you choose?**

For travel and tip temperature at 8 V, both studies favour two rows of square holes. The mean upper tip still reaches 726 °C in our model. Choosing an operating voltage for a real object requires its temperature limit and a model of heat transfer during contact.

## Hidden slides for discussion

### Slide 13 · Polysilicon properties and model inputs

The reconstruction uses constant properties for polysilicon. The same values apply to each gripper design. At the predicted temperatures, the effect of temperature-dependent material data would be worth testing. We model the substrate through mechanical and thermal boundary conditions.

### Slide 14 · Transient actuator response

These results are for individual actuators. We applied an eight-volt step and measured rise time between 10 and 90 percent of the final displacement. Settling time uses a two-percent band. A single square row reduced both times for both actuators. The largest discrepancy in settling time is for the plain second actuator. The recorded time samples limit the precision of this estimate.

### Slide 15 · Actuator mesh refinements

We tested nine mesh variants for each plain actuator. The four images show the mesh families. In the root-refinement pair only the local size limit changes. For actuator 2, reducing this limit raised peak stress by 48.78 percent while energy fell by 2.51 percent. With swept meshes both the in-plane element size and layer count change. All percentages use the first mesh in each pair as the denominator.

Slide 16 is a blank template. Keep it hidden during the talk.

## References

[Pour, Ghommem and Abdelkefi (2023), *Modeling and Design Enhancement of Electrothermal Actuators for Microgripping Applications*](https://doi.org/10.3390/app131810140). Figures 7, 12 and 13 show the designs and boundary conditions. Figure 14 covers mesh selection. Figure 16 and Table 4 distinguish the gap from the extra opening. Figure 19 shows the stress concentration.

The group’s data include the [voltage sweep](_old/data/Sweep_1_to_8V.csv), [8 V comparison](_old/data/Table4_comparison_8V.csv), [boundary tests](_old/data/Boundary_tests_8V.csv), [mesh changes](_old/data/Mesh_changes_8V.csv), [stress sampling](_old/data/Stress_sampling_8V.csv) and [total strain energy](_old/data/Strain_energy.csv).
