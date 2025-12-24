clear all
close all
clc

cd 'C:\Users\chand\Downloads\SDVES\scripts\';
folder_path='C:\Users\chand\Downloads\SDVES\da_ta\16_03_2024\cyclic_probing\';

%% oscillation 4% with 3000 sec pause baseline 3.5%
file_name='output_17_03_2024_cyclic_with_pause1.csv'
file_path=strcat(folder_path,file_name);
data_set=data_import(file_path);

%% different strain rates
folder_path='C:\Users\chand\Downloads\SDVES\da_ta\15_11_2023\';

%import data

packing_size=88.15;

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

%% cyclic compression around 4%

folder_path = 'C:\Users\chand\Downloads\SDVES\da_ta\16_10_2023\cyclic_probing\';
file_name='output_23_10_2023_cyclic_mean_strain_4percent_oscillation1percent_strainrate0_002.csv';
file_path=strcat(folder_path,file_name);
data_set_around4_strainrate=0.002;
data_set_around4_packingsize=9.03/100;%8.947/100; %in m
data_set_around4=data_import(file_path);

%% incremental cyclic with 0.05 baseline
folder_path='C:\Users\chand\Downloads\SDVES\da_ta\16_08_2023\cyclic\';
file_name='output_17_08_2023_incremental_cyclic_strainrate_0_002.csv'
file_path=strcat(folder_path,file_name);
data_set_cyclic=data_import(file_path);
cyclic_packing_size=8.795/100;

%% cyclic compression strainrate 2e-3 [/s] before contact
folder_path='C:\Users\chand\Downloads\SDVES\da_ta\08_07_2024\';
file_name='output_08_07_2024_cyclic_with_contact1.csv'
file_path=strcat(folder_path,file_name);
data_set_cycliconly_raw=data_import(file_path);
cycliconly_packing_size=9.48/100;
cycliconly_packing_start=12;
cycliconly_packing_contact=10.8; %[mm]
data_set_cycliconly_processed=data_set_cycliconly_raw;
data_set_cycliconly_processed.VarName3=mean(data_set_cycliconly_raw.VarName3(1:100))-data_set_cycliconly_raw.VarName3;  
data_set_cycliconly_processed.VarName4=data_set_cycliconly_raw.VarName4-mean(data_set_cycliconly_raw.VarName4(1:100));

figure
plot(data_set_cycliconly_processed.VarName3(900:1600),data_set_cycliconly_processed.VarName4(900:1600))
hold on
yline(0)
hold off

figure
plot(data_set_cycliconly_raw.VarName3(1:877),data_set_cycliconly_raw.VarName4(1:877))
hold on
plot(data_set_cycliconly_raw.VarName3(877:1553),data_set_cycliconly_raw.VarName4(877:1553))
% plot(data_set_cycliconly_raw.VarName3(1553:2229),data_set_cycliconly_raw.VarName4(1553:2229))
hold off

data_set_cycliconly_processed=data_set_cycliconly_raw;
for i=1:length(data_set_cycliconly_raw.VarName3)
if data_set_cycliconly_raw.VarName3(i)>cycliconly_packing_contact
    data_set_cycliconly_processed.VarName3(i)=cycliconly_packing_contact;
end
end

%% cyclic compression strainrate 2e-3 [/s] before contact 07092023
folder_path='C:\Users\chand\Downloads\SDVES\da_ta\07_09_2023\stepped_compression\';
file_name='output_07_09_2023_stepped_cyclic.csv'
file_path=strcat(folder_path,file_name);
data_set_cycliconly_raw=data_import(file_path);
cycliconly_packing_size=8.835/100;
cycliconly_packing_start=12;
cycliconly_packing_contact=7.6; %[mm]
data_set_cycliconly_processed=data_set_cycliconly_raw(1:4410,:);
data_set_cycliconly_processed.VarName3=mean(data_set_cycliconly_raw.VarName3(1:100))-data_set_cycliconly_raw.VarName3(1:4410);  
data_set_cycliconly_processed.VarName4=data_set_cycliconly_raw.VarName4(1:4410)-mean(data_set_cycliconly_raw.VarName4(1:100));

figure
plot(data_set_cycliconly_processed.VarName3(937:1801),data_set_cycliconly_processed.VarName4(937:1801))
hold on
yline(0)
hold off

figure
plot(data_set_cycliconly_raw.VarName3(937:1369),data_set_cycliconly_raw.VarName4(937:1369))
hold on
plot(data_set_cycliconly_raw.VarName3(1369:1801),data_set_cycliconly_raw.VarName4(1369:1801))
% plot(data_set_cycliconly_raw.VarName3(1553:2229),data_set_cycliconly_raw.VarName4(1553:2229))
hold off

data_set_cycliconly_processed=data_set_cycliconly_raw(1:4410,:);
for i=1:length(data_set_cycliconly_processed.VarName3)
if data_set_cycliconly_raw.VarName3(i)>cycliconly_packing_contact
    data_set_cycliconly_processed.VarName3(i)=cycliconly_packing_contact;
end
end

%%
clear process_data_sing_cyclic_to_zero
index_start=111;
samp_depth=8.75/100; % from exp
tauy = 1500;
expy = 3;
kN = 3300/(samp_depth^expy);
CN = 650;
w = 6; %5
b = 2;
m=-1.0e-4;
u_prestress=0.0;

process_data_sing_cyclic_to_zero=sing_exp_vis(data_set_cycliconly_processed,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);



%% oscillation 4% with 3000 sec pause baseline 3.5% 
%% time, force and displacement arrays
tic
index_start=22260;
samp_depth=91.2/1000; % from exp
tauy = 3000;
tau_s=170;
% expy = 2.5;
% kN = 870/(samp_depth^2.5);
expy = 4;
kN = 160000/(samp_depth^expy);
CN = 6000;
CN_s=1000;
w = 2.0; %5
b = 2;
w_s =1.0; %5
b_s =2;
m=-1.0e-4;
process_data=double_exp_vis(data_set,index_start,tauy,tau_s,expy,kN,CN,CN_s,w,b,w_s,b_s,m);
toc

%%
clear process_data_sing
index_start=22260;
samp_depth=91.2/1000; % from exp
tauy = 1500;
expy = 4;
kN = 65000/(samp_depth^expy);
CN = 350;
w = 6.0; %5
b = 2;
m=-1.4e-4;
u_prestress=0.5;
process_data_sing=sing_exp_vis(data_set,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);


%%
% close all
clear process_data_sing2
index_start=22260;
samp_depth=91.2/1000; % from exp
tauy = 1500;
expy = 3.0;
kN = 3800/(samp_depth^expy);
CN = 700;
w = 6.0; %5
b = 2;
m=-1.0e-4;
u_prestress=0.2;

% tauy = 1500;
% expy = 2.5;
% kN = 7e2/(samp_depth^expy);
% CN = 1.2e3;
% w = 5; %5
% b = 2;
% m=-1.0e-4;
% u_prestress=0.20;
process_data_sing2=sing_exp_vis(data_set,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);

