% rotates by the theta value
function [exitflag, MatrixOut, x_final, y_final] = rotateM(MatrixIn,x_init, y_init, theta)
    arguments
        MatrixIn
        x_init
        y_init
        theta = 0
    end

    %define the homogeneous coordinates origin shift
    Tshift = [1 0 x_init; 0 1 y_init; 0 0 1]; %from the origin to the center
    Tshiftinv = inv(Tshift); %from the center to the origin

    %define the 3x3 transformation matrix
    T = [cos(theta) -sin(theta) 0; sin(theta) cos(theta) 0; 0 0 1]; 

    %apply the transformation
    MatrixOut = Tshiftinv * MatrixIn; %shift to origin
    MatrixOut = T * MatrixOut; %apply transformation
    MatrixOut = Tshift * MatrixOut; %shift back

    %update output parameters
    x_final = x_init + T(1,3); %when moved to the origin, the center only moves by the translation at T(1,3)
    y_final = y_init + T(2,3); %when moved to the origin, the center only moves by the translation at T(2,3)
    exitflag = 0;
end