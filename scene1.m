% Scene 1: Beaver chops down tree and drags it off to the left
% Made by Devaja Dutta
% In this scene, one beaver will chop down a tree. The tree will morph
% twice and fall. Then the beaver will drag the tree offscreen

beaver = imread('images/beaver.jpeg'); % load beaver
Coutbeaver = Jpeg2pointsConverterNoPause(beaver,250); % holds points

treeWhole = imread('images/treeWhole.jpeg'); % load whole tree image
CouttreeWhole = Jpeg2pointsConverterNoPause(treeWhole,250); % holds points for whole tree

treeCut = imread('images/treeCut.jpeg'); % load cut down tree image
CouttreeCut = Jpeg2pointsConverterNoPause(treeCut,250); % holds points for cut down tree


treeGnawed = imread('images/treeGnawed.jpeg'); % load gnawed tree image
CouttreeGnawed = Jpeg2pointsConverterNoPause(treeGnawed,250); % holds points for gnawed tree

 



Cbeaver = [Coutbeaver; ones(1, size(Coutbeaver,2))]; % beaver coords
CtreeWhole   = [CouttreeWhole;   ones(1, size(CouttreeWhole,2))]; % whole tree coords
CtreeGnawed = [CouttreeGnawed; ones(1, size(CouttreeGnawed,2))]; % gnawed tree coords
CtreeCut= [CouttreeCut; ones(1, size(CouttreeCut,2))]; % cut tree coords

plot(Cbeaver(1,:),Cbeaver(2,:),'k.');  % plot the beaver

hold on
plot(CtreeWhole(1,:),CtreeWhole(2,:),'k.'); % plot the tree


axis equal


xbcenter = mean(Cbeaver(1,:)); % mean of x points
ybcenter = mean(Cbeaver(2,:)); % mean of y points

% puts beaver in correct spot to start the scene and makes it smaller
[~, Cbeaver, xbcenter, ybcenter] = translateM(Cbeaver, xbcenter, ybcenter, -700, -min(Cbeaver(2,:))); 
[~, Cbeaver, xbcenter, ybcenter] = scaleM(Cbeaver, xbcenter, ybcenter, 0.25, 0.25); 


% mean of whole tree x and y points
xtcenter = mean(CtreeWhole(1,:));  
ytcenter = mean(CtreeWhole(2,:));  


% puts tree in correct spot to start the scene and makes it smaller
[~, CtreeWhole, xtcenter, ytcenter] = translateM(CtreeWhole, xtcenter, ytcenter, 300, -100);
[~, CtreeWhole, xtcenter, ytcenter] = scaleM(CtreeWhole, xtcenter, ytcenter, 0.25, 0.3);

% mean of gnawed tree x and y points
xgcenter = mean(CtreeGnawed(1,:));
ygcenter = mean(CtreeGnawed(2,:));

% puts gnawed tree in correct spot to start the scene and makes it smaller
[~, CtreeGnawed, xgcenter, ygcenter] = translateM(CtreeGnawed, xgcenter, ygcenter, 300, -100);
[~, CtreeGnawed, xgcenter, ygcenter] = scaleM(CtreeGnawed, xgcenter, ygcenter, 0.25, 0.3);

% mean of gnawed tree x and y points
xccenter = mean(CtreeCut(1,:));
yccenter = mean(CtreeCut(2,:));

% puts cut tree in correct spot to start the scene and makes it smaller
[~, CtreeCut, xccenter, yccenter] = translateM(CtreeCut, xccenter, yccenter, 300, -100);
[~, CtreeCut, xccenter, yccenter] = scaleM(CtreeCut, xccenter, yccenter, 0.25, 0.3);



% function for drawing scene and each of it's objects. takes in the beaver
% and whatever tree is being drawn. 
function draw_scene(Cbeaver, Ctree)
    clf
    % sets background
    background_img = imread("images\scene1background.jpeg"); 
    imagesc(-105, -390, flipud(background_img));
    hold on
    set(gca, 'YDir', 'normal');
    plot(Ctree(1,:), Ctree(2,:), 'k.'); hold on % plots tree
    plot(Cbeaver(1,:), Cbeaver(2,:), 'k.'); % plots beaver
    axis equal; axis([0 700 0 650])
    text(10, 30, 'Devaja', 'FontSize', 14);
    drawnow; pause(0.05)
end

