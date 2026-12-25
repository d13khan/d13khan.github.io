[← Portfolio](../../README.md)

# MATLAB engineering utilities

A small collection of reusable code recovered from my previous engineering coursework and project discussions. These functions are adapted from the earlier chat and saved-file versions: inputs replace assignment-specific data, and comments are limited to units, assumptions, and calculation details.

The uploaded functions are portfolio snapshots, not the original assessed submissions or the latest files on my computer. The source equations have been retained where practical; input validation, names and output formats have been tidied. These are academic examples, not engineering certification or operational flight-planning software.

## Utilities

| Function | Purpose |
|---|---|
| [dc_motor_torque_speed.m](dc_motor_torque_speed.m) | Compare current-derived and theoretical motor torque-speed curves |
| [transformer_load_voltage.m](transformer_load_voltage.m) | Plot measured and calculated secondary voltage against load current |
| [grid_convergence.m](grid_convergence.m) | Two-grid Richardson estimate and fine-grid GCI with an assumed order, with flags for nonmonotonic data and unequal refinement |
| [lamina_on_axis.m](lamina_on_axis.m) | Orthotropic lamina compliance and stiffness matrices in SI units |
| [t_section_bending.m](t_section_bending.m) | T-section centroid, moment of inertia, theoretical deflection and strain compared with measurements |
| [gibbs_orbit_solver.m](gibbs_orbit_solver.m) | Determine a civil spacecraft orbit from three coplanar position observations under the two-body assumption |

## Run examples

Save the functions in a MATLAB folder on your path. The values below are synthetic illustrations, not results from a university assessment.

```matlab
[S,Q,nuy] = lamina_on_axis(70e9,10e9,4e9,0.28);
disp(norm(S*Q-eye(3),'fro'));

out = grid_convergence([0.025 0.05 0.1],[1.00625 1.025 1.1],2);
disp(out);

out = dc_motor_torque_speed([0.2 0.4 0.6],[500 450 400],24,0.2,3);
transformer_load_voltage([0 100 200],[12 11.8 11.5],[12 11.7 11.4]);
```

For the T-section function, enter your own tested beam dimensions and measurements, in the indicated units. For Gibbs, enter three nonzero, ordered, coplanar position vectors in kilometres and the central body's gravitational parameter in km³/s²; the function deliberately rejects geometries with undefined classical element angles.

## Verification and limitations

The formulas were independently checked numerically against synthetic cases: `S*Q` agrees with the identity matrix to floating-point precision; the grid-convergence example extrapolates to 1.0; and the Gibbs velocity recovered from a synthetic inclined ellipse agrees with the known analytic velocity to numerical precision. These checks did not execute the actual MATLAB files. A MATLAB runtime check and comparison against the full local originals remain outstanding.

The two-grid convergence utility assumes an order of convergence; it does not estimate observed order or establish the asymptotic range. Only the fine and medium solutions enter the GCI estimate, so the safety factor is 3.0 following [NASA's grid-convergence guidance](https://www.grc.nasa.gov/www/wind/valid/tutorial/spatconv.html). The coarse solution is used for diagnostic flags. For the synthetic example above, the fine-grid GCI is approximately 1.8634% (0.018634 as a dimensionless fraction). Nonmonotonic data require additional review. The motor model assumes a fixed torque constant and armature resistance; current-derived torque is not a direct dynamometer reading.

More substantial aircraft performance, composite laminate and aerodynamics project files will be added after their input datasets, provenance and final revisions have been reconciled.
