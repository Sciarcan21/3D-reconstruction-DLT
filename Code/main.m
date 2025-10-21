clc; clear; close all;

%%% Projection Matrix %%%

% Seleziona immagini
[files, path] = uigetfile({'*.jpg;*.png;*.bmp','Image Files (*.jpg, *.png, *.bmp)'}, ...
    "Seleziona una o più immagini", 'MultiSelect', 'on');

if isequal(files, 0)
    disp('Nessun file selezionato');
    return;
end

if ischar(files)
    files = {files};
end

num_points = 6;
projection_matrices = cell(length(files), 1);

% Ciclo su tutte le immagini
for idx = 1:length(files)
    file = files{idx};

    % Acquisizione punti o caricamento
    [img, points_2D, points_3D] = acquireOrLoadPoints(path, file, num_points);

    % Costruzione e soluzione sistema
    A = buildMatrixA(points_2D, points_3D);
    P = computeProjectionMatrix(A);
    P_Matlab = estimateCameraProjection(points_2D, points_3D);

    projection_matrices{idx} = P;
    projection_matrices_Matlab{idx} = P_Matlab;

    % Stampa la matrice P
    disp(['Matrice di proiezione P per ', file, ':']);
    disp(P);

    disp('Matrice di proiezione calcolata con MATLAB:');
    disp(P_Matlab)

    % Calcolo della differenza tra le due matrici
    error_P = P - P_Matlab

    % Normalizza P manuale e P MATLAB dividendo per l'ultimo elemento della terza riga
    P_norm = P / P(3,4);
    P_Matlab_norm = P_Matlab / P_Matlab(3,4);
    
    % Confronto delle matrici normalizzate
    disp('Matrice di proiezione manuale normalizzata:');
    disp(P_norm);
    
    disp('Matrice di proiezione MATLAB normalizzata:');
    disp(P_Matlab_norm);
    
    % Calcolo della differenza tra le matrici normalizzate
    error_P_norm = P_norm - P_Matlab_norm

    % Test visuale di proiezione
    testProjection(P, img, file);
end

% Stampa finale
disp('Tutte le matrici di proiezione:');
for i = 1:length(projection_matrices)
    fprintf('Matrice di proiezione per immagine %d:\n', i);
    disp(projection_matrices{i});

    fprintf('Matrice di proiezione Matlab per immagine %d:\n', i);
    disp(projection_matrices_Matlab{i});

end

% Salva i dati per CalibrationMatrix e Plot3D
if ~exist('data', 'dir')
    mkdir('data');
end
save('data/projection_matrices.mat', 'projection_matrices');
save('data/files.mat', 'files');
save('data/path.mat', 'path');

disp(' Matrici P, file e path salvati in /data/');

%%% CalibrationMatrix %%%

% Carica tutte le matrici P precedentemente salvate
load('data/projection_matrices.mat', 'projection_matrices');
load('data/files.mat', 'files');
load('data/path.mat', 'path');

% Preallocazione
num_images = length(projection_matrices);
K_array = cell(num_images, 1);
R_array = cell(num_images, 1);
t_array = cell(num_images, 1);

for idx = 1:num_images
    P = projection_matrices{idx};

    [K, R, t, P_r] = decomposeProjectionMatrix(P);

    % Salva i risultati
    K_array{idx} = K;
    R_array{idx} = R;
    t_array{idx} = t;
end

% Salva K, R, t per uso in Plot3D
if ~exist('data', 'dir')
    mkdir('data');
end
save('data/K_array.mat', 'K_array');
save('data/R_array.mat', 'R_array');
save('data/t_array.mat', 't_array');

%%% Plot3D %%%

% Carica i dati
load('data/projection_matrices.mat', 'projection_matrices');
load('data/K_array.mat', 'K_array');
load('data/R_array.mat', 'R_array');
load('data/t_array.mat', 't_array');
load('data/files.mat', 'files');
load('data/path.mat', 'path');

% Visualizzazione
plotCamerasOnCube(projection_matrices, R_array, t_array, path, files);
