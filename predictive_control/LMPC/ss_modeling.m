clc
clear all
close all

%% Identify nominal model

%% Loading data

% load('ML_Data.mat');


load('ackermanrandom.mat')

%%
Var1 = out.simout1.Data(2:end,5); 
Var6= out.simout1.Data(1:end-1,1);
Var7= out.simout1.Data(1:end-1,2);
Var8= out.simout1.Data(1:end-1,3);
Var9= out.simout1.Data(1:end-1,4);



Var2 = out.simout1.Data(2:end,1);


Var3 = out.simout1.Data(2:end,2);

Var4 = out.simout1.Data(2:end,3);

Var5 = out.simout1.Data(2 :end,4);


%Tout = out.T_out.Data(:);



%% 
y1 = Var2;
y2 = Var3;
y3 = Var4;
y4 = Var5;



u1 = Var1;
u2= Var6;
u3=Var7;
u4=Var8;
u5=Var9;


%%



Z = iddata([y1 y2 y3 y4 ],[u1 u2 u3 u4 u5 ],0.01,'Tstart',0);
t = Z.SamplingInstants;




subplot(411)
plot(t,Z.y(:,1)), ylabel('position X') 
title('Logged Input-Output Data')
%%

subplot(412)
plot(t,Z.y(:,2)), ylabel('position Y') 
title('Logged Input-Output Data')

subplot(413)
plot(t,Z.y(:,3)), ylabel('heading angle')

subplot(414)
plot(t,Z.y(:,4)), ylabel('steering angle')
xlabel('Engine Cycle')

%%
%1 and 5


%% 
na = eye(4);
nb = [1 1 1 1 1; 1 1 1 1 1; 1 1 1 1 1;1 1 1 1 1];
nk = 0*[1 1 1 1 1; 1 1 1 1 1; 1 1 1 1 1;1 1 1 1 1];   
sys = arx(Z,[na nb nk])


A = -[sys.A{1}(1) 0 0 0 ; 0 sys.A{6}(2) 0 0;0 0 sys.A{11}(2) 0; 0 0 0 sys.A{16}(2)];
B = [sys.B{1, 1} sys.B{1, 2} sys.B{1, 3}  sys.B{1, 4} sys.B{1, 5}; sys.B{2, 1} sys.B{2, 2}  sys.B{2, 3} sys.B{2, 4} sys.B{2, 5};sys.B{3, 1} sys.B{3, 2}  sys.B{3, 3}, sys.B{3, 4}  sys.B{3, 5};sys.B{4, 1} sys.B{4, 2} sys.B{4, 3} sys.B{4, 4} sys.B{4, 5}];
%sys.B{2};sys.B{3};sys.B{4}]; 3x5
%sys.B{1, 3} sys.B{1, 4} sys.B{1, 5}  sys.B{2, 3} sys.B{2, 4} sys.B{2, 5}
%sys.B{3, 3} sys.B{3, 4}  sys.B{3, 5};sys.B{4, 1} sys.B{4, 2} sys.B{4, 3} sys.B{4, 4} sys.B{4, 5}
  %%
  xk = [y1(1);y2(1);y3(1);y4(1)];%y2(1);y3(1)];
  uk = [u1(1);u2(1);u3(1);u4(1);u5(1)];
  k = 1;
  for i = 1:50689
      
      xk1 = A*xk + B*[u1(k);u2(k);u3(k);u4(k);u5(1)];
      
      y_hat(1:4,i) = xk1(:);  %y_hat(1:3,i) = xk1(:);
      
      xk = xk1;
      k = k+1;
  end
  
  %%


y_hat=y_hat';
  
  
%% Plotting
figure
  
subplot(411)
plot(y1)
hold on
plot(y1(1:end,1),'k--')
ylabel("positionX")

subplot(412)
plot(y2)
hold on
plot(y_hat(1:end,2),'k--')
ylabel("position Y")

subplot(413)
plot(y3)
hold on
plot(y_hat(1:end,3),'k--')
ylabel("heading angle")

subplot(414)
plot(y4)
hold on
plot(y_hat(1:end,4),'r--')

%%
