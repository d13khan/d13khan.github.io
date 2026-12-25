function transformer_load_voltage(I2,V2_measured,V2_calculated)
% I2 (mA), V2 (V).
validateattributes(I2,{'numeric'},{'real','finite','vector'});
validateattributes(V2_measured,{'numeric'},{'real','finite','vector','numel',numel(I2)});
validateattributes(V2_calculated,{'numeric'},{'real','finite','vector','numel',numel(I2)});

figure('Color','w');
plot(I2,V2_measured,'-o','LineWidth',2,'Color',[0 0.4470 0.7410]);
hold on;
plot(I2,V2_calculated,'-s','LineWidth',2,'Color',[0.8500 0.3250 0.0980]);
xlabel('Load current, I_2 (mA)');
ylabel('Load voltage, V_2 (V)');
title('Transformer Load Voltage');
legend('Measured','Calculated','Location','best');
grid on;
set(gca,'Color','w','XColor','k','YColor','k','FontSize',12);
hold off;
end
