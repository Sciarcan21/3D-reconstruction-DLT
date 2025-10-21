function [visible_indices, max_visibility_values] = getVisibleFaces(normals, Cam, centerCube, threshold, max_visibility_values)
    V = Cam - centerCube;
    dot_products = normals * V;

    [sorted_values, sorted_indices] = sort(dot_products, 'descend');

    visible_indices = sorted_indices(1);
    visible_values = sorted_values(1);

    if sorted_values(2) >= (1 - threshold) * sorted_values(1)
        visible_indices = [visible_indices; sorted_indices(2)];
        visible_values = [visible_values; sorted_values(2)];
        if sorted_values(3) >= (1 - threshold) * sorted_values(2)
            visible_indices = [visible_indices; sorted_indices(3)];
            visible_values = [visible_values; sorted_values(3)];
        end
    end

    for i = 1:length(visible_indices)
        face_idx = visible_indices(i);
        if visible_values(i) > max_visibility_values(face_idx)
            max_visibility_values(face_idx) = visible_values(i);
        end
    end

    visible_indices = visible_indices(visible_values >= max_visibility_values(visible_indices))';
end
