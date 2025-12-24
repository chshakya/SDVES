clc
clear all
close all
cd 'C:\Users\chand\Downloads\SDVES\scripts\'; %path to code directory
%% data import

folder_path = 'C:\Users\chand\Downloads\SDVES\da_ta\16_03_2024\cyclic_probing\';

file_name='output_17_03_2024_cyclic_with_pause1.csv';
file_path=strcat(folder_path,file_name);
data_set(1).strainrate=0.002;
data_set(1).packingsize=9.12/100; %in m
data_set(1).data=data_import(file_path);



%% process

for i=1:1
data_set(i).data.displacement=(max(data_set(i).data.VarName3)-data_set(i).data.VarName3)/1000;
data_set(i).data.time=data_set(i).data.VarName1-data_set(i).data.VarName1(1);
data_set(i).data.Force_N=data_set(i).data.VarName4-mean(data_set(i).data.VarName4(1:90));
data_set(i).data.strain=data_set(i).data.displacement/data_set(i).packingsize;
end


%% figure 7a

f=figure
yyaxis left
plot(data_set(1).data.time(1:66860),data_set(1).data.displacement(1:66860))
% ylim([-0.001 0.05])
xlabel('t [s]')
ylabel('$u [mm]$','Interpreter','latex')
yyaxis right
plot(data_set(1).data.time(1:66860),data_set(1).data.Force_N(1:66860))
ylim([-0.01 0.5])
ylabel('F [N]')
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'a) Protocol 2'}, 'HShift', 0.03, 'VShift', 0, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_relaxation_to_lower_level_u','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_relaxation_to_lower_level_u','svg')

%% figure 2c
f=figure
yyaxis left
plot(data_set(1).data.time,data_set(1).data.displacement)
ylabel('$u(t) [mm]$','Interpreter','latex')
xlabel('t [s]')
% ylim([-0.001 0.05])
yyaxis right
plot(data_set(1).data.time,data_set(1).data.Force_N)
ylim([-0.01 0.5])
ylabel('F [N]')
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'c) Protocol 2'}, 'HShift', 0.03, 'VShift', 0, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_relaxation_to_lower_level_full_u','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_relaxation_to_lower_level_full_u','svg')

