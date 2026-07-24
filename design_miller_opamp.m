%% Design Miller Compensated Two Stage Opamp

Voltage_gain = 20;
Power_dissipation = 400e-6;
threedb_bw = 100e6;
UGB = 100e6;
phase_margin = 60;

L = 65e-9;
CL = 200e-15;
slew = 100e6;      % 100 V/us

%% Compensation Capacitor

Cc = 0.22*CL;

%% Input Pair gm

gm1 = 2*pi*UGB*Cc;

%% Tail Current from Slew Rate

itail = slew*Cc;

%% DESIGN M1-M2

id_required = itail/2;


gm_by_id_M1 = gm1/id_required;

gm1_check = gm_by_id_M1*id_required;

% Width obtained from lookup table
id_by_w1=18.44;
W1=id_required/(id_by_w1);
% W1 = 0.119e-6;
%% DESIGN M3-M4

id3_req = id_required;

gm_by_id_M3 = 12.5;

%from pmos lookup table

id3_by_w3=6.72;
w3=id3_req/(id3_by_w3);

%W3 = 0.32e-6;

%% DESIGN M5

id5 = itail;

gm_by_id_M5 = 12.5;
%from lookup table
id5_by_w5=18.44;

w5=id5_req/(id5_by_w5);

%W5 = 0.23e-6;

%% DESIGN M8

id8 = id5;

gm_by_id_M8 = 12.5;

%w8=id8/id_by_w8
%% DESIGN M6



gm6 = 2.2*gm1*(CL/Cc);

gm_by_id_M6 = 10;

i6 = gm6/gm_by_id_M6;
%from lookup table
i6_by_w6=15.38;
w6=i6/(i6_by_w6);
%W6 = 1.71e-6;

%% DESIGN M7

i7 = i6;
w7=w5*(i6/id5);

%W7 = 1.44e-6;

%% Phase Margin 

% Razavi Eq. 12.191 
% PM = ∠H(jωGX) + 180°
phase_at_UGF = -108.91;
% Obtained from AC simulation 
PM = phase_at_UGF + 180;
%% Bias Current

%Ibias = 6e-6;

%% Final Simulated Results

%Gain_sim = 22.01;      % dB
%UGF_sim = 110.94e6;    % Hz
%PM_sim = 71.09;        % degree
%BW_sim = 9.196e6;      % Hz
%Power_sim = 34.88e-6;  % W