run(fullfile(fileparts(mfilename('fullpath')),'Chapter 1 - Define Signal','Project1_CDSignals.m'));

root = fileparts(mfilename('fullpath'));
base = fullfile(root,'Chapter 1 - Define Signal');
out = fullfile(base,'Figures');
results = fullfile(base,'Results');
if ~isfolder(out), mkdir(out); end
if ~isfolder(results), mkdir(results); end

assert(numel(t)==2001 && numel(n)==21);
assert(abs(sum(Delta_t)*(t(2)-t(1))-1)<1e-12);
assert(nnz(Delta_n)==1 && Delta_n(n==0));
assert(nnz(Pulse_n)==11);
assert(abs(Sinc_Wave_n(n==0)-1)<1e-12);
assert(max(abs(Sin_Wave_n-sin(2*pi*2*n/10)))<1e-12);

fig = gcf;
set(fig,'WindowStyle','normal','Color','w','Position',[50 50 1800 1400]);
drawnow;
exportgraphics(fig,fullfile(out,'continuous_discrete_signals.png'),'Resolution',150);

labels = {'Unit step','Impulse','Rectangular pulse','Sinusoid', ...
    'Exponential','Triangular wave','Sawtooth wave','Normalized sinc'};
continuous = {U_t,Delta_t,Pulse_t,Sin_Wave_t,Exp_Wave_t, ...
    Triangular_Wave_t,Sawtooth_Wave,Sinc_Wave_t};
discrete = {U_n,Delta_n,Pulse_n,Sin_Wave_n,Exp_Wave_n, ...
    Triangular_Wave_n,Sawtooth_Wave_n,Sinc_Wave_n};
colors = [0.85 0.33 0.10;0.47 0.67 0.19;0.93 0.69 0.13;0 0.45 0.74; ...
    0.49 0.18 0.56;0.30 0.75 0.93;0.64 0.08 0.18;0.60 0.40 0.20];

for domain=1:2
    fig=figure('WindowStyle','normal','Visible','off','Color','w', ...
        'Position',[50 50 1500 1000]);
    layout=tiledlayout(4,2,'TileSpacing','compact','Padding','compact');
    for k=1:8
        ax=nexttile;
        if domain==1
            plot(ax,t,continuous{k},'Color',colors(k,:));
            xlabel(ax,'Time (s)');
        else
            stem(ax,n,discrete{k},'Color',colors(k,:),'MarkerSize',4);
            xlabel(ax,'Sample index');
        end
        title(ax,labels{k});
        ylabel(ax,'Amplitude');
        grid(ax,'on');
        ax.FontSize=11;
    end
    if domain==1
        title(layout,'Continuous-time signals');
        name='continuous_signals.png';
    else
        title(layout,'Discrete-time signals');
        name='discrete_signals.png';
    end
    exportgraphics(fig,fullfile(out,name),'Resolution',150);
    close(fig);
end

variableNames={'Time','Step','Impulse','RectangularPulse','Sinusoid', ...
    'Exponential','Triangle','Sawtooth','Sinc'};
data=table(t(:),'VariableNames',variableNames(1));
for k=1:8,data.(variableNames{k+1})=continuous{k}(:);end
writetable(data,fullfile(results,'continuous_signals.csv'));
data=table(n(:),'VariableNames',{'Sample'});
for k=1:8,data.(variableNames{k+1})=discrete{k}(:);end
writetable(data,fullfile(results,'discrete_signals.csv'));
fprintf('Exported three figures and two signal tables.\n');
