function days = transfer_days(r)
% Ideal half-ellipse flight time from 1 AU to an inner circular orbit.
% Input: radius in AU. Output: flight time in days.
validateattributes(r, {'numeric'}, {'real','finite','scalar','positive','<',1});
a = (1 + r) / 2;
days = 365.25 * a^(3/2) / 2;
end
