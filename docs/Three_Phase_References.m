function [Uref,m] = ThreePhase_References(theta,VLLref,Vdc)
%#codegen

VphasePeak = sqrt(2/3)*max(VLLref,0);

m = 2*VphasePeak/max(Vdc,1);
m = min(max(m,0),0.9);

Uref = zeros(3,1);

Uref(1) = m*sin(theta);
Uref(2) = m*sin(theta - 2*pi/3);
Uref(3) = m*sin(theta + 2*pi/3);