%%
f=figure
scatter(process_data_sing2.t-tauy,process_data_sing2.F_exp,10,[0.85 0.325 0.098])
hold on
plot(process_data_sing2.t-tauy,process_data_sing2.F,'Color',[0.494 0.184 0.556],'LineWidth',2)
hold off
xlim([0,process_data_sing2.t(end)-tauy])
xlabel('$t [s]$','Interpreter','latex')
ylabel('$F [N]$','Interpreter','latex')
% legend ('Experiment','SDVES model')
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'b) Protocol 2'}, 'HShift', 0.05, 'VShift', 0.0, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\force_vs_t_relax_incomplete','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\force_vs_t_relax_incomplete.svg')
% 

%% oscillation 4% with 0 sec pause baseline 3.5% 
%old
% index_start=102;
% samp_depth=data_set_around4_packingsize; % from exp
% tauy = 1500;
% expy = 2.5;
% kN = 200000/(samp_depth^expy);
% CN = 250;
% w = 7.0; %5
% b = 2;
% m=-1.0e-4;
% u_prestress=0.02;

% from incomplete compression with relaxation
% tauy = 1500;
% expy = 3.0;
% kN = 3800/(samp_depth^expy);
% CN = 700;
% w = 6.0; %5
% b = 2;
% m=-1.0e-4;
% u_prestress=0.2;

index_start=102;
samp_depth=data_set_around4_packingsize; % from exp
tauy = 1500;
expy = 3;
kN = 1e3/(samp_depth^expy);
CN = 4e2;
w = 6.0; %5
b = 2;
m=-1.0e-4;
u_prestress=0.02;

process_data_around4=sing_exp_vis(data_set_around4,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);

%% plot 
f=figure
scatter(process_data_around4.t(15112:15729)-1500,process_data_around4.F_exp(15112:15729),10,[0.85 0.325 .098],'DisplayName','Experiment')
hold on
plot(process_data_around4.t(15112:15729)-1500,process_data_around4.F(15112:15729),'Color',[0.494 0.184 0.556],'DisplayName','SDVES Model')
hold off
ylim([-0.01 0.25])
xlabel('$t [s]$','Interpreter','latex')
ylabel('$F [N]$','Interpreter','latex')
% legend('Location','south')
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'g) Protocol 3'}, 'HShift', 0.05, 'VShift', 0.0, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_norelaxation_to_lower_level_simu','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_norelaxation_to_lower_level_simu.svg')


%% process  for different strain rates
clear process_data_sing_strainrate
index_start=101;
samp_depth=88.15/1000; % from exp
tauy = 1500;
expy = 4;
kN = 165000/(samp_depth^expy);
CN = 410;
w = 6.0; %5
b = 2;
m=-1.0e-4;
u_prestress=0;
% process_data_sing=sing_exp_vis(data_set,index_start,tauy,expy,kN,CN,w,b,m);
for i=1:10
% i=10
process_data_sing_strainrate(i).raw=sing_exp_vis(da_ta(i).raw,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);
end
%% kelvin voight
clear process_data_KV_strainrate
index_start=101;
samp_depth=88.15/1000; % from exp
tauy = 1500;
tau_s=170;
expy = 4;
kN = 0.003/(samp_depth^expy);
CN = 1e4;
w = 6.0; %5
b = 2;
m=-1.0e-4;
u_prestress=0;
% process_data_sing=sing_exp_vis(data_set,index_start,tauy,expy,kN,CN,w,b,m);
% for i=1:10
i=10
% process_data_sing_strainrate(i).raw=sing_exp_vis(da_ta(i).raw,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);
process_data_KV_strainrate(i).raw=sing_exp_kelvin_voight(da_ta(i).raw,index_start,tauy,expy,kN,CN,w,b,m,u_prestress)

%% kelvin voigt artificial
clear data_artificial
v=0.000031;
dx=0.03;
dt=0.1;
k=50;
CN = 1e4;
t_start_wait=[0:0.1:10.7];
t_wait=1000;
t_travel=dx/v;
t_travel_array_compress=[0:dt:t_travel];
t_relax=[0:dt:t_wait];
samp_depth=88.15/1000;
d_array_compress=samp_depth*t_travel_array_compress*v;
d_array_decompress=fliplr(d_array_compress);
d_relax=max(d_array_compress);
d_total=[zeros(size(t_start_wait)),d_array_compress,d_relax*ones(size(t_relax)),d_array_decompress,0*ones(size(t_relax))];
t_array=[0:dt:(length(d_total)-1)*dt];
v_array=[0,diff(d_total)./diff(t_array)];
F_array_KV=(k*d_total)+(CN*v_array);


figure
yyaxis left
plot(t_array,d_total)
yyaxis right
plot(t_array,F_array_KV)


figure
plot(process_data_KV_strainrate(i).raw.t(15000:44565)-process_data_KV_strainrate(i).raw.t(15000),process_data_KV_strainrate(i).raw.F_exp(15000:44565),'DisplayName','Exp')%,'Color',[0.85 0.325 0.098])
hold on
plot(t_array,F_array_KV,'DisplayName','KV')%,'Color',[0.494 0.184 0.556])
hold off

%% zener model
clear zener zener_time zener_disp zener_F
tau0=350; %relaxation time
t_wait=1000;
E1=290;    %spring constant 1
E2=0.6*E1;    %spring constant 2 (of Maxwell model)
v=0.000031;  %strain rate
dx=0.03; %strain in each step
a_plate=(12.2/100)*(12.2/100);
samp_depth=88.15/1000;
zener=Zener_model(E1,E2,t_wait,tau0,v,dx);
add_zero_t=transpose([0:0.1:10.7]);
zener_time=[add_zero_t;10.8+zener.t];
matrix_zero=zeros(size(add_zero_t));
zener_disp=[matrix_zero;zener.x*samp_depth];
zener_F=[matrix_zero;zener.s*a_plate];

f=figure
plot(process_data_KV_strainrate(i).raw.t(15000:44565)-process_data_KV_strainrate(i).raw.t(15000),process_data_KV_strainrate(i).raw.F_exp(15000:44565),'DisplayName','Experiment')
hold on
plot(zener_time,zener_F)
xlim([-50 3000])
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
lgd = legend('Location','south','Interpreter','latex');
lgd.FontSize = 18;
f.Position=[200 300 560 500];


figure
plot(process_data_KV_strainrate(i).raw.t(15000:44565)-process_data_KV_strainrate(i).raw.t(15000),process_data_KV_strainrate(i).raw.uN(15000:44565),'DisplayName','Experiment')
hold on
plot(zener_time,zener_disp)
hold off

