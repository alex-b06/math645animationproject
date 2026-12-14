% Scene 4: Beaver Dance Party
% Made by Devaja Dutta
% In this scene, the beavers will dance and have an awesome time to the
% music "Linus and Lucy" from one of the Peanuts movies. The background
% will change to different colors while this happens
clear

beaver1 = imread('images/beaver.jpeg'); % load beaver 1
Coutbeaver1 = Jpeg2pointsConverterNoPause(beaver1,250); % holds points
Cbeaver1 = [Coutbeaver1; ones(1, size(Coutbeaver1,2))]; % beaver 1 coords


beaver2 = imread('images/part3_evilbeaver.jpg'); % load beaver 2
Coutbeaver2 = Jpeg2pointsConverterNoPause(beaver2,250); % holds points
Cbeaver2 = [Coutbeaver2; ones(1, size(Coutbeaver2,2))]; % beaver 2 coords


beaver3 = imread('images/beaver.jpeg'); % load beaver 3
Coutbeaver3 = Jpeg2pointsConverterNoPause(beaver3,250); % holds points
Cbeaver3 = [Coutbeaver3; ones(1, size(Coutbeaver3,2))]; % beaver 3 coords


beaver4 = imread('images/part3_evilbeaver.jpg'); % load beaver 4
Coutbeaver4 = Jpeg2pointsConverterNoPause(beaver4,250); % holds points
Cbeaver4 = [Coutbeaver4; ones(1, size(Coutbeaver4,2))]; % beaver  4 coords



bass = imread('images/bass.jpeg'); % load bass
Coutbass = Jpeg2pointsConverterNoPause(bass,250); % holds points
Cbass = [Coutbass; ones(1, size(Coutbass,2))]; % bass coords


beaver5 = imread('images/beaver.jpeg'); % load beaver 5
Coutbeaver5 = Jpeg2pointsConverterNoPause(beaver5,250); % holds points
Cbeaver5 = [Coutbeaver5; ones(1, size(Coutbeaver5,2))]; % beaver 5 coords

beaver6 = imread('images/beaver.jpeg'); % load beaver 6
Coutbeaver6 = Jpeg2pointsConverterNoPause(beaver6,250); % holds points
Cbeaver6 = [Coutbeaver6; ones(1, size(Coutbeaver6,2))]; % beaver 6 coords

beaver7 = imread('images/beaver.jpeg'); % load beaver 7
Coutbeaver7 = Jpeg2pointsConverterNoPause(beaver7,250); % holds points
Cbeaver7 = [Coutbeaver7; ones(1, size(Coutbeaver7,2))]; % beaver 7 coords

piano = imread('images/piano.jpeg'); % load piano
Coutpiano = Jpeg2pointsConverterNoPause(piano,250); % holds points
Cpiano = [Coutpiano; ones(1, size(Coutpiano,2))]; % piano coords


% plot beavers and bass and piano
plot(Cbeaver1(1,:),Cbeaver1(2,:),'k.'); hold on;
plot(Cbeaver2(1,:),Cbeaver2(2,:),'k.');
plot(Cbeaver3(1,:),Cbeaver3(2,:),'k.');
plot(Cbeaver4(1,:),Cbeaver4(2,:),'k.');

plot(Cbass(1,:),Cbass(2,:),'k.');

plot(Cbeaver5(1,:),Cbeaver5(2,:),'k.');
plot(Cbeaver6(1,:),Cbeaver6(2,:),'k.');
plot(Cbeaver7(1,:),Cbeaver7(2,:),'k.');

plot(Cpiano(1,:),Cpiano(2,:),'k.');





axis equal

% beaver that shimmies side to side

% beaver 1 center coords
xc1 = mean(Cbeaver1(1,:));
yc1 = mean(Cbeaver1(2,:));

% translate and scale beaver 1
[~, Cbeaver1, xc1, yc1] = translateM(Cbeaver1, xc1, yc1, 500 - 642.45, 325 - 872.43);
[~, Cbeaver1, xc1, yc1] = scaleM(Cbeaver1, xc1, yc1, 0.15, 0.15);



% beaver that spins clockwise

