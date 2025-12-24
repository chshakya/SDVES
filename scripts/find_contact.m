close all

data_set=output17082023indent1;
diff_delta=diff(data_set.VarName3).*(abs(diff(data_set.VarName3))>=0.007);
log_ic=diff_delta==0;
diff_logic=diff(log_ic);
start_logic=diff_logic.*(diff_logic<0);
indices_start=find(start_logic)+1;
stop_logic=diff_logic.*(diff_logic>0);
indices_stop=find(stop_logic)+1;

figure
yyaxis left
plot(data_set.VarName1(2:end),diff_delta)
yyaxis right
plot(data_set.VarName1,data_set.VarName3)

cou_nt=1;
for i=1:2:length(indices_start)
    indices_start_compression(cou_nt)=indices_start(i);
    indices_start_decompression(cou_nt)=indices_start(i+1);
    indices_stop_compression(cou_nt)=indices_stop(i);
    indices_stop_decompression(cou_nt)=indices_stop(i+1);
    cou_nt=cou_nt+1;
end





figure
plot(data_set.VarName1(2:end),diff_delta)

figure
for i=1:cou_nt-1
    ran_ge=indices_start_compression(i):indices_stop_decompression(i);
    plot(data_set.VarName3(ran_ge),data_set.VarName4(ran_ge))
    hold on
end
hold off

figure
yyaxis left
plot(data_set.VarName1,data_set.VarName4)
yyaxis right
plot(data_set.VarName1,data_set.VarName3)

figure
plot(data_set.VarName3,data_set.VarName4)