clear all
close all

cd 'C:\Users\chand\Downloads\SDVES\scripts';
folder_path='C:\Users\chand\Downloads\SDVES\da_ta\15_11_2023\';

%% import data

packing_size=88.15;
detection_contact=8.55;

file_name='output_15_11_2023_constant_time1000sec_strainrate2eminus2.csv';
da_ta(1).raw=data_import(strcat(folder_path,file_name));

file_name='output_15_11_2023_constant_time1000sec_strainrate1eminus2.csv';
da_ta(2).raw=data_import(strcat(folder_path,file_name));

file_name='output_15_11_2023_constant_time1000sec_strainrate5eminus3.csv';
da_ta(3).raw=data_import(strcat(folder_path,file_name));

file_name='output_15_11_2023_constant_time1000sec_strainrate2eminus3.csv';
da_ta(4).raw=data_import(strcat(folder_path,file_name));

file_name='output_15_11_2023_constant_time1000sec_strainrate1eminus3.csv';
da_ta(5).raw=data_import(strcat(folder_path,file_name));

file_name='output_15_11_2023_constant_time1000sec_strainrate5eminus4.csv';
da_ta(6).raw=data_import(strcat(folder_path,file_name));

file_name='output_15_11_2023_constant_time1000sec_strainrate2eminus4.csv';
da_ta(7).raw=data_import(strcat(folder_path,file_name));

file_name='output_15_11_2023_constant_time1000sec_strainrate1eminus4.csv';
da_ta(8).raw=data_import(strcat(folder_path,file_name));

file_name='output_15_11_2023_constant_time1000sec_strainrate5eminus5.csv';
da_ta(9).raw=data_import(strcat(folder_path,file_name));

file_name='output_15_11_2023_constant_time1000sec_strainrate3eminus5.csv';
da_ta(10).raw=data_import(strcat(folder_path,file_name));


%% process
for i=1:10
    da_ta(i).time=da_ta(i).raw.VarName1-da_ta(i).raw.VarName1(1);
    da_ta(i).Force_N=da_ta(i).raw.VarName4-mean(da_ta(i).raw.VarName4(1:90));
    da_ta(i).disp=max(da_ta(i).raw.VarName3)-da_ta(i).raw.VarName3;
    da_ta(i).vel=(da_ta(i).disp(119)-da_ta(i).disp(101))/(da_ta(i).time(119)-da_ta(i).time(101)); %mm/s
    da_ta(i).strain_rate=da_ta(i).vel/packing_size;
end
%%
for i=1:10
[max_f(i),max_loc(i)]=max(da_ta(i).Force_N);
end


%% figure 2a

f=figure;
yyaxis left
plot(da_ta(10).time,da_ta(10).disp)
ylim([-0.5 3])
xlabel('t [s]')
ylabel('$u [mm]$','Interpreter','latex')
yyaxis right
plot(da_ta(10).time,da_ta(10).Force_N)
hold on
ylim([-0.03 0.19])

rectangle('Position',[2500 -2e-3 500 (0.005+2e-3)], 'EdgeColor','g','LineWidth',3);
hold off
ylabel('F [N]')
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;

axis('square')
box on % put box around new pair of axes

f.Position=[200 300 530 500];
AddLetters2Plots({ax},{'a) Protocol 1'}, 'HShift', 0.00, 'VShift', 0.05, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_relaxation_u','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_relaxation_u.svg')

%% figure 2b
% clear ax f
f=figure;
yyaxis left
plot(da_ta(10).time,da_ta(10).disp,'LineWidth',5)
ylim([-0.6 1.5])
xlim([2500 3000])
xlabel('t [s]')
ylabel('$u [mm]$','Interpreter','latex')
yyaxis right
plot(da_ta(10).time,da_ta(10).Force_N,'Color',[0.85 0.325 0.098])
ylabel('F [N]')
yline(0,'HandleVisibility','off')%'DisplayName','Baseline')
ylim([-2e-3 0.005])
xlim([2500 3000])
ax4 = gca;
ax4.LineWidth=1;
ax4.FontSize = 20;
% ax4.YAxis(2).Exponent = 0;
% ax4.YAxis(1).Exponent = 0;
% ax4.XAxis.Exponent = -3;
box on
f.Position=[200 300 530 500];
AddLetters2Plots({ax4},{'b) Protocol 1'}, 'HShift', 0.00, 'VShift', 0.00, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_relaxation_zoom_u','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_relaxation_zoom_u.svg')


%% plot
z=log([da_ta.strain_rate]);
cmap = colormap('parula'); % take your pick (doc colormap)
zmap = linspace( min(z), max(z), length(cmap));

%% figure 7f
f=figure
for i=1:10
    color = interp1( zmap, cmap, z(i));
    plot(da_ta(i).time,da_ta(i).Force_N,'color',color);
    hold on
end
caxis([exp(min(z)), exp(max(z))])
hcb=colorbar()
hcb.Label.String='$log(\dot\epsilon) \\$';
hcb.Label.Interpreter='latex';
xlim([0 1000])
ylim([0 0.25])
xlabel('t [s]')
ylabel('F [N]')
% lgd = legend('Location','southwest','Interpreter','latex');
% lgd.FontSize = 18;
% set(gca,'yscale','log')
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'f) Protocol 6'}, 'HShift', 0.0, 'VShift', 0.08, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\F_vs_t_relaxation','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\F_vs_t_relaxation.svg')

%% figure 7e
f=figure
for i=1:10
    color = interp1( zmap, cmap, z(i));
    plot(da_ta(i).time,da_ta(i).disp,'Color',color)
    hold on
end
hold off
caxis([exp(min(z)), exp(max(z))])
hcb=colorbar()
hcb.Label.String='$log(\dot\epsilon) \\$';
hcb.Label.Interpreter='latex';
% ylim([0 0.04])
xlim([0 1000])
xlabel('t [s]')
ylabel('$u [mm]$','Interpreter','latex')
xlim([0 1000])
% lgd = legend('Location','southwest','Interpreter','latex');
% lgd.FontSize = 18;
% set(gca,'yscale','log')
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'e) Protocol 6'}, 'HShift', 0.0, 'VShift', 0.08, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_vs_t_relaxation_u','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_vs_t_relaxation_u.svg')