% beaver 2 center coords
xc2 = mean(Cbeaver2(1,:));
yc2 = mean(Cbeaver2(2,:));

% translate and scale beaver
[~, Cbeaver2, xc2, yc2] = translateM(Cbeaver2, xc2, yc2, 250 - xc2, 400 - yc2);
[~, Cbeaver2, xc2, yc2] = scaleM(Cbeaver2, xc2, yc2, 0.18, 0.18);


% beaver that bounces 

% beaver 3 center coords
xc3 = mean(Cbeaver3(1,:));
yc3 = mean(Cbeaver3(2,:));

% translate and scale beaver
[~, Cbeaver3, xc3, yc3] = translateM(Cbeaver3, xc3, yc3, 150 - 642.45, 550 - 872.43);
[~, Cbeaver3, xc3, yc3] = scaleM(Cbeaver3, xc3, yc3, 0.15, 0.15);


% double bass beaver
% beaver 4 center coords
xc4 = mean(Cbeaver4(1,:));
yc4 = mean(Cbeaver4(2,:));
% translate and scale beaver
[~, Cbeaver4, xc4, yc4] = translateM(Cbeaver4, xc4, yc4, 150 - xc4, 200 - yc4);
[~, Cbeaver4, xc4, yc4] = scaleM(Cbeaver4, xc4, yc4, 0.18, 0.18);


% bass

% bass center coords
xcbass = mean(Cbass(1,:));
ycbass = mean(Cbass(2,:));
% translate and scale bass
[~, Cbass, xcbass, ycbass] = scaleM(Cbass, xcbass, ycbass, 0.07, 0.07);
[~, Cbass, xcbass, ycbass] = translateM(Cbass, xcbass, ycbass, 220 - 1000, 200 - 925);


% bouncing  beaver
% beaver 5 center coords
xc5 = mean(Cbeaver5(1,:));
yc5 = mean(Cbeaver5(2,:));

% translate and scale and reflect beaver
[~, Cbeaver5, xc5, yc5] = translateM(Cbeaver5, xc5, yc5, 500 - 642.45, 550 - 872.43);
[~, Cbeaver5, xc5, yc5] = scaleM(Cbeaver5, xc5, yc5, 0.15, 0.15);
[~, Cbeaver5, xc5, yc5] = reflectM(Cbeaver5, xc5, yc5);


% tail spin beaver

% beaver 6 center coords
xc6 = mean(Cbeaver6(1,:));
yc6 = mean(Cbeaver6(2,:));

% translate and scale and rotate beaver
[~, Cbeaver6, xc6, yc6] = translateM(Cbeaver6, xc6, yc6, 575 - 642.45, 150 - 872.43);
[~, Cbeaver6, xc6, yc6] = scaleM(Cbeaver6, xc6, yc6, 0.15, 0.15);
[~, Cbeaver6, xc6, yc6] = rotateM(Cbeaver6, xc6, yc6, pi/2);


% piano beaver
% beaver 7 center coords
xc7 = mean(Cbeaver7(1,:));
yc7 = mean(Cbeaver7(2,:));

% translate and scale and rotate and reflect beaver
[~, Cbeaver7, xc7, yc7] = translateM(Cbeaver7, xc7, yc7, 410 - 642.45, 125 - 872.43);
[~, Cbeaver7, xc7, yc7] = scaleM(Cbeaver7, xc7, yc7, 0.15, 0.15);
[~, Cbeaver7, xc7, yc7] = reflectM(Cbeaver7, xc7, yc7);
[~, Cbeaver7, xc7, yc7] = rotateM(Cbeaver7, xc7, yc7, -0.1);



% piano
% piano center coords
xcpiano = mean(Cpiano(1,:));
ycpiano = mean(Cpiano(2,:));

% translate and scale piano
[~, Cpiano, xcpiano, ycpiano] = scaleM(Cpiano, xcpiano, ycpiano, 0.10, 0.10);
[~, Cpiano, xcpiano, ycpiano] = translateM(Cpiano, xcpiano, ycpiano, 325 - xcpiano, 130 - ycpiano);
[~, Cpiano, xcpiano, ycpiano] = reflectM(Cpiano, xcpiano, ycpiano);




