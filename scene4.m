addpath('ABpart1code\');
clear

beaver1 = imread('images/beaver.jpeg'); % load beaver
Coutbeaver1 = Jpeg2pointsConverterNoPause(beaver1,250); % holds points
Cbeaver1 = [Coutbeaver1; ones(1, size(Coutbeaver1,2))]; % beaver coords


beaver2 = imread('images/beaver.jpeg'); % load beaver
Coutbeaver2 = Jpeg2pointsConverterNoPause(beaver2,250); % holds points
Cbeaver2 = [Coutbeaver2; ones(1, size(Coutbeaver2,2))]; % beaver coords


beaver3 = imread('images/beaver.jpeg'); % load beaver
Coutbeaver3 = Jpeg2pointsConverterNoPause(beaver3,250); % holds points
Cbeaver3 = [Coutbeaver3; ones(1, size(Coutbeaver3,2))]; % beaver coords


beaver4 = imread('images/beaver.jpeg'); % load beaver
Coutbeaver4 = Jpeg2pointsConverterNoPause(beaver4,250); % holds points
Cbeaver4 = [Coutbeaver4; ones(1, size(Coutbeaver4,2))]; % beaver coords

figure
plot(Cbeaver1(1,:),Cbeaver1(2,:),'k.'); hold on;
plot(Cbeaver2(1,:),Cbeaver2(2,:),'k.');
plot(Cbeaver3(1,:),Cbeaver3(2,:),'k.');
plot(Cbeaver4(1,:),Cbeaver4(2,:),'k.');



axis equal

% beaver that shimmies side to side

xc1 = mean(Cbeaver1(1,:));
yc1 = mean(Cbeaver1(2,:));

[~, Cbeaver1, xc1, yc1] = translateM(Cbeaver1, xc1, yc1, 500 - 642.45, 325 - 872.43);
[~, Cbeaver1, xc1, yc1] = scaleM(Cbeaver1, xc1, yc1, 0.15, 0.15);



% beaver that spins clockwise
xc2 = mean(Cbeaver2(1,:));
yc2 = mean(Cbeaver2(2,:));

[~, Cbeaver2, xc2, yc2] = translateM(Cbeaver2, xc2, yc2, 250 - 642.45, 375 - 872.43);
[~, Cbeaver2, xc2, yc2] = scaleM(Cbeaver2, xc2, yc2, 0.15, 0.15);


% beaver that bounces 
xc3 = mean(Cbeaver3(1,:));
yc3 = mean(Cbeaver3(2,:));

[~, Cbeaver3, xc3, yc3] = translateM(Cbeaver3, xc3, yc3, 150 - 642.45, 550 - 872.43);
[~, Cbeaver3, xc3, yc3] = scaleM(Cbeaver3, xc3, yc3, 0.15, 0.15);


% double bass beaver
xc4 = mean(Cbeaver4(1,:));
yc4 = mean(Cbeaver4(2,:));

[~, Cbeaver4, xc4, yc4] = translateM(Cbeaver4, xc4, yc4, 150 - 642.45, 100 - 872.43);
[~, Cbeaver4, xc4, yc4] = scaleM(Cbeaver4, xc4, yc4, 0.15, 0.15);



function draw_beavers(Cbeaver1, Cbeaver2, Cbeaver3, Cbeaver4)
    clf
    plot(Cbeaver1(1,:), Cbeaver1(2,:), 'k.');
    hold on;
    plot(Cbeaver2(1,:), Cbeaver2(2,:), 'k.');
    plot(Cbeaver3(1,:), Cbeaver3(2,:), 'k.');
    plot(Cbeaver4(1,:), Cbeaver4(2,:), 'k.');


    axis equal; 
    axis([0 700 0 650])
    drawnow; 
    pause(0.5)
end

for k= 1:50

    % move #1
    
        [~, Cbeaver1, xc1, yc1] = rotateM(Cbeaver1, xc1, yc1, -0.3);
        [~, Cbeaver2, xc2, yc2] = rotateM(Cbeaver2, xc2, yc2, -pi/2);
        [~, Cbeaver3, xc3, yc3] = scaleM(Cbeaver3, xc3, yc3, 0.5, 0.5);

        [~, Cbeaver4, xc4, yc4] = rotateM(Cbeaver4, xc4, yc4, -0.3);



        draw_beavers(Cbeaver1, Cbeaver2, Cbeaver3, Cbeaver4);


    % move #2
        [~, Cbeaver1, xc1, yc1] = rotateM(Cbeaver1, xc1, yc1, 0.3);
        [~, Cbeaver2, xc2, yc2] = rotateM(Cbeaver2, xc2, yc2, -pi/2);
        [~, Cbeaver3, xc3, yc3] = scaleM(Cbeaver3, xc3, yc3, 2, 2);
        [~, Cbeaver4, xc4, yc4] = rotateM(Cbeaver4, xc4, yc4, 0.3);




        draw_beavers(Cbeaver1, Cbeaver2, Cbeaver3, Cbeaver4);

    % move #3
        [~, Cbeaver1, xc1, yc1] = reflectM(Cbeaver1, xc1, yc1);
        [~, Cbeaver1, xc1, yc1] = rotateM(Cbeaver1, xc1, yc1, 0.3);
        [~, Cbeaver3, xc3, yc3] = scaleM(Cbeaver3, xc3, yc3, 0.5, 0.5);
        [~, Cbeaver4, xc4, yc4] = rotateM(Cbeaver4, xc4, yc4, -0.3);

        [~, Cbeaver2, xc2, yc2] = rotateM(Cbeaver2, xc2, yc2, -pi/2);


        draw_beavers(Cbeaver1, Cbeaver2, Cbeaver3, Cbeaver4);


    % move #4
        [~, Cbeaver1, xc1, yc1] = rotateM(Cbeaver1, xc1, yc1, -0.3);
        [~, Cbeaver2, xc2, yc2] = rotateM(Cbeaver2, xc2, yc2, -pi/2);
        [~, Cbeaver3, xc3, yc3] = scaleM(Cbeaver3, xc3, yc3, 2, 2);
        [~, Cbeaver4, xc4, yc4] = rotateM(Cbeaver4, xc4, yc4, 0.3);



        draw_beavers(Cbeaver1, Cbeaver2, Cbeaver3, Cbeaver4);


        [~, Cbeaver1, xc1, yc1] = reflectM(Cbeaver1, xc1, yc1);

   
       
        

end
