function indi_ces=all_indices(data_set,index_start,index_stop)
% data_set=data_set_incremental(1).data;
target_disp=max(data_set.VarName3(index_start:index_stop))-data_set.VarName2(index_start:index_stop);
diff_target=diff(target_disp);

tolerance_target_error=1e-4;

diff_target_all=diff_target.*((diff_target>tolerance_target_error)+(diff_target<-tolerance_target_error));
indi_ces=find(diff_target_all)+index_start;
end