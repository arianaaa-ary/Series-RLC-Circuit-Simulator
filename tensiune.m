function tensiune(R, L, C, E, f)
    if nargin < 1, R = 0; end
    if nargin < 2, L = 0; end
    if nargin < 3, C = 0; end
    if nargin < 4, E = 0; end
    if nargin < 5, f = 0; end

    close all;

    % interfața
    Fig = figure('Name', 'Tensiunea în RLC serie', ...
                 'Numbertitle', 'off', ...
                 'Color', '#F4F1DE', ...
                 'Units', 'normalized', ...
                 'Position', [0.2 0.2 0.7 0.7]);

    % imagine
    subplot(2, 2, 2);
    try
        w = imread('RLC_serie.bmp');
        image(w);
        axis off;
    catch
        warning('Image file RLC_serie.bmp not found!');
    end
    set(gca, 'position', [0.35 0.5 0.4 0.47]);          

    % meniu
    meniu_1 = uimenu('Label', 'Meniu');
    uimenu(meniu_1, 'Label', 'Back', 'Callback', 'close all;start;');
    uimenu(meniu_1, 'Label', 'Exit', 'Callback', 'close;', 'Accelerator', 'Q');

    % butoane parametrii
    R_input = createInputField('R [Ohm]', [0.081 0.915 0.08 0.04], [0.165 0.915 0.07 0.04], R);
    L_input = createInputField('L [H]',   [0.081 0.815 0.07 0.04], [0.165 0.815 0.07 0.04], L);
    C_input = createInputField('C [F]',   [0.081 0.715 0.07 0.04], [0.165 0.715 0.07 0.04], C);
    E_input = createInputField('U [V]',   [0.081 0.615 0.07 0.04], [0.165 0.615 0.07 0.04], E);
    F_input = createInputField('F [Hz]',  [0.081 0.515 0.07 0.04], [0.165 0.515 0.07 0.04], f);

    % dropdown pentru forma semnalului
    uicontrol('Style', 'text', ...
              'Units', 'normalized', ...
              'Position', [0.8 0.91 0.15 0.05], ...
              'String', 'Forma semnalului:', ...
              'FontSize', 11, ...
              'FontWeight', 'bold', ...
              'BackgroundColor', '#fcdf4e');
    signalType = uicontrol('Style', 'popupmenu', ...
                           'Units', 'normalized', ...
                           'Position', [0.8 0.85 0.15 0.05], ...
                           'String', {'Sinusoidal', 'Dreptunghiular', 'Triunghiular'}, ...
                           'FontSize', 10);

    % buton generare grafic
    uicontrol('Style', 'pushbutton', ...
              'Units', 'normalized', ...
              'Position', [0.081 0.415 0.15 0.05], ...
              'BackgroundColor', '#F69F95', ...
              'FontSize', 11, ...
              'FontWeight', 'bold', ...
              'String', 'Generează grafic', ...
              'Callback', @(~,~) generatePlot( ...
                  str2double(get(R_input, 'String')), ...
                  str2double(get(L_input, 'String')), ...
                  str2double(get(C_input, 'String')), ...
                  str2double(get(E_input, 'String')), ...
                  str2double(get(F_input, 'String')), ...
                  get(signalType, 'Value')));

    % funcție pentru generarea graficului
    function generatePlot(R, L, C, E, f, signalForm)
        T = 1 ./ f;
        w = 2 .* pi .* f;
        t = 0:T ./ 100:T;

        % Generarea tensiunii în funcție de forma semnalului
        switch signalForm
            case 1 % Sinusoidal
                u = sqrt(2) .* E .* sin(w .* t);
            case 2 % Dreptunghiular
                u = sqrt(2) .* E .* square(w .* t);
            case 3 % Triunghiular
                u = sqrt(2) .* E .* sawtooth(w .* t, 0.5);
        end

        % Calculul curentului
        y_1 = E ./ (R + 1i .* w .* L + 1 ./ (1i .* w .* C));
        y_2 = abs(y_1);
        df_y = angle(y_1);
        y = sqrt(2) .* y_2 .* sin(w .* t + df_y);

        % Tensiune pe rezistor
        ur_1 = y_2 .* R;
        ur = sqrt(2) .* ur_1 .* sin(w .* t + df_y);

        % Tensiune pe condensator
        uc_1 = y_2 .* (1 ./ (1i .* w .* C));
        uc_2 = abs(uc_1);
        df_uc = angle(uc_1);
        uc = sqrt(2) .* uc_2 .* sin(w .* t + df_y + df_uc);

        % Tensiune pe bobină
        ul_1 = y_2 .* (1i .* w .* L);
        ul_2 = abs(ul_1);
        df_ul = angle(ul_1);
        ul = sqrt(2) .* ul_2 .* sin(w .* t + df_y + df_ul);

        % Grafic
        subplot(2, 1, 2); 
        set(gca, 'Position', [0.1 0.05 0.8 0.35]); 
        plot(t, u, 'b', t, ur, 'm', t, ul, 'c', t, uc, 'k');
        grid on;

        title('Tensiunea pe R, L și C', 'FontSize', 15);
        xlabel('Timp [s]', 'FontSize', 12);
        ylabel('u, uR, uL, uC [V]', 'FontSize', 12);
        legend('u = uR + uL + uC', 'uR - pe R', 'uL - pe L', 'uC - pe C');
    end
end

% funcție pentru crearea câmpurilor de input
function inputHandle = createInputField(label, labelPos, fieldPos, defaultValue)
    uicontrol('Style', 'text', ...
              'Units', 'normalized', ...
              'Position', labelPos, ...
              'BackgroundColor', '#fcdf4e', ...
              'FontWeight', 'BOLD', ...
              'FontSize', 11, ...
              'String', label);
    inputHandle = uicontrol('Style', 'edit', ...
                            'Units', 'normalized', ...
                            'Position', fieldPos, ...
                            'BackgroundColor', '#fcdf4e', ...
                            'FontSize', 11, ...
                            'String', num2str(defaultValue));
end
