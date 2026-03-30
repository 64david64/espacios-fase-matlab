clear; clc; close all;

[file, path] = uigetfile('*.csv','Selecciona el CSV');
if isequal(file,0), error('No seleccionaste archivo.'); end
filename = fullfile(path,file);

txt = fileread(filename);
txt = strrep(txt, ',', '.');   

firstLine = regexp(txt, '.*\n', 'match', 'once');
if contains(firstLine,';')
    delim = ';';
else
    delim = ',';
end

C = textscan(txt, '%f%f%f%f', 'Delimiter', delim, 'HeaderLines', 1);

t  = C{1};
x  = C{2};
vx = C{3};
ax = C{4};

mask = isfinite(t) & isfinite(x) & isfinite(vx) & isfinite(ax);
t = t(mask); x = x(mask); vx = vx(mask); ax = ax(mask);

fprintf('Puntos válidos: %d\n', length(x));

%% x vs vx

figure;
plot(x, vx, 'LineWidth',1.2)
grid on
xlabel('Desplazamiento x')
ylabel('Velocidad v_x')
title('Espacio de fase: x vs v_x')

figure;
scatter(x, vx, 15, t, 'filled')
grid on
xlabel('Desplazamiento x')
ylabel('Velocidad v_x')
title('Espacio de fase: x vs v_x (color = tiempo)')
colorbar

%% x vs ax

figure;
plot(x, ax, 'LineWidth',1.2)
grid on
xlabel('Desplazamiento x')
ylabel('Aceleración a_x')
title('x vs a_x')

figure;
scatter(x, ax, 15, t, 'filled')
grid on
xlabel('Desplazamiento x')
ylabel('Aceleración a_x')
title('x vs a_x (color = tiempo)')
colorbar

%%️ vx vs ax

figure;
plot(vx, ax, 'LineWidth',1.2)
grid on
xlabel('Velocidad v_x')
ylabel('Aceleración a_x')
title('v_x vs a_x')

figure;
scatter(vx, ax, 15, t, 'filled')
grid on
xlabel('Velocidad v_x')
ylabel('Aceleración a_x')
title('v_x vs a_x (color = tiempo)')
colorbar