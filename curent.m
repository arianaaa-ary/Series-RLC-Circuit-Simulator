function curent(R, L, C, E, f)
    if nargin < 1, R = 0; end
    if nargin < 2, L = 0; end
    if nargin < 3, C = 0; end
    if nargin < 4, E = 0; end
    if nargin < 5, f = 0; end

    close all;

    % interfata
    Fig = figure('Name', 'Curentul in RLC serie', ...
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
    set(gca, 'Position', [0.35 0.5 0.555 0.47]);

    % meniu
    meniu_1 = uimenu('Label', 'Meniu');
    uimenu(meniu_1, 'Label', 'Back', 'Callback','close all;start;');
    uimenu(meniu_1, 'Label', 'Exit', 'Callback', 'close;', 'Accelerator', 'Q');

    % butoane parametrii
    R_input = createInputField('R [Ohm]', [0.081 0.915 0.08 0.04], [0.165 0.915 0.07 0.04], R);
    L_input = createInputField('L [H]', [0.081 0.815 0.07 0.04], [0.165 0.815 0.07 0.04], L);
    C_input = createInputField('C [F]', [0.081 0.715 0.07 0.04], [0.165 0.715 0.07 0.04], C);
    E_input = createInputField('U [V]', [0.081 0.615 0.07 0.04], [0.165 0.615 0.07 0.04], E);
    F_input = createInputField('F [Hz]', [0.081 0.515 0.07 0.04], [0.165 0.515 0.07 0.04], f);

    % buton generare grafic
    uicontrol('Style', 'pushbutton', ...
              'Units', 'normalized', ...
              'Position', [0.081 0.415 0.15 0.05], ...
              'BackgroundColor', '#F69F95', ...
              'FontSize', 11, ...
              'FontWeight', 'bold', ...
              'String', 'Generează grafic', ...
              'Callback', @(~,~) generatePlot(str2double(get(R_input, 'String')), ...
                                              str2double(get(L_input, 'String')), ...
                                              str2double(get(C_input, 'String')), ...
                                              str2double(get(E_input, 'String')), ...
                                              str2double(get(F_input, 'String'))));

    % buton pentru afisarea valorii curentului
currentDisplay = uicontrol('Style', 'text', ...
                           'Units', 'normalized', ...
                           'Position', [0.8 0.4 0.1 0.05], ... 
                           'BackgroundColor', '#fcdf4e', ...
                           'FontSize', 12, ...
                           'FontWeight', 'bold', ...
                           'String', 'Curentul: 0 A');



    % funcția pentru generarea graficului curentului
    function generatePlot(R, L, C, E, f)
        T = 1 ./ f;             % Perioada
        w = 2 .* pi .* f;       % Frecvența unghiulară
        t = 0:T ./ 100:T;       % Timpul

        % Impedanta totală
        Z = R + 1i .* w .* L + 1 ./ (1i .* w .* C);

        % Curentul în funcție de impedanță
        y_1 = E ./ Z;           % Curentul complex
        y_2 = abs(y_1);         % Amplitudinea curentului
        df_y = angle(y_1);      % Faza curentului
        y = sqrt(2) .* y_2 .* sin(w .* t + df_y); % Curentul în funcție de timp

        % actualizarea valorii curentului
        avgCurrent = mean(y_2); % Valoarea medie a curentului
        set(currentDisplay, 'String', sprintf('Curentul: %.2f A', avgCurrent));

        % graficul curentului
        subplot(2, 1, 2);
        set(gca, 'Position', [0.1 0.05 0.8 0.35]);
        plot(t, y, 'r');
        grid on;
        
        title('Curentul in circuitul RLC', 'FontSize', 15);
        xlabel('Timp [s]', 'FontSize', 12);
        ylabel('Curent [A]', 'FontSize', 12);
    end
end

% functia pentru crearea câmpurilor de input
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
