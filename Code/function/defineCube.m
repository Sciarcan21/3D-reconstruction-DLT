function [vertices, faces, normals, centerCube] = defineCube()
    vertices = [0 0 0;
                3 0 0;
                3 0 3;
                0 0 3;
                0 3 0;
                3 3 0;
                3 3 3;
                0 3 3];

    faces = [1 2 6 5;
             4 3 7 8;
             1 2 3 4;
             2 6 7 3;
             5 6 7 8;
             1 5 8 4];

    normals = [ 0  0 -1;
                0  0  1;
                0 -1  0;
                1  0  0;
                0  1  0;
               -1  0  0];

    centerCube = [1.5; 1.5; 1.5];
end
