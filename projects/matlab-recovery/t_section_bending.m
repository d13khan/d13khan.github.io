function out = t_section_bending(P,defl_meas,eps_meas,E,L_span,bf,tf,tw,h,xGauge,yGaugeTop)
% lb, in, psi and microstrain. Simply supported beam with centered load.
% xGauge is measured from the left support, yGaugeTop from the flange top.
P = P(:);
defl_meas = defl_meas(:);
yGaugeTop = yGaugeTop(:).';
validateattributes(P,{'numeric'},{'real','finite','positive','vector'});
validateattributes(defl_meas,{'numeric'},{'real','finite','numel',numel(P)});
validateattributes(eps_meas,{'numeric'},{'real','finite','size',[numel(P),numel(yGaugeTop)]});
validateattributes([E,L_span,bf,tf,tw,h],{'numeric'},{'real','finite','positive'});
assert(tf<h && tw<=bf,'Invalid section geometry.');
assert(isscalar(xGauge) && xGauge>=0 && xGauge<=L_span,'Gauge outside span.');
assert(all(yGaugeTop>=0 & yGaugeTop<=h),'Gauge outside section.');

hw = h-tf;
A_flange = bf*tf;
A_web = tw*hw;
A_total = A_flange+A_web;
y_flange = tf/2;
y_web = tf+hw/2;
ybar = (A_flange*y_flange+A_web*y_web)/A_total;
I_flange_centroid = bf*tf^3/12;
I_web_centroid = tw*hw^3/12;
I_flange = I_flange_centroid+A_flange*(ybar-y_flange)^2;
I_web = I_web_centroid+A_web*(y_web-ybar)^2;
Ix = I_flange+I_web;

RA = P/2;
M_gauge = RA.*xGauge-P.*max(xGauge-L_span/2,0);
defl_theory = -(P.*L_span^3)./(48*E*Ix);
defl_error_percent = abs((defl_meas-defl_theory)./defl_theory)*100;
y_from_NA = yGaugeTop-ybar;
eps_theory = (M_gauge.*y_from_NA)./(E*Ix)*1e6;
sigma_theory = (M_gauge.*y_from_NA)./Ix;

figure('Color','w');
plot(P,defl_meas,'o-','LineWidth',1.8);
hold on;
plot(P,defl_theory,'s--','LineWidth',1.8);
grid on;
xlabel('Load, P (lb)');
ylabel('Midpoint deflection (in)');
legend('Measured','Theoretical','Location','best');

figure('Color','w');
hold on;
labels = cell(1,2*numel(P));
for i = 1:numel(P)
    plot(eps_meas(i,:),yGaugeTop,'o-','LineWidth',1.4);
    plot(eps_theory(i,:),yGaugeTop,'--','LineWidth',1.4);
    labels{2*i-1} = sprintf('%g lb measured',P(i));
    labels{2*i} = sprintf('%g lb theoretical',P(i));
end
grid on;
set(gca,'YDir','reverse','Color','w','XColor','k','YColor','k');
xlabel('Strain (\mu\epsilon)');
ylabel('Distance from top (in)');
legend(labels,'Location','eastoutside');

out.area_in2 = A_total;
out.centroid_in = ybar;
out.Ix_in4 = Ix;
out.deflection = table(P,defl_meas,defl_theory,defl_error_percent);
out.eps_theory = eps_theory;
out.sigma_theory_psi = sigma_theory;
end
