%%

clear all
close all

%% data import

filename = 'C:\ASM\Labview\16_08_2023\cyclic\output_17_08_2023_incremental_cyclic_strainrate_0_002.csv';
data_set_incremental(1).strainrate=0.0002;
data_set_incremental(1).packingsize=8.795*10; %in mm
data_set_incremental(1).data=data_import(filename);

for i=1:1
data_set_incremental(i).data.displacement=(max(data_set_incremental(i).data.VarName3)-data_set_incremental(i).data.VarName3)/1000;
data_set_incremental(i).data.time=data_set_incremental(i).data.VarName1-data_set_incremental(i).data.VarName1(1);
data_set_incremental(i).data. strain=data_set_incremental(i).data.displacement/data_set_incremental(i).packingsize;
end

%%
% function indi_ces=cycle_break_incremental(data_set)
data_set=data_set_incremental(1).data;
target_disp=max(data_set.VarName3)-data_set.VarName2;
diff_target=diff(target_disp);
tolerance_target_error=1e-4;
diff_target_load=diff_target.*(diff_target>tolerance_target_error);
diff_target_unload=diff_target.*(diff_target<-tolerance_target_error);
load_indices=find(diff_target_load);
unload_indices=find(diff_target_unload);

figure
plot(data_set.displacement*100)
hold on
plot(target_disp)
hold off

figure
plot(data_set.displacement*100)
hold on
plot(target_disp)
plot(diff_target)
plot(diff_target_load,'DisplayName','load')
plot(diff_target_unload,'DisplayName','unload')
hold off
legend

figure
plot(diff_target_load,'DisplayName','load')
hold on
plot(diff_target_unload,'DisplayName','unload')
hold off
legend

%% simulated triggers
trigger_load=zeros(1,length(target_disp));
for i=1:length(load_indices)
    trigger_load(load_indices(i))=1;
end

trigger_unload=zeros(1,length(target_disp));
for i=1:length(unload_indices)
    trigger_unload(unload_indices(i))=-1;
end

figure
plot(diff_target)
hold on
plot(trigger_load)
plot(trigger_unload)
hold off



figure
plot(diff_target)
hold on
plot(trigger_load)
plot(trigger_unload)
hold off


%% cycle pairing algorithm

count=1;
tolerance_error=1e-4;
for i=1:max(length(load_indices),length(unload_indices))-1
    if abs((diff_target_load(load_indices(i)))+(diff_target_unload(unload_indices(i))))<tolerance_error
        index_par_load_start(count)=load_indices(i)+2;
        index_par_unload_start(count)=unload_indices(i)+2;
        count=count+1;
    elseif abs((diff_target_load(load_indices(i+1)))+(diff_target_unload(unload_indices(i))))<tolerance_error
        index_par_load_start(count)=load_indices(i+1)+2;
        index_par_unload_start(count)=unload_indices(i)+2;
        i=i+1;
        count=count+1;
        if i>max(length(load_indices),length(unload_indices))
            break
        end
%     elseif abs(diff_target_load(i-1))==abs(diff_target_unload(i))
%          index_par_load_start(count)=load_indices(i-1)+2;
%          index_par_unload_start(count)=unload_indices(i)+2;
%          i=i+1;
    else
        break
    end

end
index_par_unload_end=[index_par_load_start(2:end) unload_indices(end)];

%% plot pair check
trigger_load_pair_compression=zeros(1,length(target_disp));
for i=1:length(index_par_load_start)
    trigger_load_pair_compression(index_par_load_start(i))=1;
end

trigger_load_pair_decompression=zeros(1,length(target_disp));
for i=1:length(index_par_unload_start)
    trigger_load_pair_decompression(index_par_unload_start(i))=1;
end

figure
plot(diff_target*10)
hold on
plot(trigger_load_pair_compression)
plot(-trigger_load_pair_decompression)
hold off