%% maxwell model
tau0=6000; %relaxation time
t_wait=1000;
E1=0;    %spring constant 1
E2=380;    %spring constant 2 (of Maxwell model)
v=0.000031;  %strain rate
dx=0.03; %strain in each step
a_plate=(12.2/100)*(12.2/100);
samp_depth=88.15/1000;
maxwell=Zener_model(E1,E2,t_wait,tau0,v,dx);
add_zero_t=transpose([0:0.1:10.7]);
maxwell_time=[add_zero_t;10.8+maxwell.t];
matrix_zero=zeros(size(add_zero_t));
maxwell_disp=[matrix_zero;maxwell.x*samp_depth];
maxwell_F=[matrix_zero;maxwell.s*a_plate];

f=figure
plot(process_data_KV_strainrate(i).raw.t(15000:44565)-process_data_KV_strainrate(i).raw.t(15000),process_data_KV_strainrate(i).raw.F_exp(15000:44565),'DisplayName','Experiment')
hold on
plot(maxwell_time,maxwell_F)
xlim([-50 3000])
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
lgd = legend('Location','south','Interpreter','latex');
lgd.FontSize = 18;
f.Position=[200 300 560 500];


figure
plot(process_data_KV_strainrate(i).raw.t(15000:44565)-process_data_KV_strainrate(i).raw.t(15000),process_data_KV_strainrate(i).raw.uN(15000:44565),'DisplayName','Experiment')
hold on
plot(maxwell_time,maxwell_disp)
hold off

%%
f=figure
plot(process_data_KV_strainrate(i).raw.t(15000:44565)-process_data_KV_strainrate(i).raw.t(15000),process_data_KV_strainrate(i).raw.F_exp(15000:44565),'DisplayName','Exp','Color',[0.85 0.325 0.098])
hold on
plot(t_array,F_array_KV,'DisplayName','KV','LineWidth',2,'Color',[0.9290 0.6940 0.1250])
plot(maxwell_time,maxwell_F,'DisplayName','M','LineWidth',2,'Color',[0.4940 0.1840 0.5560])
plot(zener_time,zener_F,'DisplayName','SLS','LineWidth',2,'Color',[0.4660 0.6740 0.1880])
yline(0,'Color','black','HandleVisibility','off')
hold off
xlabel('t [s]')
ylabel('F [N]')
xlim([-50 4000])
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
lgd = legend('Location','east','Interpreter','latex');
lgd.FontSize = 18;
f.Position=[200 300 560 500];
% AddLetters2Plots({ax},{'a)'}, 'HShift', 0.05, 'VShift', 0, 'FontSize', 18)
saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_relaxation_stdmodels','epsc')
saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_relaxation_stdmodels.svg')
saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_relaxation_stdmodels.emf')
%%
f=figure
plot(process_data_KV_strainrate(i).raw.t(15000:100:44565)-process_data_KV_strainrate(i).raw.t(15000),process_data_KV_strainrate(i).raw.F_exp(15000:100:44565),'DisplayName','Experiment','Color',[0.85 0.325 0.098])
hold on
plot(process_data_KV_strainrate(i).raw.t(15000:100:44565)-process_data_KV_strainrate(i).raw.t(15000),process_data_KV_strainrate(i).raw.F(15000:100:44565),'DisplayName','KV model','Color',[0.494 0.184 0.556])
hold off
xlabel('t [s]')
ylabel('F [N]')
xlim([-50 3000])
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
lgd = legend('Location','south','Interpreter','latex');
lgd.FontSize = 18;
f.Position=[200 300 560 500];
% AddLetters2Plots({ax},{'a)'}, 'HShift', 0.05, 'VShift', 0, 'FontSize', 18)
saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_relaxation_KV_resamp','epsc')
saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_relaxation_KV_resamp.svg')


%% maxwell model
clear process_data_maxwell
index_start=101;
samp_depth=88.15/1000; % from exp
tauy = 1500;
expy = 1;
kN = 0.003/(samp_depth^expy);
kM = 0.003/(samp_depth^expy);
cM = kM*3;
m=-1.0e-4;
u_prestress=0;
% process_data_maxwell=sing_exp_vis_maxwell(data_set,index_start,tauy,expy,kN,kM,cM,m,u_prestress);
% for i=1:10
i=10;
process_data_maxwell(i).raw=sing_exp_vis_maxwell(da_ta(i).raw,index_start,tauy,expy,kN,kM,cM,m,u_prestress);


%% current best diff strainrate

index_start=101;
samp_depth=88.15/1000; % from exp
tauy = 1500;
tau_s=170;
expy = 4;
kN = 165000/(samp_depth^expy);
CN = 410;
w = 6.0; %5
b = 2;
m=-1.0e-4;
u_prestress=0;
% process_data_sing=sing_exp_vis(data_set,index_start,tauy,expy,kN,CN,w,b,m);
for i=1:10
% i=8
process_data_sing_strainrate(i).raw=sing_exp_vis(da_ta(i).raw,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);
end

%% slow relaxation
index_start=101;
samp_depth=88.15/1000; % from exp
tauy = 1500;
expy = 3.0;
kN = 3800/(samp_depth^expy);
CN = 700;
w = 6.0; %5
b = 2;
m=-1.0e-4;
u_prestress=0;

i=10;
process_data_sing_strainrate_para_step(i).raw=sing_exp_vis(da_ta(i).raw,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);

%% fast
index_start=101;
samp_depth=88.15/1000; % from exp
tauy = 1500;
expy = 2.5;
kN = 8.8e2/(samp_depth^expy);
CN = 100;
w = 7.0; %5
b = 2;
m=-1.0e-4;
u_prestress=0;
i=1;
process_data_sing_strainrate_para_step(i).raw=sing_exp_vis(da_ta(i).raw,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);

%% w sweep
clear process_data_sing_strainrate_w_var
for j=1:10
index_start=101;
samp_depth=88.15/1000; % from exp
tauy = 1500;
tau_s=170;
expy = 4;
kN = 165000/(samp_depth^expy);
CN = 410;
w_list=[1:10];%[0.1:0.1:0.9,1:10];
w = w_list(j); %5
b = 2;
m=-1.0e-4;
u_prestress=0;

i=10;
process_data_sing_strainrate_w_var(j).raw=sing_exp_vis(da_ta(i).raw,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);
close all
end

%%
figure
scatter(process_data_sing_strainrate_w_var(1).raw.t-tauy,process_data_sing_strainrate_w_var(1).raw.F_exp,10,[0.85 0.325 0.098])
hold on
for j=1:10
plot(process_data_sing_strainrate_w_var(j).raw.t-tauy,max(process_data_sing_strainrate_w_var(1).raw.F_exp)*(process_data_sing_strainrate_w_var(j).raw.F)/max(process_data_sing_strainrate_w_var(j).raw.F))
end
hold off
xlim([0, 3000])
ylabel('$^{experiment}F_N, ^{model}F_N\times\frac{max(^{experiment}F_N)}{max(^{model}F_N)}$','Interpreter','latex')
xlabel('t [s]')

