function process_data=double_exp_vis(data_set,index_start,tauy,tau_s,expy,kN,CN,CN_s,w,b,w_s,b_s,m)
time_before_start=data_set.VarName1(index_start)-data_set.VarName1(1)
baseline_force=mean(data_set.VarName4(1:index_start));
time_array=transpose(data_set.VarName1-data_set.VarName1(1));
uN_raw=transpose(data_set.VarName3(1)-data_set.VarName3)./1000;
uN_raw=uN_raw.*(uN_raw>=0);
force_array=transpose(data_set.VarName4-baseline_force);
del_t_exp=mean(diff(time_array));
del_t=del_t_exp;
datarate=1/del_t;

figure
yyaxis left
plot(diff(time_array))
yyaxis right
plot(uN_raw)

%% parameter definition
uNmax = max(uN_raw);

%% modify to inculde rest period artificially
t_artificial=0:del_t:(tauy+1);
t=[t_artificial,time_array+t_artificial(end)];
uN=[zeros(size(t_artificial)),uN_raw];
force_array=[zeros(size(t_artificial)),force_array];

%% first the elastic part
FNs = kN*uN.^expy;

figure
plot(t,FNs)
xlabel('t')
ylabel('FN')

%% prefactor for viscosity calculation
prefac=2*(CN/(tauy.^2))*((uN/uNmax).^b);
prefac_s=2*(CN_s/(tau_s.^2))*((uN/uNmax).^b_s);
figure
plot(t,prefac)
xlabel('t')
ylabel('prefac')


%%
Fvisc=zeros(1,length(t));
Fvisc_short=zeros(1,length(t));
F_drift=zeros(1,length(t));
% for i=ceil(tauy/del_t)+index_start+1:1:length(t)% index of t
%     arg_alpha=zeros(1,length(t));
%     arg_alpha_short=zeros(1,length(t));
%     for j=(i-ceil(tauy/del_t)):1:(i-1)
%         arg_alpha(j)=(uN(i)-uN(j))*exp(w*((j-i)*del_t+tauy)/(tauy)) ;
%         arg_alpha_short(j)=(uN(i)-uN(j))*exp(w_s*((j-i)*del_t+tau_s)/(tau_s)) ; 
%     end
%     Fvisc(i)=prefac(i)*sum(arg_alpha)*del_t;
%     Fvisc_short(i)=prefac_s(i)*sum(arg_alpha_short)*del_t;
%     % clear arg_alpha
% end
loop_limit=ceil(tauy/del_t);
loop_limit_s=ceil(tau_s/del_t);
for i=loop_limit+index_start+1:1:length(t)% index of t
    Fvisc(i)=prefac(i)*sum((uN(i)-uN((i-loop_limit):1:(i-1))).*exp(w*((((i-loop_limit):1:(i-1))-i)*del_t+tauy)/(tauy)))*del_t;
    Fvisc_short(i)=prefac_s(i)*sum((uN(i)-uN((i-loop_limit_s):1:(i-1))).*exp(w_s*((((i-loop_limit_s):1:(i-1))-i)*del_t+tau_s)/(tau_s)))*del_t;
    % clear arg_alpha
end

% loop_limit=ceil(tau_s/del_t);
% for i=loop_limit+index_start+1:1:length(t)% index of t
%      Fvisc_short(i)=prefac_s(i)*sum((uN(i)-uN((i-loop_limit):1:(i-1))).*exp(w_s*((((i-loop_limit):1:(i-1))-i)*del_t+tau_s)/(tau_s)))*del_t;
% end
%% corrective drift
F_drift(index_start:end)=uN(index_start:end).*(m*(t(index_start:end)-t(index_start)));

%%
figure
plot(t,Fvisc)
xlabel('t')
ylabel('Fvisc')


%%
F_long_timescale=FNs+Fvisc;
F_long_short=FNs+Fvisc+Fvisc_short;
F_all=FNs+Fvisc+Fvisc_short+F_drift;

%%
figure
plot(t,force_array)
hold on
plot(t,F_long_timescale)
plot(t,F_long_short)
plot(t,F_all)
hold off
xlabel('t')
ylabel('F_e+F_{visc}')

%%return data
process_data.uN=uN;
process_data.F_visc=Fvisc;
process_data.F=F_all;         ;
process_data.F_exp=force_array;
process_data.t=t;

end