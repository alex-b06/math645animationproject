% beaver chopping down tree, and then walking to the left
addpath('ABpart1code\');
clear


beaver = imread('images/beaver.jpeg'); % load beaver
Coutbeaver = Jpeg2pointsConverterNoPause(beaver,250); % holds points

treeWhole = imread('images/treeWhole.jpeg'); % load tree
CouttreeWhole = Jpeg2pointsConverterNoPause(treeWhole,250); % holds points

treeCut = imread('images/treeCut.jpeg'); % load cut tree
CouttreeCut = Jpeg2pointsConverterNoPause(treeCut,250); % holds points


treeGnawed = imread('images/treeGnawed.jpeg'); % load gnawed tree
CouttreeGnawed = Jpeg2pointsConverterNoPause(treeGnawed,250); % holds points


%close all
 



Cbeaver = [Coutbeaver; ones(1, size(Coutbeaver,2))]; % beaver coords
CtreeWhole   = [CouttreeWhole;   ones(1, size(CouttreeWhole,2))]; % tree coords
CtreeGnawed = [CouttreeGnawed; ones(1, size(CouttreeGnawed,2))];
CtreeCut= [CouttreeCut; ones(1, size(CouttreeCut,2))];

plot(Cbeaver(1,:),Cbeaver(2,:),'k.');

hold on
plot(CtreeWhole(1,:),CtreeWhole(2,:),'k.');


axis equal

axis([0 2000 0 2000]);

xbcenter = mean(Cbeaver(1,:));
ybcenter = mean(Cbeaver(2,:));

[~, Cbeaver, xbcenter, ybcenter] = translateM(Cbeaver, xbcenter, ybcenter, -700, -min(Cbeaver(2,:)));
[~, Cbeaver, xbcenter, ybcenter] = scaleM(Cbeaver, xbcenter, ybcenter, 0.25, 0.25);



xtcenter = mean(CtreeWhole(1,:));
ytcenter = mean(CtreeWhole(2,:));

[~, CtreeWhole, xtcenter, ytcenter] = translateM(CtreeWhole, xtcenter, ytcenter, 300, -100);
[~, CtreeWhole, xtcenter, ytcenter] = scaleM(CtreeWhole, xtcenter, ytcenter, 0.25, 0.3);

xgcenter = mean(CtreeGnawed(1,:));
ygcenter = mean(CtreeGnawed(2,:));
[~, CtreeGnawed, xgcenter, ygcenter] = translateM(CtreeGnawed, xgcenter, ygcenter, 300, -100);
[~, CtreeGnawed, xgcenter, ygcenter] = scaleM(CtreeGnawed, xgcenter, ygcenter, 0.25, 0.3);


xccenter = mean(CtreeCut(1,:));
yccenter = mean(CtreeCut(2,:));
[~, CtreeCut, xccenter, yccenter] = translateM(CtreeCut, xccenter, yccenter, 300, -100);
[~, CtreeCut, xccenter, yccenter] = scaleM(CtreeCut, xccenter, yccenter, 0.25, 0.3);



function draw_scene(Cbeaver, Ctree)
    clf
    background_img = imread("images\scene1background.jpeg");
    imagesc(-105, -390, flipud(background_img));
    hold on
    set(gca, 'YDir', 'normal');
    plot(Ctree(1,:), Ctree(2,:), 'k.'); hold on
    plot(Cbeaver(1,:), Cbeaver(2,:), 'k.');
    axis equal; axis([0 700 0 650])
    text(10, 630, 'Devaja', 'FontSize', 14);
    drawnow; pause(0.05)
end

draw_scene(Cbeaver, CtreeWhole)
text(350, 600, 'Gathering logs...', 'HorizontalAlignment', 'center', 'FontSize', 16, 'BackgroundColor', 'w', 'EdgeColor', 'k');
pause(2)
% beaver walking

for k = 1:57
    [~, Cbeaver, xbcenter, ybcenter] = translateM(Cbeaver, xbcenter, ybcenter, 10, 0);
    clf
    background_img = imread("images\scene1background.jpeg");
    imagesc(-105, -390, flipud(background_img));
    hold on
    set(gca, 'YDir', 'normal');
    plot(CtreeWhole(1,:), CtreeWhole(2,:), 'k.'); hold on
    plot(Cbeaver(1,:), Cbeaver(2,:), 'k.');
    axis equal; 
    axis([0 700 0 650])
    text(10, 630, 'Devaja', 'FontSize', 14);
    drawnow
    pause(0.05)
end

CtreeStart = CtreeWhole;

% beaver chewing
for k = 1:20



    [~, Cbeaver, xbcenter, ybcenter] = rotateM(Cbeaver, xbcenter, ybcenter, 0.09);
    [~, CtreeWhole, xtcenter, ytcenter] = morphM(CtreeStart, CtreeGnawed, xtcenter, ytcenter, k*5);
    draw_scene(Cbeaver, CtreeWhole)
    

    [~, Cbeaver, xbcenter, ybcenter] = rotateM(Cbeaver, xbcenter, ybcenter, -0.09);
    draw_scene(Cbeaver, CtreeWhole)



       
end


% beaver steps back
for k = 1:3
    [~, Cbeaver, xbcenter, ybcenter] = translateM(Cbeaver, xbcenter, ybcenter, -10, 0);
    clf
    background_img = imread("images\scene1background.jpeg");
    imagesc(-105, -390, flipud(background_img));
    hold on
    set(gca, 'YDir', 'normal');
    plot(CtreeWhole(1,:), CtreeWhole(2,:), 'k.'); hold on
    plot(Cbeaver(1,:), Cbeaver(2,:), 'k.');
    axis equal; 
    axis([0 700 0 650])
    text(10, 630, 'Devaja', 'FontSize', 14);
    drawnow
    pause(0.05)
end


% tree morphs and rotates (aka falls down)
CtreeStart = CtreeWhole;   
for k = 1:20
    [~, Ctemp, ~, ~] = morphM(CtreeStart, CtreeCut, 0, 0, k*5);
    xc = mean(Ctemp(1,:));
    yc = mean(Ctemp(2,:));
    [~, Ctemp, ~, ~] = rotateM(Ctemp, xc, yc, -(pi/2) * k/20);
    [~, Ctemp, ~, ~] = translateM(Ctemp, xc, yc, 5*k, -2.5*k);
    draw_scene(Cbeaver, Ctemp)
end
    CtreeCut=Ctemp;

for k = 1:2
    [~, Cbeaver, xbcenter, ybcenter] = translateM(Cbeaver, xbcenter, ybcenter, 10, 0);
    clf
    background_img = imread("images\scene1background.jpeg");
    imagesc(-105, -390, flipud(background_img));
    hold on
    set(gca, 'YDir', 'normal');
    plot(CtreeCut(1,:), CtreeCut(2,:), 'k.'); hold on
    plot(Cbeaver(1,:), Cbeaver(2,:), 'k.');
    axis equal; 
    axis([0 700 0 650])
    text(10, 630, 'Devaja', 'FontSize', 14);
    drawnow
    pause(0.05)
end

for k = 1:60
    [~, Cbeaver,xbcenter, ybcenter] = translateM(Cbeaver,xbcenter, ybcenter, -20, 0);
    [~, CtreeCut, xccenter, xccenter] = translateM(CtreeCut, xccenter, yccenter, -20, 0);
    draw_scene(Cbeaver, CtreeCut)
end









    