%%
clear process_data_sing_strainrate_w_var
for j=1:10
index_start=101;
samp_depth=88.15/1000; % from exp
tauy = 1300;
tau_s=170;
expy = 4;
kN = 165000/(samp_depth^expy);
CN = 410;
w_list=[1:10];%[0.1:0.1:0.9,1:10];
w = w_list(j); %5
b = 2;
m=-1.0e-4;
u_prestress=0;

i=1;
process_data_sing_strainrate_w_var(j).raw=sing_exp_vis(da_ta(i).raw,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);
close all
end

figure
scatter(process_data_sing_strainrate(1).raw.t-tauy,process_data_sing_strainrate(1).raw.F_exp,10,[0.85 0.325 0.098])
hold on
for j=1:10
plot(process_data_sing_strainrate_w_var(j).raw.t-tauy+200,max(process_data_sing_strainrate(1).raw.F_exp)*(process_data_sing_strainrate_w_var(j).raw.F)/max(process_data_sing_strainrate_w_var(j).raw.F))
end
hold off
xlim([0, 3000])
ylabel('$^{experiment}F_N, ^{model}F_N\times\frac{max(^{experiment}F_N)}{max(^{model}F_N)}$','Interpreter','latex')
xlabel('t [s]')



%%
figure
plot(process_data_sing_strainrate(1).raw.uN,process_data_sing_strainrate(1).raw.F_exp)
hold on
plot(process_data_sing_strainrate(1).raw.uN,process_data_sing_strainrate(1).raw.F)
hold off

%%
figure
plot(process_data_sing_strainrate(10).raw.uN,process_data_sing_strainrate(10).raw.F_exp)
hold on
plot(process_data_sing_strainrate(10).raw.uN,process_data_sing_strainrate(10).raw.F)
hold off


%%
for i=1:10
    da_ta(i).time=da_ta(i).raw.VarName1-da_ta(i).raw.VarName1(1);
    da_ta(i).Force_N=da_ta(i).raw.VarName4-mean(da_ta(i).raw.VarName4(1:90));
    da_ta(i).disp=max(da_ta(i).raw.VarName3)-da_ta(i).raw.VarName3;
    da_ta(i).vel=(da_ta(i).disp(119)-da_ta(i).disp(101))/(da_ta(i).time(119)-da_ta(i).time(101)); %mm/s
    da_ta(i).strain_rate=da_ta(i).vel/packing_size;
end

z=log([da_ta.strain_rate]);
cmap = colormap('parula'); % take your pick (doc colormap)
cmap_model=colormap('copper'); 
zmap = linspace( min(z), max(z), length(cmap));

f=figure
for i=1:10
    col_or = interp1( zmap, cmap, z(i));
    % plot(process_data_sing_strainrate(i).raw.t,process_data_sing_strainrate(i).raw.F_exp,'color',col_or);
    % col_or = interp1( zmap, cmap_model, z(i));
    plot(process_data_sing_strainrate(i).raw.t-tauy,process_data_sing_strainrate(i).raw.F,'color',col_or);
    hold on
end
caxis([exp(min(z)), exp(max(z))])
hcb=colorbar()
hcb.Label.String='$\log(\dot\epsilon) \\$';
hcb.Label.Interpreter='latex';

xlim([0 1000])
ylim([0 0.25])
xlabel('$t [s]$','Interpreter','latex')
ylabel('$F [N]$','Interpreter','latex')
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
AddLetters2Plots({ax},{'e) Protocol 6'}, 'HShift', 0., 'VShift', 0.08, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\F_vs_t_relaxation_model','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\F_vs_t_relaxation_model.svg')
%%
for i=1:length(process_data_sing_strainrate)
    F_max_exp(i)=max(process_data_sing_strainrate(i).raw.F_exp);
    F_max_model(i)=max(process_data_sing_strainrate(i).raw.F);
end

f=figure
scatter([da_ta.strain_rate],F_max_exp,40,[0.85 0.325 0.098],'filled')
hold on
scatter([da_ta.strain_rate],F_max_model,40,[0.494 0.184 0.556],'filled')
hold off
set(gca,'xscale','log')
box on
xticks([1e-5 1e-4 1e-3 1e-2])
xlabel('$\dot\epsilon$','Interpreter','latex')
ylabel('$F_{max} [N]$','Interpreter','latex')
% legend('experiment','SDVES model','Location','southeast')
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'f) Protocol 6'}, 'HShift', 0.05, 'VShift', 0.00, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\F_max_vs_strainrate','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\F_max_vs_strainrate.svg')

%% figure 5a
f=figure
scatter(process_data_sing_strainrate(10).raw.t-tauy,process_data_sing_strainrate(10).raw.F_exp,10,[0.85 0.325 0.098])
hold on
plot(process_data_sing_strainrate(10).raw.t-tauy,process_data_sing_strainrate(10).raw.F,'LineWidth',3,'Color',[0.494 0.184 0.556])
plot(process_data_sing_strainrate_para_step(10).raw.t-tauy,process_data_sing_strainrate_para_step(10).raw.F,'LineWidth',3,'Color',[0.494 0.184 0.556],'LineStyle','--')
hold off
xlim([0,process_data_sing_strainrate(10).raw.t(end)-tauy])
xlabel('$t [s]$','Interpreter','latex')
ylabel('$F [N]$','Interpreter','latex')
% legend ('Experiment','SDVES best fit','SDVES set2')
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'a) Protocol 1'}, 'HShift', 0.05, 'VShift', 0.00, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\force_vs_t_relax_slow','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\force_vs_t_relax_slow.svg')
%%
f=figure
scatter(process_data_sing_strainrate(1).raw.t-tauy,process_data_sing_strainrate(1).raw.F_exp,20,[0.8500 0.3250 0.0980])
hold on
plot(process_data_sing_strainrate(1).raw.t-tauy,process_data_sing_strainrate(1).raw.F,'LineWidth',2,'Color',[0.4940 0.1840 0.5560])
hold off
xlim([0,process_data_sing_strainrate(1).raw.t(end)-tauy])
ylim([0 0.25])
xlim([0 1050])
xlabel('$t [s]$','Interpreter','latex')
ylabel('$F [N]$','Interpreter','latex')
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'d) Protocol 6'}, 'HShift', 0.05, 'VShift', 0.0, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\force_vs_t_relax_fast','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\force_vs_t_relax_fast.svg')

%% process for incremental cyclic

%% figure 7c
f=figure
plot(data_set_cyclic.VarName1-data_set_cyclic.VarName1(1),(data_set_cyclic.VarName3(1)-data_set_cyclic.VarName3)/1000)
xlabel('t [s]')
ylabel('u(t) [m]')
ylim([0 5e-3])
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'c) Protocol 5'}, 'HShift', 0.05, 'VShift', 0.00, 'FontSize', 18)
saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\disp_vs_t_incremental_cyclic','epsc')
saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\disp_vs_t_incremental_cyclic.svg')

