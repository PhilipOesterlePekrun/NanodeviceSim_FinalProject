# Electrothermal Microgripper

[Download the PowerPoint](https://raw.githubusercontent.com/PhilipOesterlePekrun/NanodeviceSim_FinalProject/main/presentation.pptx) · [Speaker notes](Speaker_notes.md) · [Original paper](https://doi.org/10.3390/app131810140)

Open and edit `presentation.pptx` directly in PowerPoint. The file contains the figures, editable tables, chart workbooks and speaker notes. No build step is needed.

## Ten-minute presentation

| Section | Slides | Time |
|---|---|---|
| Paper summary | 1–3 | 0:00–2:30 |
| Simulation workflow | 4–6 | 2:30–5:00 |
| Results comparison | 7–9 | 5:00–7:30 |
| Critical analysis | 10–12 | 7:30–10:00 |

Use the **Notes** pane to rehearse and **Presenter View** during the talk. Slides 13–15 are hidden backup slides for questions. Slide 16 is a hidden blank template. Duplicate it, move the copy into the relevant section and unhide the copy before presenting.

## Working together

To get a local copy for the first time, run

```sh
git clone https://github.com/PhilipOesterlePekrun/NanodeviceSim_FinalProject.git
cd NanodeviceSim_FinalProject
```

For later updates, close the deck and run `git pull --ff-only` from the repository folder before opening it again. Agree on one editor at a time because Git cannot merge concurrent PowerPoint edits.

Save and close PowerPoint. If you changed the speaking script, update [Speaker_notes.md](Speaker_notes.md) too. It is a separate rehearsal copy. With repository write access, share edits using

```sh
git add presentation.pptx Speaker_notes.md
git commit -m "Update microgripper presentation"
git push
```

The [previous LaTeX project](_old/) includes the [COMSOL data](_old/data/) and [figures](_old/assets/). The PowerPoint is self-contained.
