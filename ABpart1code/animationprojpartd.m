function PRfinal = animationprojpartd(x_init,y_init,speed) 
%start by importing the image and adding a third column of 1's for 
%homogenous coordinate transformation 
PR = imread("parappaanimationprojresized.jpg"); 
PRout = Jpeg2pointsConverterNoPause(PR, 100); 
PRout = PRout - mean(PRout, 2);
PRout = [PRout; ones(1, 10229)];
%define a homogeneous coordinate transf matrix for the input vals 
Tshift = [1 0 x_init; 0 1 y_init; 0 0 1]; 
Tshiftinv = inv(Tshift); 
PRout = Tshift*PRout; 
%define 3x3 shear and rotation matrices
shear_amount = .5;
rotate_amount = pi/6;
Tshearright = [1 shear_amount 0; 0 1 0; 0 0 1]; 
Tshearleft = [1 -shear_amount 0; 0 1 0; 0 0 1]; 
Trotateright = [cos(rotate_amount) -sin(rotate_amount) 0; sin(rotate_amount) cos(rotate_amount) 0; 0 0 1]; 
Trotateleft = [cos(rotate_amount) sin(rotate_amount) 0; -sin(rotate_amount) cos(rotate_amount) 0; 0 0 1]; 
%define right shift matrix
shift_amount = 20;
Trightshift = [1 0 shift_amount; 0 1 0; 0 0 1]; 
for i=1:50 
    if mod(i,4) == 1 
        PRout = Tshiftinv*PRout;
        PRout = Tshearright*PRout; 
        PRout = Trotateright*PRout;
        PRout = Trightshift*PRout;
        PRout = Tshift*PRout; 
    end 
    if mod(i,4) == 2 
        PRout = Tshiftinv*PRout; 
        PRout = inv(Trotateright)*PRout; 
        PRout = inv(Tshearright)*PRout;
        PRout = inv(Trightshift)*PRout;
        PRout = Tshift*PRout; 
    end 
    if mod(i,4) == 3 
        PRout = Tshiftinv*PRout; 
        PRout = Tshearleft*PRout; 
        PRout = Trotateleft*PRout;
        PRout = inv(Trightshift)*PRout;
        PRout = Tshift*PRout; 
    end 
    if mod(i,4) == 0 
        PRout = Tshiftinv*PRout; 
        PRout = inv(Trotateleft)*PRout; 
        PRout = inv(Tshearleft)*PRout;
        PRout = (Trightshift)*PRout;
        PRout = Tshift*PRout; 
    end 
    plot(PRout(1,:),PRout(2,:),'k.') 
    axis([-500 500 -500 500]) 
    pause(speed)
end 
PRfinal = PR; 