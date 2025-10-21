function A = buildMatrixA(points_2D, points_3D)
    num_points = size(points_2D, 1);
    A = zeros(2 * num_points, 12);

    for i = 1:num_points
        X = points_3D(i,1);
        Y = points_3D(i,2);
        Z = points_3D(i,3);
        x_i = points_2D(i,1);
        y_i = points_2D(i,2);

        A(2*i-1, :) = [X, Y, Z, 1, 0, 0, 0, 0, -x_i*X, -x_i*Y, -x_i*Z, -x_i];
        A(2*i, :)   = [0, 0, 0, 0, X, Y, Z, 1, -y_i*X, -y_i*Y, -y_i*Z, -y_i];
    end
end

