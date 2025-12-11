function spincoatModeler

    % Create window
    window.fig = uifigure;
    window.fig.Name = 'Spin Coater Model';
    window.fig.Resize = 1;
    
    % create grid layout
    numbColumns = 6;
    numbRows = 17;
    rowheight = 22;
    columnwidth = 100;
    columnSpacing = 3;
    rowSpacing = 2;
    rowcount = zeros(numbRows, 1) + rowheight;
    columncount = zeros(numbColumns, 1) + columnwidth;
    window.grid = uigridlayout(window.fig);
    window.grid.RowHeight = rowcount;
    window.grid.RowSpacing = rowSpacing;
    window.grid.ColumnWidth = columncount;
    window.grid.ColumnSpacing = columnSpacing; 
    
    % Resize Unique columns
    window.grid.ColumnWidth(2) = {120}; % labels
    window.grid.ColumnWidth(3) = {40}; % space between labels and edit fields
    window.grid.ColumnWidth(5) = {50}; % Units
    window.grid.ColumnWidth(1) = {60}; % Units
    window.grid.RowHeight(2) = {11}; % Left margin
    
    % set window height and placement
    figureWidth = sum([window.grid.ColumnWidth{:}]) + numbColumns*columnSpacing;
    figureHeight = sum([window.grid.RowHeight{:}]) + numbRows*rowSpacing;
    screenSize = get(groot, 'Screensize');
    screenWidth = screenSize(3);
    screenHeight = screenSize(4);
    centeredX = (screenWidth - figureWidth) / 2;
    centeredY = (screenHeight - figureHeight) / 2;
    window.fig.Position = [centeredX centeredY figureWidth figureHeight];
    
    % Program title
    currentRow = 1;
    window.guicomp.title = uilabel(window.grid); 
    window.guicomp.title.Text = 'User Inputs';
    window.guicomp.title.Layout.Row = currentRow;
    window.guicomp.title.Layout.Column = [1, length(window.grid.ColumnWidth)];
    window.guicomp.title.HorizontalAlignment = 'center' ;
    window.guicomp.title.FontSize = 16;
    
    % User inputs title
    currentRow = currentRow + 2;
    window.guicomp.inputs = uilabel(window.grid);
    window.guicomp.inputs.Text = 'Material Parameters';
    window.guicomp.inputs.Layout.Row = currentRow;
    window.guicomp.inputs.Layout.Column = [1, length(window.grid.ColumnWidth)];
    window.guicomp.inputs.HorizontalAlignment = 'center' ;
    window.guicomp.inputs.FontSize = 14;
    
    
    % Material viscocity
    currentRow = currentRow + 1;
    window.guicomp.viscosityL = uilabel(window.grid);
    window.guicomp.viscosityL.Text = "Material Viscosity";
    window.guicomp.viscosityL.Layout.Row = currentRow;
    window.guicomp.viscosityL.Layout.Column = 2;
    window.guicomp.viscosityL.HorizontalAlignment = 'left' ;
    window.guicomp.viscosityL.FontSize = 12;
    
    window.guicomp.viscosityedit = uieditfield(window.grid, 'numeric');
    window.guicomp.viscosityedit.Layout.Row = currentRow;
    window.guicomp.viscosityedit.Layout.Column = 4;
    window.guicomp.viscosityedit.HorizontalAlignment = 'right' ;
    
    window.guicomp.viscosityUnits = uilabel(window.grid);
    window.guicomp.viscosityUnits.Text = "Pa*s"; %Change?
    window.guicomp.viscosityUnits.Layout.Row = currentRow;
    window.guicomp.viscosityUnits.Layout.Column = 5;
    window.guicomp.viscosityUnits.HorizontalAlignment = 'left' ;
    window.guicomp.viscosityUnits.FontSize = 12;
    
    % Material density
    currentRow = currentRow + 1;
    window.guicomp.densityL = uilabel(window.grid);
    window.guicomp.densityL.Text = "Material Density";
    window.guicomp.densityL.Layout.Row = currentRow;
    window.guicomp.densityL.Layout.Column = 2;
    window.guicomp.densityL.HorizontalAlignment = 'left' ;
    window.guicomp.densityL.FontSize = 12;
    
    window.guicomp.densityedit = uieditfield(window.grid, 'numeric');
    window.guicomp.densityedit.Layout.Row = currentRow;
    window.guicomp.densityedit.Layout.Column = 4;
    window.guicomp.densityedit.HorizontalAlignment = 'right' ;
    
    window.guicomp.densityUnits = uilabel(window.grid);
    window.guicomp.densityUnits.Text = "g/cm ^3"; %Change?
    window.guicomp.densityUnits.Layout.Row = currentRow;
    window.guicomp.densityUnits.Layout.Column = 5;
    window.guicomp.densityUnits.HorizontalAlignment = 'left' ;
    window.guicomp.densityUnits.FontSize = 12;
    
    % Initial Concentration
    currentRow = currentRow + 1;
    window.guicomp.concentrationL = uilabel(window.grid);
    window.guicomp.concentrationL.Text = "Initial Concentration";
    window.guicomp.concentrationL.Layout.Row = currentRow;
    window.guicomp.concentrationL.Layout.Column = 2;
    window.guicomp.concentrationL.HorizontalAlignment = 'left' ;
    window.guicomp.concentrationL.FontSize = 12;
    
    window.guicomp.concentrationedit = uieditfield(window.grid, 'numeric');
    window.guicomp.concentrationedit.Layout.Row = currentRow;
    window.guicomp.concentrationedit.Layout.Column = 4;
    window.guicomp.concentrationedit.HorizontalAlignment = 'right' ;
    
    window.guicomp.concenUnits = uilabel(window.grid);
    window.guicomp.concenUnits.Text = "mass %"; %Change?
    window.guicomp.concenUnits.Layout.Row = currentRow;
    window.guicomp.concenUnits.Layout.Column = [5,6];
    window.guicomp.concenUnits.HorizontalAlignment = 'left' ;
    window.guicomp.concenUnits.FontSize = 12;
    
    % Ideal film height
    currentRow = currentRow + 1;
    window.guicomp.filmhL = uilabel(window.grid);
    window.guicomp.filmhL.Text = "Film Height";
    window.guicomp.filmhL.Layout.Row = currentRow;
    window.guicomp.filmhL.Layout.Column = 2;
    window.guicomp.filmhL.HorizontalAlignment = 'left' ;
    window.guicomp.filmhL.FontSize = 12;
    
    window.guicomp.filmhedit = uieditfield(window.grid, 'numeric');
    window.guicomp.filmhedit.Layout.Row = currentRow;
    window.guicomp.filmhedit.Layout.Column = 4;
    window.guicomp.filmhedit.HorizontalAlignment = 'right' ;
    
    window.guicomp.filmhUnits = uilabel(window.grid);
    window.guicomp.filmhUnits.Text = "um"; %Change?
    window.guicomp.filmhUnits.Layout.Row = currentRow;
    window.guicomp.filmhUnits.Layout.Column = 5;
    window.guicomp.filmhUnits.HorizontalAlignment = 'left' ;
    window.guicomp.filmhUnits.FontSize = 12;
    
    % Radius
    currentRow = currentRow + 1;
    window.guicomp.radiusL = uilabel(window.grid);
    window.guicomp.radiusL.Text = "Substrate Radius";
    window.guicomp.radiusL.Layout.Row = currentRow;
    window.guicomp.radiusL.Layout.Column = 2;
    window.guicomp.radiusL.HorizontalAlignment = 'left' ;
    window.guicomp.radiusL.FontSize = 12;
    
    window.guicomp.radiusnameedit = uieditfield(window.grid, 'numeric');
    window.guicomp.radiusnameedit.Layout.Row = currentRow;
    window.guicomp.radiusnameedit.Layout.Column = 4;
    window.guicomp.radiusnameedit.HorizontalAlignment = 'right' ;
    
    window.guicomp.radiusUnits = uilabel(window.grid);
    window.guicomp.radiusUnits.Text = "mm"; 
    window.guicomp.radiusUnits.Layout.Row = currentRow;
    window.guicomp.radiusUnits.Layout.Column = 5;
    window.guicomp.radiusUnits.HorizontalAlignment = 'left' ;
    window.guicomp.radiusUnits.FontSize = 12;
    
    % Material name for graph title
    currentRow = currentRow + 1;
    window.guicomp.materialnameL = uilabel(window.grid);
    window.guicomp.materialnameL.Text = "Material Name";
    window.guicomp.materialnameL.Layout.Row = currentRow;
    window.guicomp.materialnameL.Layout.Column = 2;
    window.guicomp.materialnameL.HorizontalAlignment = 'left' ;
    window.guicomp.materialnameL.FontSize = 12;
    
    window.guicomp.materialnameedit = uieditfield(window.grid);
    window.guicomp.materialnameedit.Layout.Row = currentRow;
    window.guicomp.materialnameedit.Layout.Column = 4;
    window.guicomp.materialnameedit.HorizontalAlignment = 'right' ;
    
    % Molecular Weight
    currentRow = currentRow + 1;
    window.guicomp.molecularWeightL = uilabel(window.grid);
    window.guicomp.molecularWeightL.Text = "Molecular Weight";
    window.guicomp.molecularWeightL.Layout.Row = currentRow;
    window.guicomp.molecularWeightL.Layout.Column = 2;
    window.guicomp.molecularWeightL.HorizontalAlignment = 'left' ;
    window.guicomp.evaporatimolecularWeightLonrateL.FontSize = 12;
    
    window.guicomp.molecularWeightedit = uieditfield(window.grid, 'numeric');
    window.guicomp.molecularWeightedit.Layout.Row = currentRow;
    window.guicomp.molecularWeightedit.Layout.Column = 4;
    window.guicomp.molecularWeightedit.HorizontalAlignment = 'right' ;
    window.guicomp.molecularWeightedit.Editable = 1;
    
    window.guicomp.MolecularWeightUnits = uilabel(window.grid);
    window.guicomp.MolecularWeightUnits.Text = "g/mol";
    window.guicomp.MolecularWeightUnits.Layout.Row = currentRow;
    window.guicomp.MolecularWeightUnits.Layout.Column = 5;
    window.guicomp.MolecularWeightUnits.HorizontalAlignment = 'left' ;
    window.guicomp.MolecularWeightUnits.FontSize = 12;
    
    % Vaporization Pressure
    currentRow = currentRow + 1;
    window.guicomp.vapePressureL = uilabel(window.grid);
    window.guicomp.vapePressureL.Text = "Vaporization Pressure";
    window.guicomp.vapePressureL.Layout.Row = currentRow;
    window.guicomp.vapePressureL.Layout.Column = 2;
    window.guicomp.vapePressureL.HorizontalAlignment = 'left' ;
    window.guicomp.vapePressureL.FontSize = 12;
    
    window.guicomp.vapePressureedit = uieditfield(window.grid, 'numeric');
    window.guicomp.vapePressureedit.Layout.Row = currentRow;
    window.guicomp.vapePressureedit.Layout.Column = 4;
    window.guicomp.vapePressureedit.HorizontalAlignment = 'right' ;
    window.guicomp.vapePressureedit.Editable = 1;
    
    window.guicomp.vapePressureUnits = uilabel(window.grid);
    window.guicomp.vapePressureUnits.Text = "Pa"; %Change?
    window.guicomp.vapePressureUnits.Layout.Row = currentRow;
    window.guicomp.vapePressureUnits.Layout.Column = 5;
    window.guicomp.vapePressureUnits.HorizontalAlignment = 'left' ;
    window.guicomp.vapePressureUnits.FontSize = 12;
    
    % Experimental evaporation rate
    currentRow = currentRow + 1;
    window.guicomp.evaporationrateL = uilabel(window.grid);
    window.guicomp.evaporationrateL.Text = "Evaporation Rate";
    window.guicomp.evaporationrateL.Layout.Row = currentRow;
    window.guicomp.evaporationrateL.Layout.Column = 2;
    window.guicomp.evaporationrateL.HorizontalAlignment = 'left' ;
    window.guicomp.evaporationrateL.FontSize = 12;
    
    window.guicomp.evaporationrateedit = uieditfield(window.grid, 'numeric');
    window.guicomp.evaporationrateedit.Layout.Row = currentRow;
    window.guicomp.evaporationrateedit.Layout.Column = 4;
    window.guicomp.evaporationrateedit.HorizontalAlignment = 'right' ;
    window.guicomp.evaporationrateedit.Editable = 0;
    
    window.guicomp.evaporationrateUnits = uilabel(window.grid);
    window.guicomp.evaporationrateUnits.Text = "g/s"; %Change?
    window.guicomp.evaporationrateUnits.Layout.Row = currentRow;
    window.guicomp.evaporationrateUnits.Layout.Column = 5;
    window.guicomp.evaporationrateUnits.HorizontalAlignment = 'left' ;
    window.guicomp.evaporationrateUnits.FontSize = 12;
    
    % Simulate evaporation rate?
    currentRow = currentRow + 1;
    window.guicomp.simulatedevap = uilabel(window.grid);
    window.guicomp.simulatedevap.Text = "Simulate Evaporation?";
    window.guicomp.simulatedevap.Layout.Row = currentRow;
    window.guicomp.simulatedevap.Layout.Column = [2,3];
    window.guicomp.simulatedevap.HorizontalAlignment = 'left' ;
    
    window.guicomp.evapcheckbox = uicheckbox(window.grid);
    window.guicomp.evapcheckbox.Layout.Row = currentRow;
    window.guicomp.evapcheckbox.Layout.Column = 4;
    window.guicomp.evapcheckbox.Text = " ";
    window.guicomp.evapcheckbox.Value = 1;
    window.guicomp.evapcheckbox.ValueChangedFcn = @(src,event) checkBoxChanged(src,event,window);
    
    % RPM override
    currentRow = currentRow + 1;
    window.guicomp.rpmOverrideL = uilabel(window.grid);
    window.guicomp.rpmOverrideL.Text = "RPM Override";
    window.guicomp.rpmOverrideL.Layout.Row = currentRow;
    window.guicomp.rpmOverrideL.Layout.Column = 2;
    window.guicomp.rpmOverrideL.HorizontalAlignment = 'left' ;
    window.guicomp.rpmOverrideL.FontSize = 12;
    
    window.guicomp.rpmOverrideedit = uieditfield(window.grid, 'numeric');
    window.guicomp.rpmOverrideedit.Layout.Row = currentRow;
    window.guicomp.rpmOverrideedit.Layout.Column = 4;
    window.guicomp.rpmOverrideedit.HorizontalAlignment = 'right' ;
    
    window.guicomp.rpmOverrideUnits = uilabel(window.grid);
    window.guicomp.rpmOverrideUnits.Text = "rpms (leave 0 to omit)";
    window.guicomp.rpmOverrideUnits.Layout.Row = currentRow;
    window.guicomp.rpmOverrideUnits.Layout.Column = [5,6];
    window.guicomp.rpmOverrideUnits.HorizontalAlignment = 'left' ;
    window.guicomp.rpmOverrideUnits.FontSize = 12;
    
    % Run Program
    currentRow = currentRow + 2;
    window.guicomp.plotbutton = uibutton(window.grid);
    window.guicomp.plotbutton.Text = "Run Program";
    window.guicomp.plotbutton.Layout.Row = currentRow;
    window.guicomp.plotbutton.Layout.Column = [2,4];
    window.guicomp.plotbutton.ButtonPushedFcn = @(src,event) plotButtonPushed(window);