% function for drawing everything. takes in each object that must be drawn
function draw_beavers(Cbeaver1, Cbeaver2, Cbeaver3, Cbeaver4, Cbass, Cbeaver5, Cbeaver6, Cbeaver7, Cpiano)
    clf

    % makes the background rainbow
    colors = 'rgbcmy';
    fill([0 700 700 0], [0 0 650 650], colors(randi(6)), 'FaceAlpha', 0.3, 'EdgeColor', 'none');
    hold on;

    % plots each beaver and the instruments
    plot(Cbeaver1(1,:), Cbeaver1(2,:), 'k.');
    hold on;
    plot(Cbeaver2(1,:), Cbeaver2(2,:), 'k.');
    plot(Cbeaver3(1,:), Cbeaver3(2,:), 'k.');
    plot(Cbeaver4(1,:), Cbeaver4(2,:), 'k.');
    plot(Cbass(1,:), Cbass(2,:), 'k.');


    plot(Cbeaver5(1,:), Cbeaver5(2,:), 'k.');
    plot(Cbeaver6(1,:), Cbeaver6(2,:), 'k.');
    plot(Cbeaver7(1,:), Cbeaver7(2,:), 'k.');

    plot(Cpiano(1,:), Cpiano(2,:), 'k.');


    axis equal; 
    axis([0 700 0 650])
    text(10, 630, 'Devaja', 'FontSize', 14);
    drawnow; 
    pause(0.20)
end

draw_beavers(Cbeaver1, Cbeaver2, Cbeaver3, Cbeaver4, Cbass, Cbeaver5, Cbeaver6, Cbeaver7, Cpiano);
text(350, 600, 'Beaver dance party!', 'HorizontalAlignment', 'center', 'FontSize', 16, 'BackgroundColor', 'w', 'EdgeColor', 'k');
pause(2);


% reads in the music and plays it
[y, Fs] = audioread('linuslucy.m4a');
sound(y, Fs);


