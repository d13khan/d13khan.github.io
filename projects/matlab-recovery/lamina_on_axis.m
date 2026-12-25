function [S,Q,nuy] = lamina_on_axis(Ex,Ey,Es,nux)
% Ex, Ey, Es in Pa; S in 1/Pa; Q in Pa. Orthotropic plane stress.
validateattributes(Ex,{'numeric'},{'real','finite','scalar','positive'});
validateattributes(Ey,{'numeric'},{'real','finite','scalar','positive'});
validateattributes(Es,{'numeric'},{'real','finite','scalar','positive'});
validateattributes(nux,{'numeric'},{'real','finite','scalar'});

nuy = nux * (Ey / Ex);
assert(1 - nux*nuy > 0,'Invalid elastic constants.');
Sxx = 1 / Ex;
Syy = 1 / Ey;
Sss = 1 / Es;
Sxy = -nuy / Ey;
Syx = -nux / Ex;
S = [Sxx Sxy 0; Syx Syy 0; 0 0 Sss];

m = 1 / (1 - nux*nuy);
Qxx = m * Ex;
Qyy = m * Ey;
Qxy = m * nux * Ey;
Qyx = m * nuy * Ex;
Qss = Es;
Q = [Qxx Qxy 0; Qyx Qyy 0; 0 0 Qss];
end