%% figure 7e
f=figure
plot(data_set_cyclic.VarName1-data_set_cyclic.VarName1(1),data_set_cyclic.VarName4,'Color',[0.85 0.325 0.098])
xlabel('t [s]')
ylabel('F [N]')
ylim([0 0.9])
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'d) Protocol 5'}, 'HShift', 0.05, 'VShift', 0.00, 'FontSize', 18)
saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\force_vs_t_incremental_cyclic','epsc')
saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\force_vs_t_incremental_cyclic.svg')


%%
clear process_data_sing_cyclic 
index_start=102;
samp_depth=8.795/100; % from exp
tauy = 1500;
expy = 2.5;
kN = 800/(samp_depth^2.5);
CN = 410;
w = 7.2; %5
b = 2;
m=-1.4e-4;
u_prestress=0.6;
process_data_sing_cyclic=sing_exp_vis(data_set_cyclic,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);

%%
clear process_data_sing_cyclic
index_start=102;
samp_depth=8.795/100; % from exp
tauy = 1500;
expy = 6;
kN = 2e9/(samp_depth^expy);
CN = 400;
w = 7.2; %5
b = 2;
m=-1.4e-4;
u_prestress=0.4;
process_data_sing_cyclic=sing_exp_vis(data_set_cyclic,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);

%%
close all
clear process_data_sing_cyclic2
index_start=102;
samp_depth=8.795/100; % from exp
tauy = 1500;
expy = 2.5;
kN = 9e2/(samp_depth^expy);
CN = 9e2;
w = 4; %5
b = 2;
m=-5.0e-5;
u_prestress=0.50;
process_data_sing_cyclic2=sing_exp_vis(data_set_cyclic,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);

%% plots for thesis
f=figure
yyaxis left
plot(process_data_sing_cyclic2.t(15110:20613)-process_data_sing_cyclic2.t(15110),process_data_sing_cyclic2.uN(15110:20613))
xlabel('$t$ [s]','Interpreter','latex')
ylabel('$u(t)$ [m]','Interpreter','latex')
xlim([-0.1 580])
ylim([5e-4 5.5e-3])
yyaxis right
plot(process_data_sing_cyclic2.t(15110:20613)-process_data_sing_cyclic2.t(15110),process_data_sing_cyclic2.F_exp(15110:20613))
ylabel('$F [N]$','Interpreter','latex')
ylim([-5e-4 0.9])
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'b) Protocol 4'}, 'HShift', 0.05, 'VShift', 0, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_cyclic','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_force_vs_t_cyclic.svg')

%%
f=figure
plot(process_data_sing_cyclic2.uN(15662:16212),process_data_sing_cyclic2.F_exp(15662:16212),'DisplayName','Cycle 2','Color',[0.85 0.325 0.098])
hold on 
plot(process_data_sing_cyclic2.uN(16212:16763),process_data_sing_cyclic2.F_exp(16212:16763),'DisplayName','Cycle 3','Color',[0.85 0.325 0.098])
hold off
xlabel('displacement [m]')
ylabel('F [N]')
ylim([-0.005 0.9])
xlim([0 6e-3])
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
axis('square')
f.Position=[200 300 560 500];
box on % put box around new pair of axes
AddLetters2Plots({ax},{'b)'}, 'HShift', 0.05, 'VShift', 0, 'FontSize', 18)
saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_vs_force_cyclic','epsc')
saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_vs_force_cyclic.svg')


%%
f=figure
plot(process_data_sing_cyclic2.uN(16212:16763),process_data_sing_cyclic2.F_exp(16212:16763),'DisplayName','experiment')
xlabel('displacement [m]')
ylabel('F [N]')
ylim([-5e-2 0.9])
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
axis('square')
f.Position=[200 300 560 500];
axes('position',[.3 .66 .2 .2])
box on % put box around new pair of axes
plot(process_data_sing_cyclic2.uN(16212:16763),process_data_sing_cyclic2.F_exp(16212:16763),'DisplayName','experiment')
yline(0,'HandleVisibility','off')%'DisplayName','Baseline')
hold off
ylim([-0.2e-3 0.2e-3])
xlim([9.1e-3 9.5e-3])
hold off
ax4 = gca;
ax4.LineWidth=1;
ax4.FontSize = 14;
ax4.YAxis.Exponent = -3;
ax4.XAxis.Exponent = -3;
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'b)'}, 'HShift', 0.05, 'VShift', 0, 'FontSize', 18)
% saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\image_force_cyclic','epsc')
% saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\strain_vs_force_cyclic.svg')
axis('square')

%%
figure
plot(process_data_sing_cyclic2.uN(16212:16763),process_data_sing_cyclic2.F_exp(16212:16763),'DisplayName','experiment')
hold on
plot(process_data_sing_cyclic2.uN(16212:16763),process_data_sing_cyclic2.F(16212:16763),'DisplayName','model')
hold off
%%
figure
plot(process_data_sing_cyclic2.t,process_data_sing_cyclic2.F_exp+0.006,'DisplayName','experiment')
hold on
plot(process_data_sing_cyclic2.t,process_data_sing_cyclic2.F,'DisplayName','model')
hold off
xlabel('t [s]')
ylabel('F_N [N]')
xlim([1507 2064])
ylim ([-0.005 1])
%%
figure
plot(process_data_sing_cyclic2.F_exp)
%%
figure
plot(process_data_sing_cyclic2.uN(20612:25918),process_data_sing_cyclic2.F_exp(20612:25918))
hold on
plot(process_data_sing_cyclic2.uN(20612:25918),process_data_sing_cyclic2.F(20612:25918))
hold off

figure
plot(process_data_sing_cyclic2.uN(25393:25918),process_data_sing_cyclic2.F(25393:25918))

%%
figure
plot(process_data_sing_cyclic2.t(20612:25918),process_data_sing_cyclic2.F_exp(20612:25918))
hold on
plot(process_data_sing_cyclic2.t(20612:25918),process_data_sing_cyclic2.F(20612:25918))
hold off
%%
figure
plot(process_data_sing_cyclic2.t(25393:25895)/cyclic_packing_size,process_data_sing_cyclic2.F_exp(25393:25895))
hold on
plot(process_data_sing_cyclic2.t(25393:25895)/cyclic_packing_size,process_data_sing_cyclic2.F(25393:25895))
hold off
xlabel('t [s]')
ylabel('F [N]')

%%
figure
plot(process_data_sing_cyclic2.uN(25393:25895)/cyclic_packing_size,process_data_sing_cyclic2.F_exp(25393:25895))
hold on
plot(process_data_sing_cyclic2.uN(25393:25895)/cyclic_packing_size,process_data_sing_cyclic2.F(25393:25895))
hold off
xlabel('strain')
ylabel('F [N]')
%%  short timescale
close all
clear process_data_sing_cyclic3
index_start=102;
samp_depth=8.795/100; % from exp
tauy = 150;
expy = 4;
kN = 22000/(samp_depth^expy);
CN = 80;
w = 5; %5
b = 2;
m=0;%-5.0e-5;
u_prestress=2.0;
process_data_sing_cyclic3=sing_exp_vis(data_set_cyclic,index_start,tauy,expy,kN,CN,w,b,m,u_prestress);