end

% --- Support functions ---
% Deactivate evaporation rate edit field based on if the checkbox is 
% selected or not. 
function checkBoxChanged(src,event,window)
    if window.guicomp.evapcheckbox.Value == 1
        window.guicomp.evaporationrateedit.Editable = 0;
        window.guicomp.molecularWeightedit.Editable = 1;
        window.guicomp.vapePressureedit.Editable = 1;
        E_min = 2e-8;
        E_max = 2e-6;

    elseif window.guicomp.evapcheckbox.Value == 0
        window.guicomp.evaporationrateedit.Editable = 1;
        window.guicomp.molecularWeightedit.Editable = 0;
        window.guicomp.vapePressureedit.Editable = 0;
        E_min = 2e-8;
        E_max = 2e-6;
    end
end

function plotButtonPushed(window)
    % inputs for spincoater ODE
    ETTA = window.guicomp.viscosityedit.Value;     % viscocity
    RHO = window.guicomp.densityedit.Value.* 1000;     % density
    C_0 = window.guicomp.concentrationedit.Value / 100; % Convert % → fraction
    C_0 = min(max(C_0, 0.02), 0.3);
    H_DES = window.guicomp.filmhedit.Value.*(1^(-6));     % film thickness
    H_DES = min(max(H_DES, 300e-9), 10^(-6)); 
    R = window.guicomp.radiusnameedit.Value./1000;     % radius
    RPM_OVERRIDE = window.guicomp.rpmOverrideedit.Value;     % rpm override
    if window.guicomp.evapcheckbox.Value == 1
        MOLECULAR_WEIGHT = window.guicomp.molecularWeightedit.Value / 1000; % kg/mol
        VAPE_PRESSURE = window.guicomp.vapePressureedit.Value;              % Pa
        E = 0.058 * VAPE_PRESSURE * sqrt(MOLECULAR_WEIGHT / 300);
        E_min = 1e-10;   % lower limit
        E_max = 2e-6;    % realistic for PVK/chlorobenzene
        E = min(max(E, E_min), E_max);
    else
        E = window.guicomp.evaporationrateedit.Value / 1000;  % g/s → kg/s
        E_min = 1e-10;   % lower limit
        E_max = 2e-6;    % realistic for PVK/chlorobenzene
        E = min(max(E, E_min), E_max);
    end
    
    % Set safe bounds for evaporation rate
    E_min = 2e-10;   % 0.1 nanograms/sec
    E_max = 2e-6;    
    
    % Clamp E
    if E < E_min
        E = E_min;
        warning('Evaporation rate too small; clamped to minimum threshold.');
    elseif E > E_max
        E = E_max;
        warning('Evaporation rate too large; clamped to maximum threshold.');
    end

    % Verify User Entered Concentration in Decimal Form - if user enders %
    % form notify user exit out.
    if C_0 > 1
        msgbox("Concentration not in decimal form, re-enter in decimal form");
        return
    end

    % Let user know units are being converted.
    msgbox('Unit conversion to SI units in progess ...')
    pause(1)

    disp('Calculating angular velocity at ideal height ...')
 
    % Clamp inputs to safe physical ranges
    ETTA = max(ETTA, 1e-3);        % Pa*s, avoid zero
    RHO = max(RHO, 1e-3);          % kg/m^3
    C_0 = min(max(C_0, 0.02), 0.98); % fraction
    H_DES = min(max(H_DES, 300^(-9)), 10^(-6)); % 0.3 um to 10 um
    
    % Evaporation rate
    if window.guicomp.evapcheckbox.Value == 1
        MOLECULAR_WEIGHT = max(window.guicomp.molecularWeightedit.Value / 1000, 1e-3); % kg/mol
        VAPE_PRESSURE = max(window.guicomp.vapePressureedit.Value, 1e-3);              % Pa
        E = 0.058 * VAPE_PRESSURE * sqrt(MOLECULAR_WEIGHT / 300);
    else
        E = max(window.guicomp.evaporationrateedit.Value / 1000, 1e-10);  % g/s → kg/s
    end
    
    % Clamp E to safe range
    E = min(max(E, 1e-10), 2e-6);
    
   % Calculate safe angular velocity W
    den_hf = 2 * (1 - C_0) * RHO;  % constant part of denominator
    W = [sqrt(3 * pi * E / (den_hf * H_DES^3))] * 60 / (2*pi); % ideal angular velocity for H_DES

    % Clamp W to physical RPM range
    W_min = 100;    % minimum angular velocity
    W_max = 8000;   % maximum angular velocity
    W = min(max(W, W_min), W_max);

    
    if W == W_max
        disp('Warning: ω exceeded max limit — clipped.');
    elseif W == W_min
        disp('Warning: ω fell below min limit — clipped.');
    end
    
    % Calculate film height vs angular velocity
   w_min = 100;                    % starting RPM
    w_max_plot = max([8000, W, RPM_OVERRIDE]); % max RPM for plotting
    wgraph = w_min:50:w_max_plot;   % vector of RPMs
    hgraph = zeros(size(wgraph));   % preallocate
    
    for i = 1:length(wgraph)
        wtest = wgraph(i);
        den_hf = 2 * (1 - C_0) * RHO * (wtest.^2);   % elementwise power
        den_hf = max(den_hf, 1e-12);
        hf = (3 * pi * E / den_hf).^(1/3);           % elementwise cube root
        % Clamp hf
        H_min = 200e-9;
        H_max = 10e-6;
        hf = min(max(hf, H_min), H_max);
        hgraph(i) = hf;
    end
    H_0 = hgraph(1);


    % Iterate over time to calculate height versus time. Repackage data
    % into a structure to easily pass through to the function.
    if RPM_OVERRIDE ~= 0
        htData.W = RPM_OVERRIDE;
    else
        htData.W = W;
    end
    htData.H_0 = H_0;
    htData.RHO = RHO;
    htData.ETTA = ETTA;
    htData.material = window.guicomp.materialnameedit.Value;
    calcAndPlotHT(htData);
    if RPM_OVERRIDE ~= 0
        return
    end

    % Graph film height versus angular velocity
    plot(wgraph, hgraph,'k');
    title([window.guicomp.materialnameedit.Value ...
        ' Film Height against Angular Velocity']);
    xlabel('\omega (rpms)');
    ylabel('Film Height (\mum)');
    grid on;
    makePPTReady

    disp('Hint: you can pick other RPMs using the RPM override feature!')
