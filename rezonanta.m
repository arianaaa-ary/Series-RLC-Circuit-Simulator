function rezonanta(R, L, C)
    if nargin < 1, R = 0; end
    if nargin < 2, L = 0; end
    if nargin < 3, C = 0; end

    close all;

    % interfața
    Fig = figure('Name', 'Frecvența de rezonanță', ...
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
    uimenu(meniu_1, 'Label', 'Back', 'Callback','close all;start;');
    uimenu(meniu_1, 'Label', 'Exit', 'Callback', 'close;', 'Accelerator', 'Q');

    % butoane parametrii
    R_input = createInputField('R [Ohm]', [0.081 0.915 0.08 0.04], [0.165 0.915 0.07 0.04], R);
    L_input = createInputField('L [H]', [0.081 0.815 0.07 0.04], [0.165 0.815 0.07 0.04], L);
    C_input = createInputField('C [F]', [0.081 0.715 0.07 0.04], [0.165 0.715 0.07 0.04], C);

    % buton generare rezultate
    uicontrol('Style', 'pushbutton', ...
              'Units', 'normalized', ...
              'Position', [0.081 0.53 0.15 0.05], ...
              'BackgroundColor', '#F69F95', ...
              'FontSize', 11, ...
              'FontWeight', 'bold', ...
              'String', 'Generează rezultatele', ...
              'Callback', @(~,~) calculeazaRezonanta(str2double(get(R_input, 'String')), ...
                                                    str2double(get(L_input, 'String')), ...
                                                    str2double(get(C_input, 'String'))));

    % afișare rezultate
    f0_display = uicontrol('Style', 'text', ...
                           'Units', 'normalized', ...
                           'Position', [0.8 0.85 0.15 0.05], ... 
                           'BackgroundColor', '#fcdf4e', ...
                           'FontSize', 12, ...
                           'FontWeight', 'bold', ...
                           'String', 'f0: 0 Hz');

    % funcția pentru calcularea frecvenței de rezonanță și a reactanței
    function calculeazaRezonanta(R, L, C)
        % Calcul frecvența de rezonanță
        f0 = 1 / (2 * pi * sqrt(L * C));  % Frecvența de rezonanță

        % Calcul reactanța inductivă și capacitivă
        w0 = 2 * pi * f0;  % Frecvența unghiulară de rezonanță
        X_L = w0 * L;  % Reactanța inductivă la f0
        X_C = 1 / (w0 * C);  % Reactanța capacitivă la f0

        % actualizarea valorilor pe butoane
        set(f0_display, 'String', sprintf('f0: %.2f Hz', f0));

        % graficul reactanțelor în funcție de frecvență
        f_vals = linspace(1, 1000, 1000); % Variația frecvenței (de la 1 Hz la 1000 Hz)
        w_vals = 2 * pi * f_vals;  % Frecvența unghiulară

        % Calculul reactanței inductive și capacitive
        X_L_vals = w_vals .* L;  % Reactanța inductivă
        X_C_vals = 1 ./ (w_vals .* C);  % Reactanța capacitivă

        % graficul reactanței inductive și capacitive
        subplot(2, 2, 4); % Mutăm graficul dedesubtul imaginii
        plot(f_vals, X_L_vals, 'b', 'LineWidth', 2);
        hold on;
        plot(f_vals, X_C_vals, 'r', 'LineWidth', 2);

        % marker pentru frecvența de rezonanță
        plot(f0, X_L, 'ko', 'MarkerFaceColor', 'k');  % Marker pe frecvența de rezonanță
        plot(f0, X_C, 'ko', 'MarkerFaceColor', 'k');  % Marker pe frecvența de rezonanță
        hold off;
        grid on;

        title('Variația reactanțelor', 'FontSize', 12);
        xlabel('Frecvență [Hz]', 'FontSize', 10);
        ylabel('Reactanță [Ohm]', 'FontSize', 10);
        legend('X_L', 'X_C', 'f0 (Rezonanță)', 'Location', 'best');
        set(gca, 'Position', [0.35 0.1 0.4 0.35]); 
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

