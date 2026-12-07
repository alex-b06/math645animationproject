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
rotate_amount = pi/10;
Trotateright = [cos(rotate_amount) -sin(rotate_amount) 0; sin(rotate_amount) cos(rotate_amount) 0; 0 0 1]; 
for i=1:20
    PRout = Tshiftinv*PRout;
    PRout = Trotateright*PRout;
    PRout = Tshift*PRout;
    plot(PRout(1,:),PRout(2,:),'k.') 
    axis([-500 500 -500 500]) 
    pause(speed)
end 
PRfinal = PR; 