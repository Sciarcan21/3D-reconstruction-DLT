function testProjection(P, img, file)
    cube3D = [0 0 0 1;
                3 0 0 1;
                3 0 3 1;
                0 0 3 1;
                0 3 0 1;
                3 3 0 1;
                3 3 3 1;
                0 3 3 1]';

    edges = [1 2 6 5;
             4 3 7 8;
             1 2 3 4;
             2 6 7 3;
             5 6 7 8;
             1 5 8 4];

    % Proiezione dei vertici con la matrice P
    projected_cube = P * cube3D;
    projected_cube(1, :) = projected_cube(1, :) ./ projected_cube(3, :);
    projected_cube(2, :) = projected_cube(2, :) ./ projected_cube(3, :);    

    % Visualizzazione dell'immagine
    figure;
    imshow(img);
    hold on;

    % Disegno degli spigoli del cubo
    for i = 1:size(edges, 1)
        face = edges(i, :);
        for j = 1:length(face)
            v1 = face(j);
            v2 = face(mod(j, length(face)) + 1);
            plot([projected_cube(1, v1), projected_cube(1, v2)], ...
                 [projected_cube(2, v1), projected_cube(2, v2)], ...
                 'r-', 'LineWidth', 2);
        end
    end

    title(["Cubo proiettato sull'immagine: ", file]);
    hold off;
end
