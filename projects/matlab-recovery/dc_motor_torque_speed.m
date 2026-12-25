function out = dc_motor_torque_speed(Ia,n,Va,kphi,Ra)
% Ia (A), n (rpm), Va (V), kphi (N*m/A), Ra (ohm).
validateattributes(Ia,{'numeric'},{'real','finite','vector'});
validateattributes(n,{'numeric'},{'real','finite','vector','numel',numel(Ia)});
validateattributes(Va,{'numeric'},{'real','finite','scalar'});
validateattributes(kphi,{'numeric'},{'real','finite','scalar','nonzero'});
validateattributes(Ra,{'numeric'},{'real','finite','scalar','positive'});
Ia = Ia(:);
n = n(:);

T_exp = kphi .* Ia;
omega = n ./ 9.55; % rpm to rad/s (rounded conversion)
T_theory = ((Va ./ kphi) - omega) .* (kphi.^2 ./ Ra);

figure('Color','w');
plot(T_exp,n,'o-','LineWidth',1.5,'MarkerSize',7);
hold on;
plot(T_theory,n,'s-','LineWidth',1.5,'MarkerSize',7);
xlabel('Torque, T (N m)');
ylabel('Speed, n (rpm)');
title('DC Motor Torque-Speed Characteristic');
legend('Current-derived','Theoretical','Location','best');
grid on;
set(gca,'Color','w','XColor','k','YColor','k','FontSize',11);
hold off;

out = table(Ia,n,omega,T_exp,T_theory);
end
