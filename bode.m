function bode(R, L, C)
    if nargin < 1, R = 0; end 
    if nargin < 2, L = 0; end 
    if nargin < 3, C = 0; end 

    close all;

    % interfata
    Fig = figure('Name', 'Analiză Bode', ...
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
    set(gca, 'Position', [0.35 0.5 0.4 0.47]); 

    % meniu
    meniu_1 = uimenu('Label', 'Meniu');
    uimenu(meniu_1, 'Label', 'Back', 'Callback', 'close all;start;');
    uimenu(meniu_1, 'Label', 'Exit', 'Callback', 'close;', 'Accelerator', 'Q');

    % parametrii
    R_input = createInputField('R [Ohm]', [0.081 0.915 0.08 0.04], [0.165 0.915 0.07 0.04], R);
    L_input = createInputField('L [H]', [0.081 0.815 0.07 0.04], [0.165 0.815 0.07 0.04], L);
    C_input = createInputField('C [F]', [0.081 0.715 0.07 0.04], [0.165 0.715 0.07 0.04], C);

    % buton pentru generare grafic Bode
    uicontrol('Style', 'pushbutton', ...
              'Units', 'normalized', ...
              'Position', [0.081 0.53 0.15 0.05], ...
              'BackgroundColor', '#F69F95', ...
              'FontSize', 11, ...
              'FontWeight', 'bold', ...
              'String', 'Generează Bode', ...
              'Callback', @(~,~) genereazaBode(str2double(get(R_input, 'String')), ...
                                               str2double(get(L_input, 'String')), ...
                                               str2double(get(C_input, 'String'))));

    % funcția pentru generarea diagramelor Bode
    function genereazaBode(R, L, C)
        % Frecvențe de analiză
        f = logspace(0, 6, 1000); % Frecvențe între 1 Hz și 1 MHz
        omega = 2 * pi * f; % Pulsatia corespunzătoare

        % Funcția de transfer pentru circuitul RLC serie
        H = 1 ./ sqrt(R^2 + (omega .* L - 1 ./ (omega .* C)).^2); % Modulul funcției de transfer
        phi = atan2((omega .* L - 1 ./ (omega .* C)), R); % Faza funcției de transfer

        % Graficul amplitudinii (Bode)
        subplot(2, 2, 3); 
        semilogx(f, 20*log10(H), 'b', 'LineWidth', 2);
        grid on;
        xlabel('Frecvență [Hz]', 'FontSize', 10);
        ylabel('Amplitudine [dB]', 'FontSize', 10);
        title('Diagrama Bode - Amplitudine', 'FontSize', 12);

        % Graficul fazei (Bode)
        subplot(2, 2, 4); 
        semilogx(f, rad2deg(phi), 'r', 'LineWidth', 2);
        grid on;
        xlabel('Frecvență [Hz]', 'FontSize', 10);
        ylabel('Fază [°]', 'FontSize', 10);
        title('Diagrama Bode - Fază', 'FontSize', 12);
    end
end

% funcția pentru crearea câmpurilor de input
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