figure
plot(process_data_sing_cyclic3.F_exp-process_data_sing_cyclic3.F)
xlabel('data index')
ylabel('error')

%% data comparison

%%
figure
plot(process_data_sing_cyclic2.t,process_data_sing_cyclic2.uN)
xlabel('time (s)')
ylabel('disp (m)')

figure
plot(process_data_sing_cyclic2.t,process_data_sing_cyclic2.F_exp)
xlabel('time (s)')
xlabel('F_exp (N)')

figure
plot(process_data_sing_cyclic2.t,process_data_sing_cyclic2.F)
xlabel('time (s)')
ylabel('F_model (N)')

%%
figure
plot(process_data_sing_cyclic2.uN)
ylabel('disp (m)')

figure
plot(process_data_sing_cyclic2.F_exp)
xlabel('F_exp (N)')

figure
plot(process_data_sing_cyclic2.F)
ylabel('F_model (N)')
%%
% figure
% plot(t,force_array)
% hold on
% plot(t,F_long_timescale)
% plot(t,F_all)
% hold off
% xlabel('t')
% ylabel('F_e+F_{visc}')
% saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\model_1exp.fig')


%%
error_array=process_data.F_exp-process_data.F_visc;
figure
plot(error_array)
hold on
plot(0.02+m*(process_data.uN).*process_data.t)
hold off

rms_error=sqrt(sum(error_array.^2))/length(error_array);

%%
err_or=process_data.F_exp-process_data.F;
figure
plot(error_array)
hold on
yline(0)
clear err_or

%%
err_or=process_data_sing.F_exp-process_data_sing.F;
figure
plot(error_array)
hold on
yline(0)

% new_param=error-rate*divergence(old paramter)

%% 
f=figure
plot(process_data_sing_cyclic2.t(15100:20613),process_data_sing_cyclic2.F_exp(15100:20613),'DisplayName','experiment','Color',[0.85 0.325 0.098])
hold on
plot(process_data_sing_cyclic2.t(15100:20613),process_data_sing_cyclic2.F(15100:20613),'DisplayName','SDVES model','Color',[0.494 0.184 0.556])
hold off
xlabel('$t [s]$','Interpreter','latex')
ylabel('$F [N]$','Interpreter','latex')
xlim([1500 2060])
ylim([-5e-2 0.9])
box on
% legend
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'c) Protocol 4'}, 'HShift', 0.05, 'VShift', 0.00, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\cyclic_compression_timeseries','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\cyclic_compression_timeseries.svg')

%% 
f=figure
plot(process_data_sing_cyclic2.uN(17314:17863),process_data_sing_cyclic2.F_exp(17314:17863),'DisplayName','experiment','Color',[0.85 0.325 0.098])
hold on
plot(process_data_sing_cyclic2.uN(17314:17863),process_data_sing_cyclic2.F(17314:17863),'DisplayName','SDVES model','Color',[0.494 0.184 0.556])
hold off
xlabel('$u(t) [m]$','Interpreter','latex')
ylabel('$F [N]$','Interpreter','latex')
% xlim([1500 2050])
% ylim([-5e-2 0.9])
box on
% legend('Location','southeast')
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'h) Protocol 4'}, 'HShift', 0.05, 'VShift', 0.00, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\hysterisis_strain','epsc')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\hysterisis_strain.svg')
%%
f=figure
plot(process_data_sing_cyclic2.t,process_data_sing_cyclic2.F_exp,'DisplayName','experiment')
hold on
plot(process_data_sing_cyclic2.t,process_data_sing_cyclic2.F,'DisplayName','SDVES model')
hold off

xlabel('t [s]')
ylabel('F [N]')
ylim([-5e-2 0.9])
box on

%% power law for incremental strain
%assignment
data_set_incremental.data=data_set_cyclic
data_set_incremental(1).strainrate=0.002;
data_set_incremental(1).packingsize=8.795/100;
%process
i=1
data_set_incremental(i).data.displacement=(max(data_set_incremental(i).data.VarName3)-data_set_incremental(i).data.VarName3)/1000;
data_set_incremental(i).data.time=data_set_incremental(i).data.VarName1-data_set_incremental(i).data.VarName1(1);
data_set_incremental(i).data.strain=data_set_incremental(i).data.displacement/data_set_incremental(i).packingsize;

%% getting indices

% incremental strain experiment
data_set_incremental(i).indi_ces=cycle_break_incremental(data_set_incremental(i).data);
data_set_incremental(i).zeroset_force=mean(data_set_incremental(i).data.VarName4(1:(data_set_incremental(i).indi_ces.index_par_load_start(1)-1)));
data_set_incremental(i).data.force_N=data_set_incremental(i).data.VarName4-data_set_incremental(i).zeroset_force;

%% getting hysterisis experiment

data_set_incremental(i).hysterisis=hys_terisis_incremental(data_set_incremental(i));

%% create dataset for simulation hysterisis
del_t=0.1;
t_artificial=0:del_t:(tauy+1);
data_set_simulation.indi_ces=data_set_incremental.indi_ces;
data_set_simulation.data.time=process_data_sing_cyclic2.t(length(t_artificial):end);
data_set_simulation.data.force_N=process_data_sing_cyclic2.F(length(t_artificial):end);
data_set_simulation.data.displacement=process_data_sing_cyclic2.uN(length(t_artificial):end);
data_set_simulation.data.strain=data_set_incremental.data.strain;

%% hysteresis simulation
for i=1:1
data_set_simulation(i).hysterisis=hys_terisis_incremental(data_set_simulation(i));
end

%% hystersis as a function of strain
f=figure
scatter(data_set_incremental(1).hysterisis.maxstrain(11:end),data_set_incremental(1).hysterisis.hysterisis(11:end),[],[0.85 0.325 0.098],'DisplayName','experiment')
hold on
scatter(data_set_simulation(1).hysterisis.maxstrain(11:end),data_set_simulation(1).hysterisis.hysterisis(11:end),[],[0.494 0.184 0.556],'DisplayName','SDVES model')
plot(linspace(0,0.06,30),1e0*(linspace(0,0.06,30).^3),'DisplayName','$\epsilon^3$')
hold off
set(gca,'xscale','log')
set(gca,'yscale','log')
xlabel('$\epsilon$','Interpreter','latex')
ylabel('Work done [J]')
box on
legend('Location','southeast','Interpreter','latex')
ax = gca;
ax.LineWidth=2;
ax.FontSize = 20;
axis('square')
f.Position=[200 300 560 500];
AddLetters2Plots({ax},{'i) Protocol 5'}, 'HShift', 0.05, 'VShift', 0.00, 'FontSize', 18)
saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\hysterisis_incremental_cyclic_simu','epsc')
saveas(gcf,'C:\Users\Chandan\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\hysterisis_incremental_cyclic_simu.svg')