figure
plot(diff_target_load*10)
hold on
plot(diff_target_unload*10)
for i =1:max(length(index_par_load_start),length(index_par_unload_start))
scatter([index_par_load_start(i) index_par_unload_start(i)],[trigger_load_pair_compression(index_par_load_start(i)) -trigger_load_pair_decompression(index_par_unload_start(i))])
end
hold off

figure
plot(diff_target_load*10)
hold on
plot(diff_target_unload*10)
for i =1:max(length(index_par_load_start),length(index_par_unload_start))
scatter([index_par_load_start(i) index_par_unload_end(i)],[trigger_load_pair_compression(index_par_load_start(i)) -trigger_load_pair_decompression(index_par_unload_end(i))])
end
hold off

figure
yyaxis left
plot(data_set.displacement*200)
hold on
yyaxis right
for i =1:max(length(index_par_load_start),length(index_par_unload_start))
scatter([index_par_load_start(i) index_par_unload_end(i)],[trigger_load_pair_compression(index_par_load_start(i)) -trigger_load_pair_decompression(index_par_unload_end(i))])
end
hold off

%%

col_array=parula(length(unload_indices));

for i=1:length(unload_indices)-1
% i=1;
figure
range_load=index_par_load_start(i):index_par_unload_start(i);
plot(data_set.time(range_load),data_set.displacement(range_load),'r')
hold on
range_unload=index_par_unload_start(i):index_par_load_start(i+1);
plot(data_set.time(range_unload),data_set.displacement(range_unload),'b')
hold off
end
hold off

log_ic=diff_target==0;
diff_logic=diff(log_ic);
%%
figure
yyaxis left
plot(data_set.displacement)
yyaxis right
plot(diff_target)

%%
start_logic=diff_logic.*(diff_logic<0);

end_exp_index=length(data_set.VarName4);

figure
yyaxis left
plot(data_set.VarName3)
yyaxis right
plot(start_logic)

%%

indices_start=find(start_logic)+1;
stop_logic=diff_logic.*(diff_logic>0);
indices_start=[indices_start;end_exp_index];


figure
yyaxis left
plot(data_set.VarName1(2:end),diff_target)
yyaxis right
plot(data_set.VarName1,data_set.VarName3)

cou_nt=1;
for i=12:2:length(indices_start)-1
    indices_start_compression(cou_nt)=indices_start(i);
    indices_start_decompression(cou_nt)=indices_start(i+1);
    cou_nt=cou_nt+1;
end
indices_start_compression=[indices_start_compression end_exp_index];

figure
for i=1:cou_nt-1
    ran_ge=indices_start_compression(i):indices_start_decompression(i);
    plot(data_set.VarName3(ran_ge),data_set.VarName4(ran_ge))
    hold on
end
hold off
title('loading curve')

figure
for i=1:cou_nt-1
    ran_ge=indices_start_decompression(i):indices_start_compression(i+1);
    plot(data_set.VarName3(ran_ge),data_set.VarName4(ran_ge))
    hold on
end
hold off
title('unloading curve')

i=68;
    figure
    range_comp=indices_start_compression(i):indices_start_decompression(i);
    plot(data_set.strain(range_comp),data_set.VarName4(range_comp))
    hold on
    range_decomp=indices_start_decompression(i):indices_start_compression(i+1);
    plot(data_set.strain(range_decomp),data_set.VarName4(range_decomp))
    legend('Location','Northwest')
    

for i=1:cou_nt-1
    range_comp=indices_start_compression(i):indices_start_decompression(i);
    plot(data_set.strain(range_comp),data_set.VarName4(range_comp))
    hold on
    range_decomp=indices_start_decompression(i):indices_start_compression(i+1);
    plot(data_set.strain(range_decomp),data_set.VarName4(range_decomp))
end
hold off
title('full cycle')

indi_ces.index_par_load_start=index_par_load_start;
indi_ces.index_par_unload_start=index_par_unload_start;
indi_ces.index_par_unload_end=index_par_unload_end;
% end