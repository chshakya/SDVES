%%
function indi_ces=cycle_break_incremental(data_set)
% data_set=data_set_incremental(1).data;
target_disp=max(data_set.VarName3)-data_set.VarName2;
diff_target=diff(target_disp);

tolerance_target_error=1e-4;

diff_target_load=diff_target.*(diff_target>tolerance_target_error);
diff_target_unload=diff_target.*(diff_target<-tolerance_target_error);
load_indices=find(diff_target_load);
unload_indices=find(diff_target_unload);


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

%% Assignment
indi_ces.index_par_load_start=index_par_load_start;
indi_ces.index_par_unload_start=index_par_unload_start;
indi_ces.index_par_unload_end=index_par_unload_end;

end