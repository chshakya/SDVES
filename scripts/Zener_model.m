function zener=Zener_model(E1,E2,t_wait,tau0,v,dx)

% tau0=500; %relaxation time
k=0;     % NON-LINEAR RELAXATION: tau=tau0*exp(k*xi) with xi strain at beginning of interval; k=0—>linear
% E1=1000;    %spring constant 1
% E2=E1;    %spring constant 2 (of Maxwell model)
T=t_wait;    %waiting time in "relaxation interval"
% v=0.0002;  %strain rate
% dx=0.03; %strain in each step
Ti=dx/v; %time during whichj strain increases
N=1;    %number of compression steps
 

Nst=10000;  %number of data points in each interval
x=[];     % stores strain
t=[];     % stores time
s=[];     % stores stress
te=0;xe=0;se=0;  %values at end of the last step
 

dsdt=[];  %stores ds/dt at beginning of each relaxation interval
%COMPRESSION:
for i=1:N
    %(1) increase x at constant v:
    tau=tau0*exp(-k*xe);  %allow non-linear relaxation
    dt=Ti/Nst;            %sampling time
    ti=[dt:dt:Ti]';
    t=[t;te+ti];
    xi=xe+v*[dt:dt:Ti]';
    x=[x;xi];
    si=se*exp(-ti/tau)+(E1*xe+E2*v*tau)*(1-exp(-ti/tau))+E1*v*ti;
    s=[s;si];
    xe=x(end);
    se=s(end);
    te=t(end); 
    %(2) waiting time, relaxation:
    tau=tau0*exp(-k*xe);  %allow non-linear 
    dt=T/Nst;
    ti=[dt:dt:T]';
    t=[t;te+ti];
    xi=xe+0*[dt:dt:T]';
    x=[x;xi];
    si=se*exp(-ti/tau)+(E1*xe)*(1-exp(-ti/tau));
    s=[s;si];
    dsdt(i)=(E1*xe-se)/tau;
    xe=x(end);
    se=s(end);
    te=t(end);
    

end
%DECOMPRESS (same but v--> -v:
for i=1:N
    

    dt=Ti/Nst;
    ti=[dt:dt:Ti]';
    t=[t;te+ti];
    xi=xe-v*[dt:dt:Ti]';
    x=[x;xi];
    si=se*exp(-ti/tau)+(E1*xe-E2*v*tau)*(1-exp(-ti/tau))-E1*v*ti;
    s=[s;si];
    xe=x(end);
    se=s(end);
    te=t(end);
    %waiting time:
    dt=T/Nst;
    ti=[dt:dt:T]';
    t=[t;te+ti];
    

    xi=xe+0*[dt:dt:T]';
    x=[x;xi];
    si=se*exp(-ti/tau)+(E1*xe)*(1-exp(-ti/tau));
    s=[s;si];
    dsdt(N+i)=(E1*xe-se)/tau;
    xe=x(end);
    se=s(end);
    te=t(end);
    

end
 

% figure
% yyaxis left
% plot(t,s)
% yyaxis right
% plot(t,x)
% xlabel('t')
% ylabel('stress')
% 
% figure
% plot(dsdt,'o-m')
% xlabel('cycle')
% ylabel('ds/dt')

%% return
zener.t=t;
zener.x=x;
zener.s=s;

end