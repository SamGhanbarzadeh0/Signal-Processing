%% Code Written by Hesam Ghanbarzadeh

% Continuous- and discrete-time examples of eight elementary signals.

%% Setup
clc; clear; close all; warning off

%% Set Parameters of Figures
if usejava('desktop')
    set(0,'DefaultFigureWindowStyle','Docked')
else
    set(0,'DefaultFigureWindowStyle','normal','DefaultFigureVisible','off')
end
set(0, 'DefaultLineLineWidth', 2, 'DefaultLineMarkerSize', 8, 'DefaultAxesLineWidth', 2, ...
    'DefaultAxesFontName', 'Times New Roman', 'DefaultAxesFontSize', 14, 'DefaultAxesFontWeight', 'Bold');
set(groot,'DefaultAxesXGrid','on'); set(groot,'DefaultAxesYGrid','on'); ...
set(groot,'DefaultAxesXminorGrid','on'); set(groot,'DefaultAxesYminorGrid','on')

%% Define Time Parameters
t = -1:0.001:1; % Continuous Time
n = -10:10;    % Discrete Time

%% Define Continuous Signals
% Continuous Step Signal
U_t = t >= 0;

% Continuous Impulse Signal (Modeled as Small Pulse)
% Finite-width pulse normalized to unit numerical area.
Delta_t = double(abs(t) <= 0.01);
Delta_t = Delta_t / (sum(Delta_t) * (t(2)-t(1)));

% Rectangular Pulse Signal
Pulse_t = (t >= -0.5) & (t <= 0.5);

% Sinusoidal Signal
F = 5;              
Sin_Wave_t = sin(2 * pi * F * t);

% Exponential Signal
alpha = -5;
Exp_Wave_t = exp(alpha * t);

% Triangular Signal
Triangular_Wave_t = sawtooth(2 * pi * F * t, 0.5);

% Sawtooth Signal
Sawtooth_Wave = sawtooth(2 * pi * F * t);

% Continuous Sinc Signal
Sinc_Wave_t = sinc(t);

%% Define Discrete Signals
% Discrete Step Signal
U_n = n >= 0;

% Discrete Impulse Signal (Kronecker Delta)
Delta_n = n == 0;

% Discrete Rectangular Pulse Signal
Pulse_n = (n >= -5) & (n <= 5); 

% Discrete Sinusoidal Signal
Fs = 10; F_discrete = 2;  % 2 Hz sinusoid sampled at 10 Hz
Sin_Wave_n = sin(2 * pi * F_discrete * n / Fs);

% Discrete Exponential Signal
alpha = -0.05;
Exp_Wave_n = exp(alpha * n);

% Discrete Triangular Signal
Triangular_Wave_n = sawtooth(2 * pi * F_discrete * n / Fs, 0.5);

% Discrete Sawtooth Signal
Sawtooth_Wave_n = sawtooth(2 * pi * F_discrete * n / Fs);

% Discrete Sinc Signal
Sinc_Wave_n = sinc(n / 10);

%% Display Signals
% Continuous-time plots
figure;
subplot(4, 4, 1);
plot(t, U_t, 'Color', [0.85, 0.33, 0.10]); 
title('Continuous Step Signal');
xlabel('Time'); ylabel('Amplitude');

subplot(4, 4, 2);
plot(t, Delta_t, 'Color', [0.47, 0.67, 0.19]); 
title('Continuous Impulse Signal (Narrow Pulse)');
xlabel('Time'); ylabel('Amplitude');

subplot(4, 4, 3);
plot(t, Pulse_t, 'Color', [0.93, 0.69, 0.13]); 
title('Rectangular Pulse Signal');
xlabel('Time'); ylabel('Amplitude');

subplot(4, 4, 4);
plot(t, Sin_Wave_t, 'Color', [0, 0.45, 0.74]); 
title('Sinusoidal Signal');
xlabel('Time'); ylabel('Amplitude');

subplot(4, 4, 5);
plot(t, Exp_Wave_t, 'Color', [0.49, 0.18, 0.56]); 
title('Exponential Signal');
xlabel('Time'); ylabel('Amplitude');

subplot(4, 4, 6);
plot(t, Triangular_Wave_t, 'Color', [0.30, 0.75, 0.93]); 
title('Continuous Triangular Signal');
xlabel('Time'); ylabel('Amplitude');

subplot(4, 4, 7);
plot(t, Sawtooth_Wave, 'Color', [0.64, 0.08, 0.18]); 
title('Sawtooth Signal');
xlabel('Time'); ylabel('Amplitude');

subplot(4, 4, 8);
plot(t, Sinc_Wave_t, 'Color', [0.60, 0.40, 0.20]); 
title('Continuous Sinc Signal');
xlabel('Time'); ylabel('Amplitude');

% Discrete-time plots
subplot(4, 4, 9);
stem(n, U_n, 'LineWidth', 2, 'MarkerSize', 6, 'Color', [0.85, 0.33, 0.10]); 
title('Discrete Step Signal');
xlabel('Samples'); ylabel('Amplitude');

subplot(4, 4, 10);
stem(n, Delta_n, 'LineWidth', 2, 'MarkerSize', 6, 'Color', [0.47, 0.67, 0.19]); 
title('Discrete Impulse Signal');
xlabel('Samples'); ylabel('Amplitude');

subplot(4, 4, 11);
stem(n, Pulse_n, 'LineWidth', 2, 'MarkerSize', 6, 'Color', [0.93, 0.69, 0.13]); 
title('Discrete Rectangular Pulse Signal');
xlabel('Samples'); ylabel('Amplitude');

subplot(4, 4, 12);
stem(n, Sin_Wave_n, 'LineWidth', 2, 'MarkerSize', 6, 'Color', [0, 0.45, 0.74]);
title('Discrete Sinusoidal Signal');
xlabel('Samples'); ylabel('Amplitude');

subplot(4, 4, 13);
stem(n, Exp_Wave_n, 'LineWidth', 2, 'MarkerSize', 6, 'Color', [0.49, 0.18, 0.56]); 
title('Discrete Exponential Signal');
xlabel('Samples'); ylabel('Amplitude');

subplot(4, 4, 14);
stem(n, Triangular_Wave_n, 'LineWidth', 2, 'MarkerSize', 6, 'Color', [0.30, 0.75, 0.93]); 
title('Discrete Triangular Signal');
xlabel('Samples'); ylabel('Amplitude');

subplot(4, 4, 15);
stem(n, Sawtooth_Wave_n, 'LineWidth', 2, 'MarkerSize', 6, 'Color', [0.64, 0.08, 0.18]); 
title('Discrete Sawtooth Signal');
xlabel('Samples'); ylabel('Amplitude');

subplot(4, 4, 16);
stem(n, Sinc_Wave_n, 'LineWidth', 2, 'MarkerSize', 6, 'Color', [0.60, 0.40, 0.20]); 
title('Discrete Sinc Signal');
xlabel('Samples'); ylabel('Amplitude');

% Figure title
sgt = sgtitle('Various Continuous and Discrete Signal Types');
set(sgt, 'FontName', 'Times New Roman', 'FontSize', 18);