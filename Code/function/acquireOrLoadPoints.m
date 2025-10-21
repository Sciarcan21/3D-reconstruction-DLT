function [img, selected_points_2D, selected_points_3D] = acquireOrLoadPoints(path, file, num_points)
    img = imread(fullfile(path, file));
    img_name = erase(file, {'.jpg', '.png', '.bmp'});
    pixel_file = fullfile(path, [img_name '_pixel.mat']);
    world_file = fullfile(path, [img_name '_world.mat']);

    figure;
    imshow(img);
    hold on;

    if exist(pixel_file, 'file') && exist(world_file, 'file')
        load(pixel_file, 'selected_points_2D');
        load(world_file, 'selected_points_3D');
        disp(['Punti caricati dal file per ', file, ':']);
        disp(selected_points_2D);
        disp('Coordinate 3D corrispondenti:');
        disp(selected_points_3D);
        plot(selected_points_2D(:,1), selected_points_2D(:,2), 'ro', 'MarkerSize', 10, 'LineWidth', 2);
        title(["Punti caricati dall'immagine: ", file]);
    else
        title(['Seleziona ', num2str(num_points), ' punti e inserisci coordinate 3D']);
        x = zeros(num_points, 1);
        y = zeros(num_points, 1);
        Xw = zeros(num_points, 1);
        Yw = zeros(num_points, 1);
        Zw = zeros(num_points, 1);

        for i = 1:num_points
            [x(i), y(i)] = ginput(1);
            plot(x(i), y(i), 'ro', 'MarkerSize', 10, 'LineWidth', 2);
            prompt = sprintf('Inserisci coordinate 3D per il punto %d [X Y Z]: ', i);
            world_coords = input(prompt);
            Xw(i) = world_coords(1);
            Yw(i) = world_coords(2);
            Zw(i) = world_coords(3);
            text(x(i), y(i), sprintf('(%0.2f, %0.2f, %0.2f)', Xw(i), Yw(i), Zw(i)), ...
                'Color', 'w', 'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'left');
        end

        selected_points_2D = [x, y];
        selected_points_3D = [Xw, Yw, Zw];
        save(pixel_file, 'selected_points_2D');
        save(world_file, 'selected_points_3D');
        disp(['Punti 2D salvati in ' pixel_file]);
        disp(['Punti 3D salvati in ' world_file]);
    end

    hold off;
end
