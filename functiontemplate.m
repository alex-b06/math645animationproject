function [exitflag, MatrixOut, x_final, y_final] = functiontemplate(MatrixIn,x_init, y_init, extraparams)
    arguments
        MatrixIn
        x_init
        y_init
        extraparams = 0
    end

    %define the homogeneous coordinates origin shift
    Tshift = [1 0 x_init; 0 1 y_init; 0 0 1]; %from the origin to the center
    Tshiftinv = inv(Tshift); %from the center to the origin

    %define the 3x3 transformation matrix
    rotate_amount = pi/10;
    T = [cos(rotate_amount) -sin(rotate_amount) 0; sin(rotate_amount) cos(rotate_amount) 0; 0 0 1]; 

    %apply the transformation
    MatrixOut = Tshiftinv * MatrixIn; %shift to origin
    MatrixOut = T * MatrixOut; %apply transformation
    MatrixOut = Tshift * MatrixOut; %shift back

    x_final = x_init + T(1,3); %when moved to the origin, the center only moves by the translation at T(1,3)
    y_final = y_init + T(2,3); %when moved to the origin, the center only moves by the translation at T(2,3)
    exitflag = 0;
end