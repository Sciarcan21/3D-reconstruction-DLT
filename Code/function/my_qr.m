function [Q, R] = my_qr(A)
    % A: matrice di input
    [m, n] = size(A);
    
    % Inizializza Q come matrice identità (m x m) e R uguale a A
    Q = eye(m);
    R = A;
    
    % Cicla su ogni colonna
    for k = 1:n
        % Estrai il sottovettore x dalla colonna k di R
        x = R(k:m, k);
        
        % Calcola il vettore di Householder v
        e1 = zeros(size(x));
        e1(1) = 1;
        alpha = norm(x);
        v = x + sign(x(1)) * alpha * e1;
        v = v / norm(v);
        
        H = eye(m - k + 1) - 2 * (v * v');
        R(k:m, k:n) = H * R(k:m, k:n);
        Q(:, k:m) = Q(:, k:m) * H';
    end
    
    [Q2, R2] = qr(A);
    err_Q = norm(Q * R - A);
    err_R = norm(Q2 * R2 - A);
    disp(['Errore QR nostro: ', num2str(err_Q)]);
    disp(['Errore QR built-in: ', num2str(err_R)]);
end