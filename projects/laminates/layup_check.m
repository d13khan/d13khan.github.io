% Portfolio example: symmetric laminate, no core, SI units.
% This checks geometry only, not stiffness or failure.
half = repmat([45 -45 0 90], 1, 3);
angles = [half fliplr(half)];
ply_m = 0.125e-3;
thickness_m = numel(angles)*ply_m;
assert(isequal(angles,fliplr(angles)));
assert(abs(thickness_m - 0.003) < 1e-12);
fprintf('%d plies, %.3f mm total thickness\n',numel(angles),thickness_m*1e3);
