clear all
close all

%% data import

folder_path = 'C:\ASM\Labview\12_09_2023\';

% strain rate 0.002
file_name='output_12_09_2023_cyclic_erratic.csv';
file_path=strcat(folder_path,file_name);
data_set(1).strainrate=0.002;
data_set(1).packingsize=8.947/100; %in m
data_set(1).data=data_import(file_path);

% strain rate 0.0002
file_name='output_12_09_2023_cyclic_erratic_strainrate0_0002.csv';
file_path=strcat(folder_path,file_name);
data_set(2).strainrate=0.0002;
data_set(2).packingsize=8.947/100; %in m
data_set(2).data=data_import(file_path);

%% pre-processing
for i=1:2
data_set(i).data.displacement=(max(data_set(i).data.VarName3)-data_set(i).data.VarName3)/1000;
data_set(i).data.time=data_set(i).data.VarName1-data_set(i).data.VarName1(1);
data_set(i).data. strain=data_set(i).data.displacement/data_set(i).packingsize;
end

%% plot raw data
figure
yyaxis left
plot(data_set(2).data.time,data_set(2).data.VarName4)
ylabel('Forces (N)')
yyaxis right
plot(data_set(2).data.time,data_set(2).data.displacement)
ylabel('displacement (m)')

figure
plot(data_set(1).data.VarName4)
hold on
plot(data_set(2).data.VarName4)
hold off

figure
plot(data_set(1).data.displacement,data_set(1).data.VarName4)
hold on
plot(data_set(2).data.displacement,data_set(2).data.VarName4)
hold off

%% getting indices

% incremental strain experiment
for i=1:2
data_set(i).indi_ces=cycle_break_incremental(data_set(i).data);
data_set(i).zeroset_force=mean(data_set(i).data.VarName4(1:(data_set(i).indi_ces.index_par_load_start(1)-1)));
data_set(i).data.force_N=data_set(i).data.VarName4-data_set(i).zeroset_force;
end



%% F_N/strain
figure
plot(data_set(1).data.time,data_set(1).data.force_N./data_set(1).data.displacement)
hold on
plot(data_set(2).data.time,data_set(2).data.force_N./data_set(2).data.displacement)
hold off

figure
plot(data_set(1).data.time)


%% comparing responses
figure
for i=1:2
plot(data_set(i).data.time/max(data_set(i).data.time),data_set(i).data.force_N)
hold on
end
hold off 
xlabel ('time/max time')
ylabel('Forces (N)')

figure
for i=1:2
plot(data_set(i).data.time/max(data_set(i).data.time),data_set(i).data.force_N./max(data_set(i).data.force_N))
hold on
end
hold off 
xlabel ('time/max time')
ylabel('Forces/max Force')


%% 
figure
plot(data_set(1).data.strain(1305:2558),data_set(1).data.force_N(1305:2558),'DisplayName',num2str(data_set(1).strainrate))
hold on
plot(data_set(2).data.strain(1.201e04:2.438e04),data_set(2).data.force_N(1.201e04:2.438e04),'DisplayName',num2str(data_set(2).strainrate))
hold off


% all indices

indices_1=all_indices(data_set(1).data,1305,2558); % limits 1305 2558
figure
for i=1:4%length(indices_1)-1
    plot(data_set(1).data.strain(indices_1(i):indices_1(i+1)),data_set(1).data.force_N(indices_1(i):indices_1(i+1)))
    hold on
end
hold off
xlabel('strain')
ylabel('force [N]')
legend('Location','Northwest')


indices_1=all_indices(data_set(2).data,1.201e04,2.438e04); % limits 1305 2558
figure
for i=1:4%length(indices_1)-1
    plot(data_set(1).data.strain(indices_1(i):indices_1(i+1)),data_set(1).data.force_N(indices_1(i):indices_1(i+1)))
    hold on
end
hold off
xlabel('strain')
ylabel('force [N]')
legend('Location','Northwest')

%% getting hysterisis
for i=1:2
data_set(i).hysterisis=hys_terisis_incremental(data_set(i));
end

%% hystersis as a function of max strain
figure
scatter(data_set(1).hysterisis.maxstrain,data_set(1).hysterisis.hysterisis)
hold on
scatter(data_set(2).hysterisis.maxstrain,data_set(2).hysterisis.hysterisis)
hold off
xlabel('$\epsilon$','Interpreter','latex')
ylabel('Area under hysterisis curve(J)')

%% hystersis as a function of max-min strain
figure
scatter(data_set(1).hysterisis.maxstrain-data_set(1).hysterisis.minstrain,data_set(1).hysterisis.hysterisis)
hold on
scatter(data_set(2).hysterisis.maxstrain--data_set(2).hysterisis.minstrain,data_set(2).hysterisis.hysterisis)
hold off
xlabel('$\epsilon$','Interpreter','latex')
ylabel('Area under hysterisis curve(J)')


%%
diff_F=diff(data_set(1).data.force_N);
diff_epsilon=diff(data_set(1).data.strain);

figure
plot(diff_F./diff_epsilon)