end

function calcAndPlotHT(data)
    % Unpack variables
    H_0 = data.H_0;
    RHO = data.RHO;
    W = data.W;
    ETTA = data.ETTA;
    MATERIAL = data.material;
    
    % Iterate through time to calculate the final height of the film
    fprintf('Calculating height versus time at %s rpms ...\n',string(W))
    hTime = [];
    tTime = [];
    for time = 0.001:0.001:60
        tTime(end+1) = time;
        hTime(end+1) = H_0/(sqrt((4*RHO*W^(2)*H_0^(2)*time/(3*ETTA)+1)));
    end

    % Graph film height versus time
    hTime = hTime./(10^(-6));
    figure('Name','Film Height vs Time','NumberTitle','off')
    plot(tTime, hTime,'k');
    title([MATERIAL ...
        ' Film Height against Time']);
    subtitle(sprintf('\x03C9 = %s rpms', string(W)))
    xlabel('Time (s)');
    ylabel('Film Height (\mum)');
    grid on;
    makePPTReady

end

% Make graph stand out for powerpoints
function makePPTReady(fig)
    if nargin < 1
        fig = gca;
    end
    
    lineThick = 2;
    textSize = 12;
    
    % Set line thickness
    h = findall(fig, 'Type', 'Line');
    set(h, 'LineWidth', lineThick);
    
    % Set title and axes sizes
    h = findall(fig, 'Type', 'Text');
    set(h, 'FontSize', textSize);
    set(h(1),'FontSize',textSize + 2)

    % Misc figure properties
    grid on
    axis padded
end