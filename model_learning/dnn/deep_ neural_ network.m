 data= readtable('akermanft.xls');
%%
%plotting inputs
figure(1)
set(gcf, 'Position', [100, 100, 1600, 700]);
set(gcf,'color','w');

subplot(411)
plot(data.Var1', 'r','LineWidth',1.5)
ylabel('Steering angle','Interpreter','latex')
set(gca,'FontSize',12)
set(gca,'TickLabelInterpreter','latex')

subplot(412)
plot(data.Var3', 'r','LineWidth',1.5)
ylabel('PositionX','Interpreter','latex')
set(gca,'FontSize',12)
set(gca,'TickLabelInterpreter','latex')


subplot(413)
plot(data.Var4', 'r','LineWidth',1.5)
ylabel('PositionY','Interpreter','latex')
set(gca,'FontSize',12)
set(gca,'TickLabelInterpreter','latex')

subplot(414)
plot(data.Var5', 'r','LineWidth',1.5)
ylabel('headingangle','Interpreter','latex')
set(gca,'FontSize',12)
set(gca,'TickLabelInterpreter','latex')

%%
 final_load = [data.Var1(1:end-1)'; data.Var3(1:end-1)'; data.Var4(1:end-1)'; data.Var5(1:end-1)' ]';
 %utrain_load= utrain_load'
 ytrain_load_final = [data.Var3(2:end)'; data.Var4(2:end)'; data.Var5(2:end)']';
%%
 [Var1_n, mu_Var1, sig_Var1] = dataTrainStandardized(data.Var1);
 [Var2_n, mu_Var2, sig_Var2] = dataTrainStandardized(data.Var2);
 [Var3_n, mu_Var3, sig_Var3] = dataTrainStandardized(data.Var3);
 [Var4_n, mu_Var4, sig_Var4] = dataTrainStandardized(data.Var4);
 [Var5_n, mu_Var5, sig_Var5] = dataTrainStandardized(data.Var5);

%%

%%
steering_angle = Var1_n(1:1900);
velocity = Var2_n(1:1900);
X = Var3_n(1:1900);
Y = Var4_n(1:1900);
heading = Var5_n(1:1900);

steering_angle_val = Var1_n(1800:1900);
velocity_val = Var2_n(1800:1900);
X_val = Var3_n(1800:1900);
Y_val = Var4_n(1800:1900);
heading_val = Var5_n(1800:1900);


steering_angle_ts = Var1_n(1900:end);
velocity_ts = Var2_n(1900:end);
X_ts = Var3_n(1900:end);
Y_ts = Var4_n(1900:end);
heading_ts = Var5_n(1900:end);
%%

% utrain_load = [steering_angle(1:end-1)'; Y(1:end-1)' ]';
 %ytrain_load = [Y(2:end)']';
% 
% 
%uts_load = [steering_angle_ts(1:end-1)'; Y_ts(1:end-1)']';
%yts_load = [Y_ts(2:end)']';


%% one model per  output - two features to one outputs
% utrain_load = [steering_angle(1:end-1)'; Y(1:end-1)' ]';
% ytrain_load = [Y(2:end)']';

%% multiple outputs - 5 feaures to 3 outputs
 utrain_load = [steering_angle(1:end-1)'; X(1:end-1)';  Y(1:end-1)';heading(1:end-1)']';
 %utrain_load= utrain_load'
 ytrain_load = [X(2:end)'; Y(2:end)'; heading(2:end)']';
% ytrain_load=  ytrain_load'
 
 uval_load = [steering_angle_val(1:end-1)'; X_val(1:end-1)'; Y_val(1:end-1)'; heading_val(1:end-1)' ]';
 %uval_load=uval_load'
  
 yval_load = [X_val(2:end)'; Y_val(2:end)'; heading_val(2:end)']';
 %yval_load=yval_load'
 
 uts_load = [steering_angle_ts(1:end-1)'; X_ts(1:end-1)'; Y_ts(1:end-1)'; heading_ts(1:end-1)' ]';
 %uts_load=uts_load'
  
 yts_load = [X_ts(2:end)'; Y_ts(2:end)'; heading_ts(2:end)']';
 %yts_load=yts_load'
 
 
 
 
 
 %%
 %% Create and Train Network- Load





% number number of Epoch
maxEpochs = 300;

% size of minibatch
miniBatchSize = 512;

Networklayers =  [
    featureInputLayer(4,"Name","featureinput")
    fullyConnectedLayer(30,"Name","fc_1")
    reluLayer("Name","sigmoid_1")
    fullyConnectedLayer(20,"Name","fc_2")
    reluLayer("Name","sigmoid_2")
    fullyConnectedLayer(15,"Name","fc_3")
    reluLayer("Name","sigmoid_3")
    fullyConnectedLayer(3,"Name","fc_4")
    reluLayer("Name","relu_1")
    regressionLayer("Name","regressionoutput")];


options = trainingOptions('adam', ... %optimizer for training network
    'MaxEpochs',maxEpochs, ... % Maximum number of epochs
    'MiniBatchSize',miniBatchSize, ... %Size of mini-batch
    'GradientThreshold',1, ... % Gradient threshold, specified as the comma-separated pair consisting of 'GradientThreshold' and Inf or a positive scalar. If the gradient exceeds the value of GradientThreshold, then the gradient is clipped according to GradientThresholdMethod.
    'Shuffle','once', ... %Option for data shuffling
    'Plots','training-progress',... % Plots to display during network training
    'Verbose',1, ... % Indicator to display training progress information
    'VerboseFrequency',1,... % Frequency of verbose printing
    'LearnRateSchedule','piecewise',... %Option for dropping learning rate during training
    'LearnRateDropPeriod',150,... % Number of epochs for dropping the learning rate
    'LearnRateDropFactor',0.5,... %Factor for dropping the learning rate InitialLearnRate*(this value)
    'L2Regularization',0.1,... % Factor for L2 regularization- lambda in out notation
    'ValidationFrequency',1,... %Frequency of network validation
    'InitialLearnRate', 0.001,... %Initial learning rate
    'ValidationData',[{uval_load} {yval_load}]); %Data to use for validation during training
%%


 [LoadModel, info_load] = trainNetwork(utrain_load,ytrain_load,Networklayers,options);

val_predict= predict(LoadModel, uval_load);

train_predict= predict(LoadModel, utrain_load);

test_predict = predict(LoadModel, uts_load);
final_predict=predict(LoadModel, final_load)



 %R2_tr_dnn = regression(ytrain_load(1:end,1),train_predict(1:end,1));
 %RMSE_tr_dnn= rms(ytrain_load(1:end,1),train_predict(1:end,1));
 %MAE_tr_dnn= mse(ytrain_load(1:end,1),train_predict(1:end,1));

 %R2_ts_dnn = regression(yts_load(1:end,1),test_predict(1:end,1));
 %RMSE_ts_dnn= rms(yts_load(1:end,1),test_predict(1:end,1));
 %MAE_ts_dnn= mse(yts_load(1:end,1),test_predict(1:end,1));

%(data(2:end,4))
%%
%% Plotting results



 figure(2)
set(gcf, 'Position', [100, 100, 1600, 700]);
set(gcf,'color','w');

subplot(311)
plot(data.Var3(1:1800)', 'c','LineWidth',1.5)
hold on
plot(data.Var3(1800:1900)', 'r','LineWidth',1.5)
plot( data.Var3(1900:end)', 'g','LineWidth',1.5)
plot( final_predict(1:end,1)', 'k--','LineWidth',1.5)
legend('train data', 'Validation data' ,'test data', 'prediciton','Interpreter','latex')
ylabel(' X[m]','Interpreter','latex')
set(gca,'FontSize',12)
set(gca,'TickLabelInterpreter','latex')
ax = gca;
ax.XRuler.Exponent = 0;

subplot(312)
plot(data.Var4(1:1800)', 'c','LineWidth',1.5)
hold on
plot(data.Var4(1800:1900)', 'r','LineWidth',1.5)
plot( data.Var4(1900:end)', 'g','LineWidth',1.5)
plot( final_predict(1:end,2)', 'k--','LineWidth',1.5)
legend('train data', 'Validation data' ,'test data', 'prediciton','Interpreter','latex')
ylabel('Y [m]','Interpreter','latex')

set(gca,'FontSize',12)
set(gca,'TickLabelInterpreter','latex')
ax = gca;
ax.XRuler.Exponent = 0;

subplot(313)
plot(data.Var5(1:1800)', 'c','LineWidth',1.5)
hold on
plot(data.Var5(1800:1900)', 'r','LineWidth',1.5)
plot( data.Var5(1900:end)', 'g','LineWidth',1.5)
plot( final_predict(1:end,3)', 'k--','LineWidth',1.5)
legend('train data', 'Validation data' ,'test data', 'prediciton','Interpreter','latex')
ylabel('heading[radian]','Interpreter','latex')

set(gca,'FontSize',12)
set(gca,'TickLabelInterpreter','latex')
ax = gca;
ax.XRuler.Exponent = 0;

 

figure(3)
set(gcf, 'Position', [100, 100, 1600, 700]);
set(gcf,'color','w');

subplot(211)

plot(info_load.TrainingLoss, 'r','LineWidth',1.5)
hold on
plot(info_load.ValidationLoss, 'k--','LineWidth',1.5)
legend('Training','Validation','Interpreter','latex', 'Location','northeast','Orientation','horizontal')
ylabel('RMSE','Interpreter','latex')
xlabel('# iteration','Interpreter','latex')
set(gca,'FontSize',12)
set(gca,'TickLabelInterpreter','latex')
ax = gca;
ax.XRuler.Exponent = 0;

subplot(212)
plot(info_load.TrainingLoss, 'r','LineWidth',1.5)
hold on
plot(info_load.ValidationLoss, 'k--','LineWidth',1.5)
legend('Training','Validation','Interpreter','latex')
ylabel('Loss','Interpreter','latex')
xlabel('# iteration','Interpreter','latex')
set(gca,'FontSize',12)
set(gca,'TickLabelInterpreter','latex')
ax = gca;
ax.XRuler.Exponent = 0;
 