%%
figure
scatter(data_set_incremental(1).hysterisis.maxstrain(11:end),data_set_incremental(1).hysterisis.hysterisis(11:end),'DisplayName','experiment')
hold on
scatter(data_set_simulation(1).hysterisis.maxstrain(11:end),data_set_simulation(1).hysterisis.hysterisis(11:end),'DisplayName','simulation')
plot(linspace(0,0.06,30),1e0*(linspace(0,0.06,30).^3))
hold off 
box on
% set(gca,'xscale','log')
% set(gca,'yscale','log')
xlabel('$\epsilon$','Interpreter','latex')
ylabel('Area under hysterisis curve(J)')
legend

%% Sensitivity analysis

%% a and k

clear process_data_sensitivity_a
index_start=101;
samp_depth=88.15/1000; % from exp
tauy = 1500;
expy = [1:0.5:6];
kN = 165000./(samp_depth.^expy);
CN = 410;
w = 6;
b = 2;
m=-1.0e-4;
u_prestress=0;
% process_data_sing=sing_exp_vis(data_set,index_start,tauy,expy,kN,CN,w,b,m);
for j=1:length(expy)
i=10
process_data_sensitivity_a(j).raw=sing_exp_vis(da_ta(i).raw,index_start,tauy,expy(j),kN(j),CN,w,b,m,u_prestress);
end

%% 

z=(expy);
cmap = colormap('parula'); % take your pick (doc colormap)
zmap = linspace( min(z), max(z), length(cmap));
f=figure
plot(process_data_sensitivity_a(1).raw.t,process_data_sensitivity_a(1).raw.F_exp,'LineWidth',2,'Color',[0.85 0.325 0.098])
hold on
for j=1:length(expy)
    color = interp1( zmap, cmap, z(j));
    plot(process_data_sensitivity_a(j).raw.t,process_data_sensitivity_a(j).raw.F.*max(process_data_sensitivity_a(1).raw.F_exp)/max(process_data_sensitivity_a(j).raw.F),'DisplayName',num2str(expy(j)),'Color',color)
end
box on
clim([(min(z)), (max(z))])
hcb=colorbar();
hcb.Label.String='$a \\$';
hcb.Label.Interpreter='latex';
hold off
xlabel('t [s]')
ylabel('$ max(F_{exp}) \times ^{F_{mod}} / _{max(F_{mod})}$ [N]','Interpreter','latex')
xlim([tauy 4500])
ax = gca;
ax.LineWidth=2;
ax.FontSize = 22;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
% legend
f.Position=[200 300 580 500];
AddLetters2Plots({ax},{'a) Protocol 1'}, 'HShift', 0.02, 'VShift', 0.02, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\sensitivity\a.svg')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\sensitivity\a','epsc')
clear z cmap zmap color hcb


%% b

clear process_data_sensitivity_b
index_start=101;
samp_depth=88.15/1000; % from exp
tauy = 1500;
expy = 4;
kN = 165000/(samp_depth^expy);
CN = 410;
w = 6;
b = [0:0.4:3];
m=-1.0e-4;
u_prestress=0;
% process_data_sing=sing_exp_vis(data_set,index_start,tauy,expy,kN,CN,w,b,m);
for j=1:length(b)
i=10
process_data_sensitivity_b(j).raw=sing_exp_vis(da_ta(i).raw,index_start,tauy,expy,kN,CN,w,b(j),m,u_prestress);
end

%% 
z=(b);
cmap = colormap('parula'); % take your pick (doc colormap)
zmap = linspace( min(z), max(z), length(cmap));
f=figure
plot(process_data_sensitivity_b(1).raw.t,process_data_sensitivity_b(1).raw.F_exp,'LineWidth',2,'Color',[0.85 0.325 0.098])
hold on
for j=1:length(b)
    color = interp1( zmap, cmap, z(j));
    plot(process_data_sensitivity_b(j).raw.t,process_data_sensitivity_b(j).raw.F,'DisplayName',num2str(b(j)),'Color',color)
end
box on
clim([(min(z)), (max(z))])
hcb=colorbar();
hcb.Label.String='$b \\$';
hcb.Label.Interpreter='latex';
hold off
xlabel('t [s]')
ylabel('F [N]')
xlim([tauy 4500])
ax = gca;
ax.LineWidth=2;
ax.FontSize = 22;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
f.Position=[200 300 580 500];
AddLetters2Plots({ax},{'b) Protocol 1'}, 'HShift', 0.02, 'VShift', 0.02, 'FontSize', 18)
% legend
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\sensitivity\b.svg')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\sensitivity\b','epsc')
clear z cmap zmap color

%% w
clear process_data_sensitivity_w
index_start=101;
samp_depth=88.15/1000; % from exp
tauy = 1500;
expy = 4;
kN = 165000/(samp_depth^expy);
CN = 410;
w = [1:1:6];
b = 2;
m=-1.0e-4;
u_prestress=0;
% process_data_sing=sing_exp_vis(data_set,index_start,tauy,expy,kN,CN,w,b,m);
for j=1:length(w)
i=10
process_data_sensitivity_w(j).raw=sing_exp_vis(da_ta(i).raw,index_start,tauy,expy,kN,CN,w(j),b,m,u_prestress);
end

%% 
z=(w);
cmap = colormap('parula'); % take your pick (doc colormap)
zmap = linspace( min(z), max(z), length(cmap));
f=figure
plot(process_data_sensitivity_w(1).raw.t,process_data_sensitivity_w(1).raw.F_exp,'LineWidth',2,'Color',[0.85 0.325 0.098])
hold on
for j=1:length(w)
    color = interp1( zmap, cmap, z(j));
    plot(process_data_sensitivity_w(j).raw.t,process_data_sensitivity_w(j).raw.F,'DisplayName',num2str(w(j)),'Color',color)
end
box on
clim([(min(z)), (max(z))])
hcb=colorbar();
hcb.Label.String='$w \\$';
hcb.Label.Interpreter='latex';
hold off
xlabel('t [s]')
ylabel('F [N]')
xlim([tauy 4500])
ax = gca;
ax.LineWidth=2;
ax.FontSize = 22;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
f.Position=[200 300 580 500];
AddLetters2Plots({ax},{'d) Protocol 1'}, 'HShift', 0.02, 'VShift', 0.02, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\sensitivity\w.svg')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\sensitivity\w','epsc')
clear z cmap zmap color hcb

%% C
clear process_data_sensitivity_c
index_start=101;
samp_depth=88.15/1000; % from exp
tauy = 1500;
expy = 4;
kN = 165000/(samp_depth^expy);
CN = [1 10 100 1000 10000];
w = 6;
b = 2;
m=-1.0e-4;
u_prestress=0;
% process_data_sing=sing_exp_vis(data_set,index_start,tauy,expy,kN,CN,w,b,m);
for j=1:length(CN)
i=10
process_data_sensitivity_c(j).raw=sing_exp_vis(da_ta(i).raw,index_start,tauy,expy,kN,CN(j),w,b,m,u_prestress);
end

