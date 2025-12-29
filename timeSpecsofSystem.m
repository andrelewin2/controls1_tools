clear;
clc;
hold off;

syms wn s z wn 

%zeta
z = 1/10
wn = 5
%steady state
n = 1
step = 0.1
length = 20

tiledlayout(2,1)

timeSpecs(wn, z, n, step, length)




function timeSpecs(wn, z, n, step, length)
    %normal perameters
    tn = 0:step:length;
    wd = wn*(1 - z^2)^(1/2);
    b = atan(sqrt(1-z^2)/z);
    nA = n*ones(1,size(tn,2));
    
    sn = s(tn,n,z,wn,wd,b);
    plot(tn,sn,'b');
    hold on
    
    %steady-state
    tss = 0:step:length;
    plot(tss,nA,'r:');
    hold on;
    
    %rise time
    tr = (pi-b)/wd
    plot(tr,s(tr,n,z,wn,wd,b),'o','MarkerSize',10,'MarkerFaceColor',[1,0,0],'MarkerEdgeColor','b');
    hold on;
    
    %peak time
    tp = pi/wd
    plot(tp,s(tp,n,z,wn,wd,b),'o','MarkerSize',10,'MarkerFaceColor',[1,0,0],'MarkerEdgeColor','b');
    hold on;
    
    %maximum overshoot
    Mp = exp(-z*pi/sqrt(1-z^2))
    plot(tn,Mp.*nA + 1,'--');
end

function o = s(t,n,z,wn,wd,b)
    o = n.*(1 - (exp(-z.*wn.*t).*sin(wd.*t+b))./sqrt(1-z^2));
end