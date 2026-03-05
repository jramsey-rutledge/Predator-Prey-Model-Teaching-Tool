clear
clc
close all

%% Initial populations

x0 = 40;   % prey
y0 = 9;    % predators

%% Model parameters

a = 0.5;    % prey growth
b = 0.02;   % predation
c = 0.3;    % predator death
d = 0.01;   % predator growth

%% Simulation settings

dt = 0.01;
T = 50; % Try changing this!

%% Run simulation

[t,x,y] = predator_prey_model(x0,y0,a,b,c,d,dt,T);

%% Plot populations

figure

plot(t,x,'LineWidth',2)
hold on
plot(t,y,'LineWidth',2)

xlabel('Time')
ylabel('Population')
title('Predator-Prey Dynamics')

legend('Prey','Predators')
grid on

%% Phase plot

figure

plot(x,y,'LineWidth',2)

xlabel('Prey Population')
ylabel('Predator Population')
title('Predator-Prey Phase Plot')

grid on

%% Extension Questions

% What happens if there are more predators initially?

% What happens if predators die faster?

% What happens if prey reproduce faster?

% Can the predators go extinct?