% convert images to matrices
PR1 = imread("parappaanimationprojresized.jpg");
PRout1 = Jpeg2pointsConverterNoPause(PR1, 100);


PR2 = imread("parappaanimationprojframe2.jpg");
PRout2 = Jpeg2pointsConverter(PR2, 50);
% add extra 1010 points at [86; 31]
for i = 1:1010
    PRout2 = [PRout2, [86; 31]];
end

%before and after
B = PRout1;
A = PRout2;


for k=0:1/6:1
    C = (1-k)*B + k*A; 
    plot(C(1,:),C(2,:),'.')
    axis([-50 200 -100 200])
    pause
end