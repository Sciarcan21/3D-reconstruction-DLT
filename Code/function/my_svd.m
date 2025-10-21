function [U, S, V] = my_svd(A)
    [V, D] = eig(A' * A);

    % I valori singolari sono la radice quadrata degli autovalori
    sigma = sqrt(diag(D));
    [sigma, idx] = sort(sigma, 'descend');
    V = V(:, idx);

    S = diag(sigma);

    % Calcoliamo U usando la relazione U = AVS^(-1)
    U = A * V / S;

    [U1, S1, V1] = svd(A);
    disp("U")
    disp(U-U1)
    disp("S")
    disp(S-S1)
    disp("V")
    disp(V-V1)
end