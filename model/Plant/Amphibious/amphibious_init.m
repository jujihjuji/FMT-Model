function amphibious_init()
% Load only this Plant's configuration and parameter set into base workspace.
here = fileparts(mfilename('fullpath'));
plant = fileparts(here);
root = fileparts(fileparts(plant));
addpath(fullfile(root,'script'),fullfile(root,'lib'),fullfile(root,'script','CRL'));
register_crl;
sl_refresh_customizations;
load_bus(root);
config = load(fullfile(plant,'plant_default_config.mat'));
assignin('base','plant_config',config.plant_config);
assignin('base','PLANT_CONST',struct('dt',0.002));
% Reuse reference rotor geometry and motor constants. These vehicle values
% are simulation assumptions, not a fit to the amphibious hardware.
body = struct('mass',1.5,'Jxx',0.016,'Jyy',0.016,'Jzz',0.0274, ...
    'Cm',1.982e-7,'Ct',1.239e-5,'R',0.225,'motorCr',718.078, ...
    'motorWb',88.448,'motorT',0.02,'motorJm',0.0001287);
assignin('base','plant_model',body);
assignin('base','boat_thruster',struct('max_left_N',single(9.6), ...
    'max_right_N',single(9.6),'y_left_m',single(-0.25),'y_right_m',single(0.25)));
% Surface height above the local origin, nominal draft, and roll/pitch
% restoring coefficients are provisional static-water assumptions.
assignin('base','amph_water',single([0.08; 0.08; 9.81*body.mass; 12; 1.2; 0.22; 0.04]));
info = Simulink.Parameter(struct('period',uint32(2), ...
    'model_info',int8(['Amphibious v0.1',0])));
info.CoderInfo.StorageClass='ExportedGlobal';
assignin('base','PLANT_EXPORT',info);
param = Simulink.Parameter(struct('LAT_0',0.65673,'LON_0',-2.1361,'ALT_0',4.5));
param.CoderInfo.StorageClass='ExportedGlobal';
assignin('base','PLANT_PARAM',param);
% Load this directory's sensor baseline, regardless of the MATLAB path order.
run(fullfile(here,'sensor_model_init.m'));
assignin('base','Sensor_Model',Sensor_Model);
end
