clc;
clear all;
close all;

% 1. Cargar datos
BMS_data = readtable('p1_RPM.xlsx', 'PreserveVariableNames', true);

% Extraer vectores de la tabla
t = table2array(BMS_data(:,1));   % Tiempo
rpm = table2array(BMS_data(:,2)); % RPM

% 2. Gráfica 1: Señal Original
subplot(4,1,1);
plot(t, rpm, 'LineWidth', 1.5);
title('1. Señal Original del Vehículo (EFACI)');
ylabel('RPM');
grid on;
legend('RPM Original');

% 3. Gráfica 2: Espectro de Frecuencia (FFT) Original
L = length(rpm);
rpm_f = abs(fft(rpm)/L); 
rpm_f = rpm_f(1:floor(L/2)+1); 
f = (0:floor(L/2)); 
subplot(4,1,2);
plot(f, rpm_f, 'r', 'LineWidth', 1);
title('2. Espectro de Frecuencia (Ruido + Señal)');
ylabel('Magnitud');
grid on;
legend('Espectro Original');

% 4. Gráfica 3: Señal Filtrada (Pasabajas)
% Frecuencia de corte normalizada (ajustar según necesidad)
rpm_lp = lowpass(rpm, 0.1); 
subplot(4,1,3);
plot(t, rpm_lp, 'k', 'LineWidth', 1.5);
title('3. Señal de RPM Filtrada (Clean)');
ylabel('RPM');
grid on;
legend('RPM Filtrada');

% 5. Gráfica 4: Comparativa Final
subplot(4,1,4);
plot(t, rpm, 'r--'); % Original punteada
hold on;
plot(t, rpm_lp, 'b', 'LineWidth', 1.5); % Filtrada sólida
title('4. Comparativa: Original vs Filtrada');
xlabel('Tiempo (s)');
ylabel('RPM');
legend('Original', 'Filtrada');
grid on;