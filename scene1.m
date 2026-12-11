% beaver chopping down tree, and then walking to the left
addpath('ABpart1code\');
clear


beaver = imread('images/beaver.jpeg'); % load beaver
Coutbeaver = Jpeg2pointsConverterNoPause(beaver,250); % holds points



tree = imread('images/treeWhole.jpeg'); % load tree
Couttree = Jpeg2pointsConverterNoPause(tree,250); % holds points
close all
 
Cbeaver = [Coutbeaver; ones(1, size(Coutbeaver,2))]; % beaver coords
Ctree   = [Couttree;   ones(1, size(Couttree,2))]; % tree coords


figure
plot(Cbeaver(1,:),Cbeaver(2,:),'k.');

hold on
plot(Ctree(1,:),Ctree(2,:),'k.');


axis equal

axis([0 2000 0 2000]);

xbcenter = mean(Cbeaver(1,:));
ybcenter = mean(Cbeaver(2,:));

[~, Cbeaver, xbcenter, ybcenter] = translateM(Cbeaver, xbcenter, ybcenter, -min(Cbeaver(1,:)), -min(Cbeaver(2,:)));



xtcenter = mean(Ctree(1,:));
ytcenter = mean(Ctree(2,:));

[~, Ctree, xtcenter, ytcenter] = translateM(Ctree, ctcenter, ytcenter, -min(Ctree(1,:)), -min(Ctree(2,:)));

% beaver walking
for k = 1:20
    [~, Cbeaver, xbcenter, ybcenter] = translateM(Cbeaver, xbcenter, ybcenter, 10, 0);
    clf
    plot(Ctree(1,:), Ctree(2,:), 'k.'); hold on
    plot(Cbeaver(1,:), Cbeaver(2,:), 'k.');
    axis equal; axis([0 2000 0 2000]);
    drawnow
    pause(0.05)
end