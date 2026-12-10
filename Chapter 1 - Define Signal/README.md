# Continuous- and discrete-time signals

[Project1_CDSignals.m](Project1_CDSignals.m) plots eight elementary signal families: step, impulse, rectangular pulse, sinusoid, exponential, triangle, sawtooth, and normalized sinc.

The continuous-time grid extends from -1 to 1 s at 1 ms intervals. The discrete sequences use n = -10:10; the sinusoid has a sampling rate of 10 Hz and a frequency of 2 Hz. The continuous impulse is represented by a narrow pulse with unit numerical area, while the discrete impulse is the Kronecker delta.

Run the script in MATLAB with Signal Processing Toolbox:

    Project1_CDSignals

The figure shows eight continuous-time curves and eight discrete-time stem plots. The script resets MATLAB's workspace and figure settings.

## Results

![Continuous-time curves and discrete-time sequences](Figures/continuous_discrete_signals.png)

![Continuous-time signals](Figures/continuous_signals.png)

![Discrete-time signals](Figures/discrete_signals.png)

The continuous-time grid contains 2,001 samples, and each discrete sequence contains 21 samples. The pulse approximation to the continuous impulse has unit numerical area. The discrete impulse is nonzero only at n=0.

Numerical samples: [continuous-time signals](Results/continuous_signals.csv) and [discrete-time signals](Results/discrete_signals.csv).

To export the plots and tables, run these commands from the repository root:

    run('Chapter 1 - Define Signal/Project1_CDSignals.m')
    run('export_signals.m')
