# Electrothermal microgrippers

A ten-minute LaTeX Beamer presentation for *Numerical Simulation of Physical Nanodevices and Microsystems*, Tsinghua University, 30 December 2026. The ten main slides compare our COMSOL 6.4 reconstruction with the paper. Three backup slides cover model inputs, transient actuator tests and mesh refinement.

## First build

Anyone can clone and build the slides without signing in. Pushing changes requires write access.

```sh
git clone https://github.com/PhilipOesterlePekrun/NanodeviceSim_FinalProject.git
cd NanodeviceSim_FinalProject
latexmk
```

Open **`build/presentation.pdf`**. If you already use GitHub CLI, you can also clone with `gh repo clone PhilipOesterlePekrun/NanodeviceSim_FinalProject`.

## Get the latest slides and render them

Run these commands inside your clone. Commit any local edits first.

```sh
git pull --ff-only
latexmk
```

For automatic rebuilding after each save, start `latexmk -pvc` and leave it running. Stop it with Ctrl+C. Build products stay in the ignored `build/` directory.

## Editing the talk

- Set the team names in `\author{}` in [presentation.tex](presentation.tex). This file also controls the slide order.
- Edit the relevant file in [slides/](slides/). Timing suggestions are in comments. Each frame has a `\note{...}` for the presenter. These notes are hidden in the projected PDF.
- Copy a complete frame from [slides/template.tex](slides/template.tex) into a section for a new slide. The template file is excluded from the talk. The [Beamer theme](beamerthemeGripper.sty) leaves the footer blank by default. Use `\papersource{Table 4.}` only for material from the paper.
- Keep figures in [assets/](assets/) and numerical inputs in [data/](data/). Use paths relative to the repository root.
- The voltage plots read `data/Sweep_1_to_8V.csv` directly. The summary tables are editable LaTeX. If you replace results, update the matching tables and text as well.

For example, after changing the results section, run the following.

```sh
latexmk
git add slides/03-results.tex
git commit -m "Update the gripper comparison"
git pull --rebase
git push
```

## Requirements

A recent TeX Live or MiKTeX installation with pdfLaTeX, latexmk, Beamer, PGFPlots 1.17 or newer, booktabs, Latin Modern and standard LaTeX fonts is sufficient. Source Sans Pro is used when available. Helvetica is the fallback. On Debian or Ubuntu, a typical installation is

```sh
sudo apt install git latexmk texlive-latex-recommended texlive-pictures texlive-fonts-recommended lmodern
```

The slides build entirely from the checked-in assets and data. COMSOL and the original model files are unnecessary for rendering.

## Strain energy and peak stress

The [8 V mesh comparisons](data/Mesh_changes_8V.csv) give the original and refined values for each pair. Percentage changes use the first mesh as the denominator. The gripper comparison changes the global size preset. The actuator comparisons cover global refinement, local refinement at the roots and swept meshes. The swept cases change both the number of layers and the in-plane element size.

The [stationary results](data/Strain_energy.csv) include 179 evaluations from 33 saved models. Each row identifies the model, solution dataset and applied voltage. For the five nominal grippers, `dset1` is the single 8 V solution and `dset2` is the sweep, which also includes 8 V. Mesh comparisons use the single solution. Motion is the difference of the mean vertical tip displacements for grippers and the mean displacement magnitude at the hot tip for individual actuators.

We evaluated [total elastic strain energy](https://doc.comsol.com/6.4/doc/com.comsol.help.sme/sme_ug_theory.06.129.html) with `solid.Ws_tot` and peak von Mises stress with the original `peak(solid.mises)` operator. The column `integral_Ws_nJ` gives a separate volume integration of `solid.Ws` over all domains using integration order 6. The two evaluations of energy agree within 0.011% across the saved solutions. The paper does not supply energy targets. These comparisons test mesh sensitivity within our own model.

## Sources

P. Dadash Pour, M. Ghommem and A. Abdelkefi, [Modeling and Design Enhancement of Electrothermal Actuators for Microgripping Applications](https://doi.org/10.3390/app131810140), *Applied Sciences* **13**, 10140 (2023). The files beginning with `paper-` reproduce the authors' figure panels under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The geometry is Fig. 13. The perforation examples are Figs. 7a and 7d. The stress image is a cropped detail of the double square design from Fig. 19.

The remaining figures and tables come from the group's saved submission. The cover and mesh examples come from pages 1 and 3 of `Model_and_Validation.pdf`. The two gripper views come from `Supplementary/05_Data/Grippers/Fields/`. The voltage sweep, Table 4 comparison, boundary tests, mesh comparison and stress sampling are from `Grippers/`. The nine-mesh study and Table 3 transient results come from `Actuators/` in the same data directory. Errors relative to the publication use its reported values as the reference.
