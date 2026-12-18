clc
clear
close all

mu = 3.986e5; 
r_earth = 6378; 

r1 = 500 + r_earth; 
r2 = 36000 + r_earth;
v1 = sqrt(mu/r1); 
v2 = sqrt(mu/r2); 

a_transfer = (r1 + r2)/2; 
v1_transfer = sqrt(2*(mu/r1 - mu/(2*a_transfer))); 
v2_transfer = sqrt(2*(mu/r2 - mu/(2*a_transfer)));
delta_v = v2_transfer - v1_transfer; 


v1_depart = sqrt(v1^2 + delta_v^2);
v2_arrive = sqrt(v2^2 + delta_v^2); 

e_transfer = (r2 - r1)/(r1 + r2);
a_transfer = (r1 + r2)/2;
period_transfer = 2*pi*sqrt(a_transfer^3/mu);
h_transfer = sqrt(mu*a_transfer*(1-e_transfer^2));
n_transfer = 2*pi/period_transfer;
T_transfer = period_transfer/2;


theta = linspace(0,2*pi,100);
r_transfer = a_transfer*(1 - e_transfer^2)./(1 + e_transfer*cos(theta));
x_transfer = r_transfer.*cos(theta);
y_transfer = r_transfer.*sin(theta);

figure;
hold on;
plot(x_transfer, y_transfer, 'b-', 'LineWidth', 2);
plot(0,0,'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 10);
plot(r1*cos(theta), r1*sin(theta), 'g--');
plot(r2*cos(theta), r2*sin(theta), 'r--');
legend('Transfer orbit', 'Earth', 'Initial orbit', 'Final orbit');
axis equal;
grid on;
xlabel('x (km)');
ylabel('y (km)');
title('Transfer orbit from 500 km to GTO');
