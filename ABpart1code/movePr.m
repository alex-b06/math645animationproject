% convert images to matrices
PR1 = imread("parappaanimationprojresized.jpg");
PRout1 = Jpeg2pointsConverterNoPause(PR1, 100);

% add the extra columns of 1's for homogeneous coordinates method
PRoutmodified = [PRout1; ones(1, 10229)];

%define the small-step shifting matrix
Shift = [1 0 5; 0 1 5; 0 0 1];

for i=0:50
    plot(PRoutmodified(1,:),PRoutmodified(2,:),'k.')
    axis([-50 200 -100 200])
    PRoutmodified=Shift*PRoutmodified;
    pause;
end