%%
figure
plot(process_data_sensitivity_c(1).raw.t,process_data_sensitivity_c(1).raw.F_exp,LineWidth=2)
hold on
for j=1:length(CN)
    plot(process_data_sensitivity_c(j).raw.t,process_data_sensitivity_c(j).raw.F,'DisplayName',num2str(CN(j)))

end
xlabel('t [s]')
ylabel('F [N]')
xlim([tauy 4500])
legend
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\sensitivity\c.svg')
%%
z=log([CN]);
cmap = colormap('parula'); % take your pick (doc colormap)
zmap = linspace( min(z), max(z), length(cmap));
f=figure
plot(process_data_sensitivity_c(1).raw.t,process_data_sensitivity_c(1).raw.F_exp/max(process_data_sensitivity_c(1).raw.F_exp),'LineWidth',2,'Color',[0.85 0.325 0.098])
hold on
for j=1:length(CN)
    color = interp1( zmap, cmap, z(j));
    plot(process_data_sensitivity_c(j).raw.t,process_data_sensitivity_c(j).raw.F/max(process_data_sensitivity_c(j).raw.F),'DisplayName',num2str(CN(j)),'Color',color)
end
box on
clim([(min(z)), (max(z))])
hcb=colorbar();
hcb.Label.String='$\log(C_N) \\$';
hcb.Label.Interpreter='latex';
hold off
xlabel('t [s]')
ylabel('F / max(F)')
xlim([tauy 4500])
ylim([-0.3 1.3])
ax = gca;
ax.LineWidth=2;
ax.FontSize = 22;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
f.Position=[200 300 580 500];
AddLetters2Plots({ax},{'c) Protocol 1'}, 'HShift', 0.02, 'VShift', 0.02, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\sensitivity\c_Fmax_norm.svg')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\sensitivity\c_Fmax_norm','epsc')
clear z cmap zmap color

%% tau
clear process_data_sensitivity_tau
index_start=101;
samp_depth=88.15/1000; % from exp
tauy = [0:500:6000];
expy = 4;
kN = 165000/(samp_depth^expy);
CN = 410;
w = 6;
b = 2;
m=-1.0e-4;
u_prestress=0;
% process_data_sing=sing_exp_vis(data_set,index_start,tauy,expy,kN,CN,w,b,m);
for j=1:length(tauy)
i=10;
process_data_sensitivity_tau(j).raw=sing_exp_vis(da_ta(i).raw,index_start,tauy(j),expy,kN,CN,w,b,m,u_prestress);
end

%% 
% color calibration
z=(tauy);
cmap = colormap('parula'); % take your pick (doc colormap)
zmap = linspace( min(z), max(z), length(cmap));

% f=figure
% for i=1:10
%     color = interp1( zmap, cmap, z(i));
%     plot(da_ta(i).time,da_ta(i).Force_N,'color',color);
%     hold on
% end
% caxis([exp(min(z)), exp(max(z))])
% hcb=colorbar()
% hcb.Label.String='$log(\dot\epsilon) \\$';
% hcb.Label.Interpreter='latex';

f=figure
plot(process_data_sensitivity_tau(1).raw.t,process_data_sensitivity_tau(1).raw.F_exp,'Color',[0.85 0.325 0.098],'LineWidth',2)
hold on
for j=2:length(tauy)
    clear log_ic index_start_sim
    log_ic=process_data_sensitivity_tau(j).raw.F==0;
    index_start_sim=sum(log_ic)-index_start;
    color = interp1( zmap, cmap, z(j));
    plot(process_data_sensitivity_tau(j).raw.t(index_start_sim:end)-process_data_sensitivity_tau(j).raw.t(index_start_sim),process_data_sensitivity_tau(j).raw.F(index_start_sim:end),'DisplayName',num2str(tauy(j)),'color',color)
end
caxis([(min(z)), (max(z))])
hcb=colorbar()
hcb.Ruler.Exponent=3;
hcb.Label.String='$\tau [s]\\$';
hcb.Label.Interpreter='latex';
hold off
xlabel('t [s]')
ylabel('F [N]')
% xlim([0 4500])
% legend
box on
ax = gca;
ax.LineWidth=2;
ax.FontSize = 22;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
f.Position=[200 300 580 500];
AddLetters2Plots({ax},{'e) Protocol 1'}, 'HShift', 0.01, 'VShift', 0.05, 'FontSize', 18)
% AddLetters2Plots({ax},{'c) Protocol 6'}, 'HShift', 0.4, 'VShift', 0.0, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\sensitivity\tau.svg')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\sensitivity\tau','epsc')

%% uc
clear process_data_sensitivity_uc
index_start=101;
samp_depth=88.15/1000; % from exp
tauy = 1500;
expy = 4;
kN = 165000/(samp_depth^expy);
CN = 410;
w = 6;
b = 2;
m=-1.0e-4;
i=10;
u_max=(max(da_ta(i).raw.VarName3)-min(da_ta(i).raw.VarName3))/1000;
uc=[u_max/10:u_max/10:2*u_max];
u_prestress=0;
% process_data_sing=sing_exp_vis(data_set,index_start,tauy,expy,kN,CN,w,b,m);
for j=1:length(uc)
i=10;
process_data_sensitivity_uc(j).raw=sing_exp_vis_uc(da_ta(i).raw,index_start,tauy,expy,kN,CN,w,b,m,u_prestress,uc(j));
end

%% 
z=(uc);
cmap = colormap('parula'); % take your pick (doc colormap)
zmap = linspace( min(z), max(z), length(cmap));
f=figure
plot(process_data_sensitivity_uc(1).raw.t,process_data_sensitivity_uc(1).raw.F_exp/max(process_data_sensitivity_uc(1).raw.F_exp),'LineWidth',2,'Color',[0.85 0.325 0.098])
hold on
for j=1:length(uc)
    color = interp1( zmap, cmap, z(j));
    plot(process_data_sensitivity_uc(j).raw.t,process_data_sensitivity_uc(j).raw.F/max(process_data_sensitivity_uc(j).raw.F),'DisplayName',num2str(uc(j)),'Color',color)
end
box on
clim([(min(z)), (max(z))])
hcb=colorbar();
hcb.Ruler.Exponent=-3;
hcb.Label.String='$u_c [m]\\$';
hcb.Label.Interpreter='latex';
hold off
xlabel('t [s]')
ylabel('F / max(F)')
xlim([tauy 4500])
ylim([-0.4 1.2])
ax = gca;
ax.LineWidth=2;
ax.FontSize = 22;
% ax.YAxis.Exponent = 3;
% ax.XAxis.Exponent = 3;
axis('square')
f.Position=[200 300 580 500];
AddLetters2Plots({ax},{'f) Protocol 1'}, 'HShift', 0.02, 'VShift', 0.01, 'FontSize', 18)
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\sensitivity\uc.svg')
saveas(gcf,'C:\Users\chand\OneDrive - UvA\paper_writing\cyclic_compression_anil_luca\images\sensitivity\uc','epsc')
clear z cmap zmap color hcb