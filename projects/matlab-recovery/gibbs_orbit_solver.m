function out = gibbs_orbit_solver(r1,r2,r3,mu)
% Civil spacecraft two-body orbit determination: km, km^3/s^2, km/s.
validateattributes(r1,{'numeric'},{'real','finite','vector','numel',3});
validateattributes(r2,{'numeric'},{'real','finite','vector','numel',3});
validateattributes(r3,{'numeric'},{'real','finite','vector','numel',3});
validateattributes(mu,{'numeric'},{'real','finite','scalar','positive'});
r1 = r1(:).'; r2 = r2(:).'; r3 = r3(:).';
assert(all([norm(r1),norm(r2),norm(r3)]>0),'Position vectors must be nonzero.');
v2 = gibbs_method(r1,r2,r3,mu);
coe = coe_from_sv(r2,v2,mu);
rp = coe.h^2/mu/(1+coe.e);
if coe.e < 1
    ra = coe.h^2/mu/(1-coe.e);
else
    ra = Inf;
end
out = struct('r',r2,'v',v2,'coe',coe,'rp',rp,'ra',ra);
end

function v2 = gibbs_method(R1,R2,R3,mu)
r1 = norm(R1); r2 = norm(R2); r3 = norm(R3);
c12 = cross(R1,R2);
c23 = cross(R2,R3);
c31 = cross(R3,R1);
assert(norm(c23)>0,'Collinear observations.');
assert(abs(dot(R1,c23)/(r1*norm(c23)))<=1e-4,'Observations are not coplanar.');
N = r1*c23+r2*c31+r3*c12;
D = c12+c23+c31;
S = R1*(r2-r3)+R2*(r3-r1)+R3*(r1-r2);
assert(norm(N)>0 && norm(D)>0 && dot(N,D)>0,'Degenerate observation geometry.');
v2 = sqrt(mu/(norm(N)*norm(D)))*(cross(D,R2)/r2+S);
end

function coe = coe_from_sv(R,V,mu)
r = norm(R); v = norm(V);
vr = dot(R,V)/r;
H = cross(R,V); h = norm(H);
N = cross([0 0 1],H); n = norm(N);
E = ((v^2-mu/r)*R-r*vr*V)/mu;
e = norm(E);
assert(h>0 && n/h>1e-10 && e>1e-10 && abs(e-1)>1e-10, ...
    'Classical element angles require noncircular, nonequatorial, nonparabolic geometry.');
i = acos(clamp(H(3)/h));
RAAN = acos(clamp(N(1)/n));
if N(2)<0
    RAAN = 2*pi-RAAN;
end
omega = acos(clamp(dot(N,E)/(n*e)));
if E(3)<0
    omega = 2*pi-omega;
end
theta = acos(clamp(dot(E,R)/(e*r)));
if vr<0
    theta = 2*pi-theta;
end
a = h^2/mu/(1-e^2);
coe = struct('h',h,'e',e,'RAAN',RAAN,'i',i,'omega',omega,'theta',theta,'a',a);
end

function y = clamp(x)
y = max(-1,min(1,x));
end