draw_scene(Cbeaver, CtreeWhole)
text(350, 600, 'Gathering logs...', 'HorizontalAlignment', 'center', 'FontSize', 16, 'BackgroundColor', 'w', 'EdgeColor', 'k');
pause(2)

% beaver walking loop
for k = 1:57
    % moves the beaver forward
    [~, Cbeaver, xbcenter, ybcenter] = translateM(Cbeaver, xbcenter, ybcenter, 10, 0);
    clf
    %set background
    background_img = imread("images\scene1background.jpeg");
    imagesc(-105, -390, flipud(background_img));
    hold on
    set(gca, 'YDir', 'normal');

    %plot tree
    plot(CtreeWhole(1,:), CtreeWhole(2,:), 'k.'); hold on
    %plot beaver
    plot(Cbeaver(1,:), Cbeaver(2,:), 'k.');
    axis equal; 
    axis([0 700 0 650])
    text(10, 30, 'Devaja', 'FontSize', 14);
    drawnow
    pause(0.05)
end

CtreeStart = CtreeWhole; % set the starting tree to whole tree

% beaver chewing
for k = 1:20


    % making the beaver chew and the tree morph
    [~, Cbeaver, xbcenter, ybcenter] = rotateM(Cbeaver, xbcenter, ybcenter, 0.09); 
    [~, CtreeWhole, xtcenter, ytcenter] = morphM(CtreeStart, CtreeGnawed, xtcenter, ytcenter, k*5);
    draw_scene(Cbeaver, CtreeWhole)
    
    [~, Cbeaver, xbcenter, ybcenter] = rotateM(Cbeaver, xbcenter, ybcenter, -0.09);
    draw_scene(Cbeaver, CtreeWhole)



       
end


% beaver steps back 
for k = 1:3

    % beaver takes steps back
    [~, Cbeaver, xbcenter, ybcenter] = translateM(Cbeaver, xbcenter, ybcenter, -10, 0);
    clf
    % background is set
    background_img = imread("images\scene1background.jpeg");
    imagesc(-105, -390, flipud(background_img));
    hold on
    set(gca, 'YDir', 'normal');
    plot(CtreeWhole(1,:), CtreeWhole(2,:), 'k.'); hold on % plot tree 
    plot(Cbeaver(1,:), Cbeaver(2,:), 'k.'); % plot beaver 
    axis equal; 
    axis([0 700 0 650])
    text(10, 30, 'Devaja', 'FontSize', 14);
    drawnow
    pause(0.05)
end


% tree morphs and rotates (aka falls down)
CtreeStart = CtreeWhole;   
for k = 1:20
    % tree morphs into cut tree 
    [~, Ctemp, ~, ~] = morphM(CtreeStart, CtreeCut, 0, 0, k*5);
    xc = mean(Ctemp(1,:));
    yc = mean(Ctemp(2,:));
    % tree falls down
    [~, Ctemp, ~, ~] = rotateM(Ctemp, xc, yc, -(pi/2) * k/20);
    [~, Ctemp, ~, ~] = translateM(Ctemp, xc, yc, 5*k, -2.5*k);
    draw_scene(Cbeaver, Ctemp)
end
    CtreeCut=Ctemp; % set temp tree to the cut tree

% beaver steps forward
for k = 1:2
    [~, Cbeaver, xbcenter, ybcenter] = translateM(Cbeaver, xbcenter, ybcenter, 10, 0);
    clf
    % plot the background
    background_img = imread("images\scene1background.jpeg");
    imagesc(-105, -390, flipud(background_img));
    hold on
    set(gca, 'YDir', 'normal');

    % plot the cut tree
    plot(CtreeCut(1,:), CtreeCut(2,:), 'k.'); hold on

    % plot the beaver
    plot(Cbeaver(1,:), Cbeaver(2,:), 'k.');

    axis equal; 
    axis([0 700 0 650])
    text(10, 30, 'Devaja', 'FontSize', 14);
    drawnow
    pause(0.05)
end

% beaver drags tree back
for k = 1:60
    [~, Cbeaver,xbcenter, ybcenter] = translateM(Cbeaver,xbcenter, ybcenter, -20, 0); % beaver moves back
    [~, CtreeCut, xccenter, xccenter] = translateM(CtreeCut, xccenter, yccenter, -20, 0); % tree moves back
    draw_scene(Cbeaver, CtreeCut)
end









    




