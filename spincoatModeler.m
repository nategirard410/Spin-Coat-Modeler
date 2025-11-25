clear

% Create window
window.fig = uifigure;
window.Name = 'Spin Coater Model';

% create grid layout
numbColumns = 6;
numbRows = 15;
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
window.guicomp.title = uilabel(window.grid); 
window.guicomp.title.Text = 'User Inputs';
window.guicomp.title.Layout.Row = 1;
window.guicomp.title.Layout.Column = [1, length(window.grid.ColumnWidth)];
window.guicomp.title.HorizontalAlignment = 'center' ;
window.guicomp.title.FontSize = 16;

% User inputs title
window.guicomp.inputs = uilabel(window.grid);
window.guicomp.inputs.Text = 'Material Parameters';
window.guicomp.inputs.Layout.Row = 3;
window.guicomp.inputs.Layout.Column = [1, length(window.grid.ColumnWidth)];
window.guicomp.inputs.HorizontalAlignment = 'center' ;
window.guicomp.inputs.FontSize = 14;


% Material viscocity
window.guicomp.viscosityL = uilabel(window.grid);
window.guicomp.viscosityL.Text = "Material Viscosity";
window.guicomp.viscosityL.Layout.Row = 4;
window.guicomp.viscosityL.Layout.Column = 2;
window.guicomp.viscosityL.HorizontalAlignment = 'left' ;
window.guicomp.viscosityL.FontSize = 12;

window.guicomp.viscosityedit = uieditfield(window.grid, 'numeric');
window.guicomp.viscosityedit.Layout.Row = 4;
window.guicomp.viscosityedit.Layout.Column = 4;
window.guicomp.viscosityedit.HorizontalAlignment = 'right' ;

window.guicomp.viscosityUnits = uilabel(window.grid);
window.guicomp.viscosityUnits.Text = "Pa*s"; %Change?
window.guicomp.viscosityUnits.Layout.Row = 4;
window.guicomp.viscosityUnits.Layout.Column = 5;
window.guicomp.viscosityUnits.HorizontalAlignment = 'left' ;
window.guicomp.viscosityUnits.FontSize = 12;

% Material density
window.guicomp.densityL = uilabel(window.grid);
window.guicomp.densityL.Text = "Material Density";
window.guicomp.densityL.Layout.Row = 5;
window.guicomp.densityL.Layout.Column = 2;
window.guicomp.densityL.HorizontalAlignment = 'left' ;
window.guicomp.densityL.FontSize = 12;

window.guicomp.densityedit = uieditfield(window.grid, 'numeric');
window.guicomp.densityedit.Layout.Row = 5;
window.guicomp.densityedit.Layout.Column = 4;
window.guicomp.densityedit.HorizontalAlignment = 'right' ;

window.guicomp.densityUnits = uilabel(window.grid);
window.guicomp.densityUnits.Text = "kg/m ^3"; %Change?
window.guicomp.densityUnits.Layout.Row = 5;
window.guicomp.densityUnits.Layout.Column = 5;
window.guicomp.densityUnits.HorizontalAlignment = 'left' ;
window.guicomp.densityUnits.FontSize = 12;

% Initial Concentration
window.guicomp.concentrationL = uilabel(window.grid);
window.guicomp.concentrationL.Text = "Initial Concentration";
window.guicomp.concentrationL.Layout.Row = 6;
window.guicomp.concentrationL.Layout.Column = 2;
window.guicomp.concentrationL.HorizontalAlignment = 'left' ;
window.guicomp.concentrationL.FontSize = 12;

window.guicomp.concentrationedit = uieditfield(window.grid, 'numeric');
window.guicomp.concentrationedit.Layout.Row = 6;
window.guicomp.concentrationedit.Layout.Column = 4;
window.guicomp.concentrationedit.HorizontalAlignment = 'right' ;

window.guicomp.concenUnits = uilabel(window.grid);
window.guicomp.concenUnits.Text = "mass %"; %Change?
window.guicomp.concenUnits.Layout.Row = 6;
window.guicomp.concenUnits.Layout.Column = 5;
window.guicomp.concenUnits.HorizontalAlignment = 'left' ;
window.guicomp.concenUnits.FontSize = 12;

% Ideal film height
window.guicomp.filmhL = uilabel(window.grid);
window.guicomp.filmhL.Text = "Film Height";
window.guicomp.filmhL.Layout.Row = 7;
window.guicomp.filmhL.Layout.Column = 2;
window.guicomp.filmhL.HorizontalAlignment = 'left' ;
window.guicomp.filmhL.FontSize = 12;

window.guicomp.filmhedit = uieditfield(window.grid, 'numeric');
window.guicomp.filmhedit.Layout.Row = 7;
window.guicomp.filmhedit.Layout.Column = 4;
window.guicomp.filmhedit.HorizontalAlignment = 'right' ;

window.guicomp.filmhUnits = uilabel(window.grid);
window.guicomp.filmhUnits.Text = "mm"; %Change?
window.guicomp.filmhUnits.Layout.Row = 7;
window.guicomp.filmhUnits.Layout.Column = 5;
window.guicomp.filmhUnits.HorizontalAlignment = 'left' ;
window.guicomp.filmhUnits.FontSize = 12;

% Experimental evaporation rate
window.guicomp.evaporationrateL = uilabel(window.grid);
window.guicomp.evaporationrateL.Text = "Evaporation Rate";
window.guicomp.evaporationrateL.Layout.Row = 8;
window.guicomp.evaporationrateL.Layout.Column = 2;
window.guicomp.evaporationrateL.HorizontalAlignment = 'left' ;
window.guicomp.evaporationrateL.FontSize = 12;

