function [fref,VLLref] = Frequency_Voltage_Command(t,ftarget,tramp)
%#codegen

fMax = 50;
VLLmax = 400;

ftarget = min(max(ftarget,0),fMax);
tramp = max(tramp,1e-6);

fref = ftarget*min(t/tramp,1);

VLLref = (VLLmax/fMax)*fref;

VLLref = min(max(VLLref,0),VLLmax);