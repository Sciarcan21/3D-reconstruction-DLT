function [K, R, t, P_r] = decomposeProjectionMatrix(P)
    T = [0 0 1; 0 1 0; 1 0 0];
    
    P_3x3 = P(:, 1:3);
    
    % QR su matrice trasformata
    [Q, Rq] = my_qr((T * P_3x3)');
    
    % Matrice di proiezione ricostruita dalla QR
    P_r = (T * Rq' * T) * (T * Q');

    disp("P 3x3:");
    disp(P_3x3);
    disp("P dalla QR");
    disp(P_r);
    disp("Differenza tra le due:");
    disp(P_3x3 - P_r);

    % Estrazione K_noS e R
    K_noS = T * Rq' * T;
    R = T * Q';

    disp(['Determinante di R: ', num2str(det(R))]);

    K = K_noS / K_noS(3,3);

    t_noS = K_noS \ P(:, 4);
    t = K \ P(:, 4);

    % Matrice P ricreata per confronto
    disp("P ricreata");
    disp([K_noS * R, K_noS * t_noS]);
    disp("Differenza da P originale:");
    disp(P - [K_noS * R, K_noS * t_noS]);

    % Output finale
    disp("Matrice di calibrazione K:");
    disp(K);
    disp("Matrice di rotazione R:");
    disp(R);
    disp("Vettore di traslazione t:");
    disp(t);
end