window.guicomp.evaporationrateedit = uieditfield(window.grid, 'numeric');
window.guicomp.evaporationrateedit.Layout.Row = 8;
window.guicomp.evaporationrateedit.Layout.Column = 4;
window.guicomp.evaporationrateedit.HorizontalAlignment = 'right' ;
window.guicomp.evaporationrateedit.Editable = 0;

window.guicomp.viscosityUnits = uilabel(window.grid);
window.guicomp.viscosityUnits.Text = "g/s"; %Change?
window.guicomp.viscosityUnits.Layout.Row = 8;
window.guicomp.viscosityUnits.Layout.Column = 5;
window.guicomp.viscosityUnits.HorizontalAlignment = 'left' ;
window.guicomp.viscosityUnits.FontSize = 12;

% Relaxation time
window.guicomp.relaxtimeL = uilabel(window.grid);
window.guicomp.relaxtimeL.Text = "Relaxation Time";
window.guicomp.relaxtimeL.Layout.Row = 9;
window.guicomp.relaxtimeL.Layout.Column = 2;
window.guicomp.relaxtimeL.HorizontalAlignment = 'left' ;
window.guicomp.relaxtimeL.FontSize = 12;

window.guicomp.relaxedit = uieditfield(window.grid, 'numeric');
window.guicomp.relaxedit.Layout.Row = 9;
window.guicomp.relaxedit.Layout.Column = 4;
window.guicomp.relaxedit.HorizontalAlignment = 'right' ;

window.guicomp.relaxtimeUnits = uilabel(window.grid);
window.guicomp.relaxtimeUnits.Text = "s"; %Change?
window.guicomp.relaxtimeUnits.Layout.Row = 9;
window.guicomp.relaxtimeUnits.Layout.Column = 5;
window.guicomp.relaxtimeUnits.HorizontalAlignment = 'left' ;
window.guicomp.relaxtimeUnits.FontSize = 12;

% Material name for graph title
window.guicomp.materialnameL = uilabel(window.grid);
window.guicomp.materialnameL.Text = "Material Name";
window.guicomp.materialnameL.Layout.Row = 10;
window.guicomp.materialnameL.Layout.Column = 2;
window.guicomp.materialnameL.HorizontalAlignment = 'left' ;
window.guicomp.materialnameL.FontSize = 12;

window.guicomp.materialnameedit = uieditfield(window.grid);
window.guicomp.materialnameedit.Layout.Row = 10;
window.guicomp.materialnameedit.Layout.Column = 4;
window.guicomp.materialnameedit.HorizontalAlignment = 'right' ;

% Simulate evaporation rate?
window.guicomp.simulatedevap = uilabel(window.grid);
window.guicomp.simulatedevap.Text = "Simulate Evaporation?";
window.guicomp.simulatedevap.Layout.Row = 12;
window.guicomp.simulatedevap.Layout.Column = [2,3];
window.guicomp.simulatedevap.HorizontalAlignment = 'left' ;

window.guicomp.evapcheckbox = uicheckbox(window.grid);
window.guicomp.evapcheckbox.Layout.Row = 12;
window.guicomp.evapcheckbox.Layout.Column = 4;
window.guicomp.evapcheckbox.Text = " ";
window.guicomp.evapcheckbox.Value = 1;
window.guicomp.evapcheckbox.ValueChangedFcn = @(src,event) checkBoxChanged(src,event,window);

% Run Program
window.guicomp.plotbutton = uibutton(window.grid);
window.guicomp.plotbutton.Text = "Run Program";
window.guicomp.plotbutton.Layout.Row = 14;
window.guicomp.plotbutton.Layout.Column = [2,4];
window.guicomp.plotbutton.ButtonPushedFcn = @(src,event) plotButtonPushed(window);

% --- Support functions ---
% Deactivate evaporation rate edit field based on if the checkbox is 
% selected or not. 
function checkBoxChanged(src,event,window)
    if window.guicomp.evapcheckbox.Value == 1
        window.guicomp.evaporationrateedit.Editable = 0;
    elseif window.guicomp.evapcheckbox.Value == 0
        window.guicomp.evaporationrateedit.Editable = 1;
    end
end

function plotButtonPushed(window)
    % inputs for spincoater ODE
    nu = window.guicomp.viscosityedit.Value;
    rho = window.guicomp.densityedit.Value;
    c0 = window.guicomp.concentrationedit.Value;
    V0 = 300; % muL
    h_des = window.guicomp.filmhedit.Value;
    lambda = window.guicomp.relaxedit.Value;
    r = 1;
    if window.guicomp.evapcheckbox.Value == 1
        E = c0 * sqrt(2 * w);
    else 
        E = window.guicomp.evaporationrateedit.Value;
    end

    % implament omega
    w = sqrt((3*pi*E)/(2*(1-c0)*rho*(h_des^3)));

    % calculate time
    t = -lambda * log((1-(1/lambda))*(nu*(w*r/h_des)));

    %Iterate over the angular velocity to get different material
    %thicknesses
    wgraph = [];
    hgraph = [];
    for wtest = 100:8000
        wgraph(end+1) = wtest;
        hf = ((3*pi*E)/(2*(1-c0)*rho*(wtest^2)))^(1/3);
        hgraph(end+1) = hf;
        clear hf
    end
    
    % display w and t
    fprintf('Required Speed is %d', w)
    fprintf('Required Time is %d', t)

    % graph w t
    figure
    plot(wgraph, hgraph,'k');
    title(window.guicomp.materialnameedit.Value);
    xlabel('\omega');
    ylabel('Film Height');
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