% beaver dancing loop. rotates through 4 motions while the music plays. 
for k= 1:14

    % move #1
    
        [~, Cbeaver1, xc1, yc1] = rotateM(Cbeaver1, xc1, yc1, -0.3);
        [~, Cbeaver2, xc2, yc2] = rotateM(Cbeaver2, xc2, yc2, -pi/2);
        [~, Cbeaver3, xc3, yc3] = scaleM(Cbeaver3, xc3, yc3, 0.5, 0.5);

        [~, Cbeaver4, xc4, yc4] = rotateM(Cbeaver4, xc4, yc4, -0.3);
        [~, Cbass, xcbass, ycbass] = rotateM(Cbass, xcbass, ycbass, -0.15);
        [~, Cbeaver5, xc5, yc5] = translateM(Cbeaver5, xc5, yc5, 0, 10);
        [~, Cbeaver5, xc5, yc5] = rotateM(Cbeaver5, xc5, yc5, -0.1);
        [~, Cbeaver6, xc6, yc6] = reflectM(Cbeaver6, xc6, yc6);
        [~, Cbeaver6, xc6, yc6] = translateM(Cbeaver6, xc6, yc6, 0,10);

        [~, Cbeaver7, xc7, yc7] = rotateM(Cbeaver7, xc7, yc7, -0.3);
        [~, Cbeaver7, xc7, yc7] = rotateM(Cbeaver7, xc7, yc7, -0.1);






        draw_beavers(Cbeaver1, Cbeaver2, Cbeaver3, Cbeaver4, Cbass, Cbeaver5, Cbeaver6, Cbeaver7, Cpiano);


    % move #2
        [~, Cbeaver1, xc1, yc1] = rotateM(Cbeaver1, xc1, yc1, 0.3);
        [~, Cbeaver2, xc2, yc2] = rotateM(Cbeaver2, xc2, yc2, -pi/2);
        [~, Cbeaver3, xc3, yc3] = scaleM(Cbeaver3, xc3, yc3, 2, 2);
        [~, Cbeaver4, xc4, yc4] = rotateM(Cbeaver4, xc4, yc4, 0.3);
        [~, Cbass, xcbass, ycbass] = rotateM(Cbass, xcbass, ycbass, 0.15);
        [~, Cbeaver5, xc5, yc5] = translateM(Cbeaver5, xc5, yc5, 0, -10);
        [~, Cbeaver5, xc5, yc5] = rotateM(Cbeaver5, xc5, yc5, 0.1);
        [~, Cbeaver6, xc6, yc6] = reflectM(Cbeaver6, xc6, yc6);
        [~, Cbeaver6, xc6, yc6] = translateM(Cbeaver6, xc6, yc6, 0, -10);
        [~, Cbeaver7, xc7, yc7] = rotateM(Cbeaver7, xc7, yc7, 0.3);
        [~, Cbeaver7, xc7, yc7] = rotateM(Cbeaver7, xc7, yc7, 0.1);







        draw_beavers(Cbeaver1, Cbeaver2, Cbeaver3, Cbeaver4, Cbass, Cbeaver5, Cbeaver6, Cbeaver7, Cpiano);

    % move #3
        [~, Cbeaver1, xc1, yc1] = reflectM(Cbeaver1, xc1, yc1);
        [~, Cbeaver1, xc1, yc1] = rotateM(Cbeaver1, xc1, yc1, 0.3);
        [~, Cbeaver3, xc3, yc3] = scaleM(Cbeaver3, xc3, yc3, 0.5, 0.5);
        [~, Cbeaver4, xc4, yc4] = rotateM(Cbeaver4, xc4, yc4, -0.3);

        [~, Cbass, xcbass, ycbass] = rotateM(Cbass, xcbass, ycbass, -0.15);
        [~, Cbeaver2, xc2, yc2] = rotateM(Cbeaver2, xc2, yc2, -pi/2);
        [~, Cbeaver5, xc5, yc5] = translateM(Cbeaver5, xc5, yc5, 0, 10);
        [~, Cbeaver5, xc5, yc5] = rotateM(Cbeaver5, xc5, yc5, -0.1);
        [~, Cbeaver6, xc6, yc6] = reflectM(Cbeaver6, xc6, yc6);
        [~, Cbeaver6, xc6, yc6] = translateM(Cbeaver6, xc6, yc6, 0, 10);

        [~, Cbeaver7, xc7, yc7] = rotateM(Cbeaver7, xc7, yc7, -0.3);
        [~, Cbeaver7, xc7, yc7] = rotateM(Cbeaver7, xc7, yc7, -0.1);





        draw_beavers(Cbeaver1, Cbeaver2, Cbeaver3, Cbeaver4, Cbass, Cbeaver5, Cbeaver6, Cbeaver7, Cpiano);



    % move #4
        [~, Cbeaver1, xc1, yc1] = rotateM(Cbeaver1, xc1, yc1, -0.3);
        [~, Cbeaver2, xc2, yc2] = rotateM(Cbeaver2, xc2, yc2, -pi/2);
        [~, Cbeaver3, xc3, yc3] = scaleM(Cbeaver3, xc3, yc3, 2, 2);
        [~, Cbeaver4, xc4, yc4] = rotateM(Cbeaver4, xc4, yc4, 0.3);

        [~, Cbass, xcbass, ycbass] = rotateM(Cbass, xcbass, ycbass, 0.15);
        [~, Cbeaver5, xc5, yc5] = translateM(Cbeaver5, xc5, yc5, 0, -10);
        [~, Cbeaver5, xc5, yc5] = rotateM(Cbeaver5, xc5, yc5, 0.1);
        [~, Cbeaver6, xc6, yc6] = reflectM(Cbeaver6, xc6, yc6);
        [~, Cbeaver6, xc6, yc6] = translateM(Cbeaver6, xc6, yc6, 0, -10);

        [~, Cbeaver7, xc7, yc7] = rotateM(Cbeaver7, xc7, yc7, 0.3);
        [~, Cbeaver7, xc7, yc7] = rotateM(Cbeaver7, xc7, yc7, 0.1);




        draw_beavers(Cbeaver1, Cbeaver2, Cbeaver3, Cbeaver4, Cbass, Cbeaver5, Cbeaver6, Cbeaver7, Cpiano);


        [~, Cbeaver1, xc1, yc1] = reflectM(Cbeaver1, xc1, yc1);

   
       
        

end
