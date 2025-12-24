function process_data=sing_exp_vis_maxwell(data_set,index_start,tauy,expy,kN,kM,cM,m,u_prestress)
tic
time_before_start=data_set.VarName1(index_start)-data_set.VarName1(1)
baseline_force=mean(data_set.VarName4(1:index_start));
time_array=transpose(data_set.VarName1-data_set.VarName1(1));
uN_raw=transpose(data_set.VarName3(1)-data_set.VarName3)./1000;
uN_raw=(uN_raw.*(uN_raw>=0));
uN_dot=[0 -diff(uN_raw)./diff(time_array)];
force_array=transpose(data_set.VarName4-baseline_force);
del_t_exp=mean(diff(time_array));
del_t=del_t_exp;
datarate=1/del_t;
% 
% figure
% yyaxis left
% plot(diff(time_array))
% yyaxis right
% plot(uN_raw)

%% parameter definition
uNmax = max(uN_raw);

%% modify to inculde rest period artificially
t_artificial=0:del_t:(tauy+1);
t=[t_artificial,time_array+t_artificial(end)];
uN=(u_prestress/1000)+[zeros(size(t_artificial)),uN_raw];
force_array=[zeros(size(t_artificial)),force_array];

%% first the elastic part
FNs = kN*uN.^expy;

% figure
% plot(t,FNs)
% xlabel('t')
% ylabel('FN')

%% prefactor for viscosity calculation
prefac=kM;%*((uN/uNmax).^b);

% figure
% plot(t,prefac)
% xlabel('t')
% ylabel('prefac')


%%
Fvisc=zeros(1,length(t));
F_drift=zeros(1,length(t));

loop_limit=ceil(tauy/del_t);
for i=index_start+1:1:length(t)% index of t
  % Fvisc(i)=prefac*sum((uN(i)-uN((i-loop_limit):1:(i-1))).*exp(((((i-loop_limit):1:(i-1))-i)*del_t+tauy)/(tauy)))*del_t;
    Fvisc(i)=kM*sum((uN_dot(1:i)).*exp((kM/cM)*((((index_start:i)-i)*del_t)))*del_t;
end

% Fvisc=zeros(1,length(t));
% for i=1:1:length(t)% index of t
%     for j=1:i %index alpha
%         arg_alpha(j)=(uN_dot(1:i)).*exp((kM/cM)*(((j:i)-i)*del_t)) ;  
%     end
%     Fvisc(i)=kM*sum((uN_dot(1:i)).*exp((kM/cM)*(((1:i)-i)*del_t)))*del_t; 
%     clear arg_alpha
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
F_all=FNs+Fvisc+F_drift;

%%
figure
plot(t,force_array+FNs(2),'DisplayName','Exp')
hold on
plot(t,FNs,'DisplayName','elastic')
plot(t,F_long_timescale,'DisplayName','visc+elastic')
plot(t,F_all,'DisplayName','drift corrected')
% plot(t,F_all)
hold off
xlabel('t')
ylabel('F_e+F_{visc}')

%%
figure
plot(t,(force_array++FNs(2))/max(force_array),'DisplayName','Exp')
hold on
plot(t,FNs/max(F_all),'DisplayName','elastic')
plot(t,F_long_timescale/max(F_long_timescale),'DisplayName','visc+elastic')
plot(t,F_all/max(F_all),'DisplayName','drift corrected')
% plot(t,F_all)
hold off
title('Normalized')
xlabel('t')
ylabel('F_e+F_{visc}')

%%return data
process_data.uN=uN;
process_data.F_visc=Fvisc;
process_data.F=F_all;         ;
process_data.F_exp=force_array;
process_data.t=t;
toc
end