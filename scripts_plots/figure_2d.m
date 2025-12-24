clc
clear all
close all
cd 'C:\Users\chand\Downloads\SDVES\scripts';
%% data import

folder_path = 'C:\Users\chand\Downloads\SDVES\da_ta\16_10_2023\cyclic_probing\';

file_name='output_23_10_2023_cyclic_mean_strain_4percent_oscillation1percent_strainrate0_002.csv';
file_path=strcat(folder_path,file_name);
data_set(1).strainrate=0.002;
data_set(1).packingsize=9.03/100;%8.947/100; %in m
data_set(1).data=data_import(file_path);


file_name='output_23_10_2023_cyclic_mean_strain_4percent_oscillation1percent_strainrate0_0002.csv';
file_path=strcat(folder_path,file_name);
data_set(2).strainrate=0.0002;
data_set(2).packingsize=9.03/100;%8.947/100; %in m
data_set(2).data=data_import(file_path);

for i=1:2
data_set(i).data.displacement=(max(data_set(i).data.VarName3)-data_set(i).data.VarName3)/1000;
data_set(i).data.time=data_set(i).data.VarName1-data_set(i).data.VarName1(1);
data_set(i).data.strain=data_set(i).data.displacement/data_set(i).packingsize;
data_set(i).data.Force=data_set(i).data.VarName4-mean(data_set(i).data.VarName4(1:100));
end

%% plot raw data
figure
yyaxis left
plot(data_set(1).data.time,data_set(1).data.VarName4)
ylabel('Forces (N)')
yyaxis right
plot(data_set(1).data.time,data_set(1).data.displacement)
ylabel('displacement (m)')

figure
yyaxis left
plot(data_set(2).data.time,data_set(2).data.VarName4)
ylabel('Forces (N)')
yyaxis right
plot(data_set(2).data.time,data_set(2).data.displacement)
ylabel('displacement (m)')



%% figure 2d
figure
yyaxis left
plot(data_set(1).data.time(1:705),data_set(1).data.displacement(1:705)*1000)
ylim([-0.4 4])
ylabel('$u [mm]$','Interpreter','latex')
xlabel('t [s]')
yyaxis right
plot(data_set(1).data.time(1:705),data_set(1).data.Force(1:705))
ylim([-0.025 0.25])
ylabel('F [N]')
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'d) Protocol 3'}, 'HShift', 0.12, 'VShift', 0, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_norelaxation_to_lower_level_u','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_norelaxation_to_lower_level_u','svg')

