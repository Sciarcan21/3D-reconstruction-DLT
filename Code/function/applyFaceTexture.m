function applyFaceTexture(face, P, img)
    face_3D_hom = [face, ones(4, 1)];
    projected = (P * face_3D_hom')';

    u = projected(:, 1) ./ projected(:, 3);
    v = projected(:, 2) ./ projected(:, 3);
    source_points = [u, v];

    dest_points = [0, 0;
                   100, 0;
                   100, 100;
                   0, 100];

    tform = fitgeotrans(source_points, dest_points, 'projective');
    outputView = imref2d([100, 100]);
    cropped_img = imwarp(img, tform, 'OutputView', outputView);

    X = [face(1,1), face(2,1); face(4,1), face(3,1)];
    Y = [face(1,3), face(2,3); face(4,3), face(3,3)];
    Z = [face(1,2), face(2,2); face(4,2), face(3,2)];

    surf(X, Y, Z, 'CData', cropped_img, 'FaceColor', 'texturemap', 'EdgeColor', 'none');
end
