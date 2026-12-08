clc
clear all
close all

%% sampling time

%%

Ts = 0.01;
p = 10;
m = 1;
%% Nominal plant

A=A;
B=B;

C = [1 1 1 1; 1 1 1 1; 1 1 1 1; 1 1 1 1];
D =  zeros(4,5)

sys = ss(A,B,C,D,Ts)

%%


%%
%%


%% linear MPC
nx = 1;
ny = 4;
nu = 5;

mpcobj = mpc(sys,Ts,p,m);

x0 = zeros(size(sys.B));

% SolverOptions.Algorithm = 'sqp'
%% Weights

% 
mpcobj.Weights = struct('MV',[0.1 0.1 0.1 0.1 1],'Output',[5 5 1 1 ]);
%% Constrain inputs
mpcobj.MV(1).Min = -4;
mpcobj.MV(1).Max = 4;

mpcobj.MV(2).Min = -5;
mpcobj.MV(2).Max = 2;

mpcobj.MV(3).Min = -4;
mpcobj.MV(3).Max = 4;

mpcobj.MV(4).Min = -2;
mpcobj.MV(4).Max = 15;

mpcobj.MV(5).Min = -0.8;
mpcobj.MV(5).Max = 0.8;


%% Constrain outputs
mpcobj.OV(1).Min = -10;
mpcobj.OV(1).Max = 10;

mpcobj.OV(2).Min = -20;
mpcobj.OV(2).Max = 20;

mpcobj.OV(3).Min = -20;
mpcobj.OV(3).Max = 50;

mpcobj.OV(4).Min = -0.8;
mpcobj.OV(4).Max = 0.8;





%% contraint softenning

mpcobj.Weights.ECR = 0.01;





