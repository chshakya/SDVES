clear all
close all

%% data import
filename = 'C:\ASM\Labview\16_08_2023\output_16_08_2023_cyclic_strainrate_0_0002.csv';
data_set(1).strainrate=0.0002;
data_set(1).packingsize=8.795/100; %in m
data_set(1).data=data_import(filename);

filename = 'C:\ASM\Labview\16_08_2023\output_17_08_2023_cyclic_strainrate_0_002.csv';
data_set(2).strainrate=0.002;
data_set(2).packingsize=8.795/100; %in m
data_set(2).data=data_import(filename);

filename = 'C:\ASM\Labview\16_08_2023\cyclic\output_16_08_2023_incremental_cyclic_strainrate_0_0002.csv';
data_set_incremental(1).strainrate=0.0002;
data_set_incremental(1).packingsize=8.795/100; %in m
data_set_incremental(1).data=data_import(filename);

filename = 'C:\ASM\Labview\16_08_2023\cyclic\output_17_08_2023_incremental_cyclic_strainrate_0_002.csv';
data_set_incremental(2).strainrate=0.002;
data_set_incremental(2).packingsize=8.795/100; %in m
data_set_incremental(2).data=data_import(filename);

%% pre-processing
for i=1:2
data_set(i).data.displacement=(max(data_set(i).data.VarName3)-data_set(i).data.VarName3)/1000;
data_set(i).data.time=data_set(i).data.VarName1-data_set(i).data.VarName1(1);
data_set(i).data. strain=data_set(i).data.displacement/data_set(i).packingsize;

data_set_incremental(i).data.displacement=(max(data_set_incremental(i).data.VarName3)-data_set_incremental(i).data.VarName3)/1000;
data_set_incremental(i).data.time=data_set_incremental(i).data.VarName1-data_set_incremental(i).data.VarName1(1);
data_set_incremental(i).data. strain=data_set_incremental(i).data.displacement/data_set_incremental(i).packingsize;
end

%% plot raw data
figure
plot(data_set(1).data.displacement,data_set(1).data.VarName4)
hold on
plot(data_set(2).data.displacement,data_set(2).data.VarName4)
hold off

%% getting indices

% equal strain experiment
for i=1:2
data_set(i).indi_ces=cycle_break(data_set(i).data);
data_set(i).zeroset_force=mean(data_set(i).data.VarName4(1:data_set(i).indi_ces.start_compression));
data_set(i).data.force_N=data_set(i).data.VarName4-data_set(i).zeroset_force;
end

% incremental strain experiment
for i=1:2
data_set_incremental(i).indi_ces=cycle_break(data_set_incremental(i).data);
data_set_incremental(i).zeroset_force=mean(data_set_incremental(i).data.VarName4(1:data_set_incremental(i).indi_ces.start_compression));
data_set_incremental(i).data.force_N=data_set_incremental(i).data.VarName4-data_set_incremental(i).zeroset_force;
end
%% getting hysterisis
for i=1:2
data_set(i).hysterisis=hys_terisis(data_set(i));
data_set_incremental(i).hysterisis=hys_terisis(data_set_incremental(i));
end

%% hystersis as a function of strain
figure
loglog(data_set_incremental(1).hysterisis.maxstrain,data_set_incremental(1).hysterisis.hysterisis)
hold on
scatter(data_set_incremental(2).hysterisis.maxstrain,data_set_incremental(2).hysterisis.hysterisis)
plot(data_set_incremental(2).hysterisis.maxstrain,10e6*data_set_incremental(2).hysterisis.maxstrain.^2.5)
hold off
xlabel('$\epsilon$','Interpreter','latex')
ylabel('Area under hysterisis curve(J)')
%% hystersis as a function of cycle number
figure
plot(data_set(1).hysterisis.hysterisis,'DisplayName','strainrate=0.0002')
hold on
plot(data_set(2).hysterisis.hysterisis,'DisplayName','strainrate=0.002')
hold off



%%
figure
plot(data_set_incremental(1).data.strain,data_set_incremental(1).data.force_N)
hold off

figure
scatter(data_set(1).strainrate,mean(data_set(1).hysterisis.hysterisis))
hold on
scatter(data_set(2).strainrate,mean(data_set(2).hysterisis.hysterisis))
hold off

%%
figure
plot(data_set_incremental(1).hysterisis.hysterisis./data_set_incremental(1).hysterisis.compression)
% plot(data_set().strainra
%%
diff_F=diff(data_set(1).data.force_N);
diff_strain=diff(data_set(1).data.strain);
diff_time=diff(data_set(1).data.time);
figure
yyaxis left
plot(data_set(1).data.time(2:end),movmean(diff_F./diff_time,10))
ylabel('$\dot {F}$','Interpreter','latex')
yyaxis right
plot(data_set(1).data.time(2:end),(movmean(diff_strain./diff_time,10)))
ylabel('$\dot {\epsilon}$','Interpreter','latex')
xlabel('time (s)')

diff_F=diff(data_set(2).data.force_N);
diff_strain=diff(data_set(2).data.strain);
diff_time=diff(data_set(2).data.time);
figure
yyaxis left
plot(data_set(2).data.time(2:end),movmean(diff_F./diff_time,2))
ylabel('$\dot {F}$','Interpreter','latex')
yyaxis right
plot(data_set(2).data.time(2:end),(movmean(diff_strain./diff_time,2)))
ylabel('$\dot {\epsilon}$','Interpreter','latex')
xlabel('time (s)')

