function out = grid_convergence(h,phi,p)
% h: [fine medium coarse] grid spacing. Rows of phi are quantities of interest.
% p is assumed order, not an observed convergence rate.
if nargin < 3
    p = 2;
end
validateattributes(h,{'numeric'},{'real','finite','positive','vector','numel',3});
validateattributes(phi,{'numeric'},{'real','finite','2d','ncols',3,'nonempty'});
validateattributes(p,{'numeric'},{'real','finite','scalar','positive'});
assert(all(diff(h)>0),'Grid spacings must increase from fine to coarse.');
r21 = h(2)/h(1);
r32 = h(3)/h(2);

phi1 = phi(:,1);
phi2 = phi(:,2);
phi_ext = (r21^p*phi1 - phi2) / (r21^p - 1);
assert(all(phi1 ~= 0 & phi_ext ~= 0),'Relative error requires nonzero reference values.');
ea = abs((phi1 - phi2) ./ phi1);
e_ext = abs((phi_ext - phi1) ./ phi_ext);
GCI = 3.0 * ea / (r21^p - 1); % Two-grid safety factor

% Flag oscillatory or unequal-refinement cases for closer review.
monotonic = (phi(:,1)-phi(:,2)).*(phi(:,2)-phi(:,3)) > 0;
equal_refinement = repmat(abs(r32-r21) <= 1e-8*max(r21,r32),size(phi1));
out = table(phi_ext,ea,e_ext,GCI,monotonic,equal_refinement, ...
    'VariableNames',{'Extrapolated','ApproxRelError','ExtrapRelError','GCI_fine','Monotonic','EqualRefinement'});
end
