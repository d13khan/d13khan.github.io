[← Portfolio](../../README.md)

# Earth to Mercury | Orbital mechanics

In AER721 I compared a direct Hohmann transfer with the sequence of planetary flybys used by MESSENGER. The direct trajectory is a useful baseline. Its time of flight alone does not tell us how much braking the spacecraft needs on arrival.

## Reproduce the baseline

This new portfolio example uses circular, coplanar orbits and a solar two-body model. Set Earth's orbital radius to 1 AU and its period to 365.25 days. For destination radius r in AU, the transfer ellipse has semimajor axis a = (1 + r)/2. Kepler's third law gives a flight time of 365.25 × a^(3/2) / 2 days for half an orbit.

For r = 0.387 the flight time is about 105.5 days. This excludes departure from Earth parking orbit, planetary capture, inclination changes and flybys. It is not a reconstruction of the mission.

[MATLAB example](transfer_days.m) · Run `transfer_days(0.387)` or use the slider in the interactive portfolio.
