function plotCamerasOnCube(projection_matrices, R_array, t_array, path, files)
    [vertices, faces, normals, centerCube] = defineCube();
    max_visibility_values = -inf(6,1);
    alpha = 10;
    num_P = length(projection_matrices);

    figure();
    hold on;
    patch('Vertices', vertices, 'Faces', faces, 'FaceColor', 'cyan', 'FaceAlpha', 1, 'EdgeColor', 'none');
    [pianoX, pianoY] = meshgrid(linspace(-9, 12, 20));
    pianoZ = zeros(size(pianoX));
    mesh(pianoX, pianoY, pianoZ, 'FaceColor', 'flat', 'EdgeColor', 'none');
    xlabel('X'); ylabel('Z'); zlabel('Y');
    axis equal; grid on;
    xlim([-9 12]); ylim([-9 12]); zlim([-2 15]);

    for idx = 1:num_P
        P = projection_matrices{idx};
        R = R_array{idx};
        t = t_array{idx};

        Cam = (-R' * t) * alpha;
        if Cam(2) < 0
            Cam = -Cam;
        end

        plot3(Cam(1), Cam(3), Cam(2), 'm^', 'MarkerSize', 8, 'MarkerFaceColor', 'm');

        [visible_indices, max_visibility_values] = getVisibleFaces(normals, Cam, centerCube, 0.5, max_visibility_values);

        face_vertices = zeros(6, 4, 3);
        for f = 1:6
            face_vertices(f, :, :) = vertices(faces(f, :), :);
        end

        img = imread(fullfile(path, files{idx}));

        for i = visible_indices
            face = squeeze(face_vertices(i, :, :));
            applyFaceTexture(face, P, img);
        end
    end

    hold off;
end
