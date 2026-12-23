[← Portfolio](../../README.md)

# Composite laminate fabrication

MATLAB · Composite layup

**5** material systems modelled

I fabricated laminates by following a stacking sequence and aligning each ply at its specified fibre angle. Each layer needs to be checked before the next one covers it.

I developed a MATLAB tool to calculate thickness and ply stiffness. One symmetric test case used a four-ply sequence of 45°, −45°, 0° and 90° repeated three times and mirrored. At 0.125 mm per ply, the 24 plies totalled 3.00 mm without a core.

Run [layup_check.m](layup_check.m) in MATLAB to reproduce the geometry example. This short demonstration is separate from the coursework tool.
