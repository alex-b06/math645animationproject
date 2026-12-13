%scene 2 - beaver building a dam
%Beaver and Tree are the only matrixes being plotted, Tree is transformed
%into the log and then into the dam, but the log and dam variables are only
%to hold their respective images so the tree variable can morph into them.
%The background is not a matrix

function plot_scene(beaver, tree)
    hold off
    river_img = imread("images\part2_river.png");
    imagesc(150, -400, flipud(river_img));
    hold on
    plot(beaver(1,:), beaver(2,:), 'k.');
    plot(tree(1,:), tree(2,:), 'k.');
    set(gca, 'YDir', 'normal');
    axis equal;
    axis([0 700 0 650]);
    text(10, 630, 'Mason', 'FontSize', 14);
end

%build background
river_img = imread("images\part2_river.png");
imagesc(150, -400, flipud(river_img));
hold on

%build beaver
beaver_img = imread("images\beaver.jpeg");
%image to matrix
beaver = Jpeg2pointsConverterNoPause(beaver_img, 100);
beaver = [beaver; ones(1, size(beaver,2))];
%position vector
b_v = [0;0];
%scale and move to init position
[~, beaver, b_v(1), b_v(2)] = scaleM(beaver, b_v(1), b_v(2), 0.25, 0.25);
[~, beaver, b_v(1), b_v(2)] = translateM(beaver, b_v(1), b_v(2), -200, 250);
%all image instantiation follows similar format


%build tree
tree_img = imread("images\treeCut.jpeg");
tree = Jpeg2pointsConverterNoPause(tree_img, 100);
tree = [tree; ones(1, size(tree, 2))];
t_v = [0;0];
%scale, move, and rotate to init position
[~, tree, t_v(1), t_v(2)] = scaleM(tree, t_v(1), t_v(2), 0.25, 0.3);
[~, tree, t_v(1), t_v(2)] = translateM(tree, t_v(1), t_v(2), -100, 400);
[~, tree, t_v(1), t_v(2)] = rotateM(tree, t_v(1), t_v(2), pi/2);

%logs image
%not ever plotted, tree morphs into this
logs_img = imread("images\part2_logs.png");
logs = Jpeg2pointsConverterNoPause(logs_img, 100);
logs = [logs; ones(1, size(logs,2))];
l_v = [0;0];
%scale and move to init position
[~, logs, l_v(1), l_v(2)] = scaleM(logs, l_v(1), t_v(1), 0.25, 0.25);
[~, logs, l_v(1), l_v(2)] = translateM(logs, l_v(1), l_v(2), 50, 460);

%dam image
%not ever plotted, tree morphs into this
dam_img = imread("images/part2_dam.png");
dam = Jpeg2pointsConverterNoPause(dam_img, 100);
dam = [dam; ones(1, size(dam,2))];
d_v = [0,0];
%scale and move to init positio
[~, dam, d_v(1), d_v(2)] = scaleM(dam, d_v(1), d_v(2), 0.25, 0.25);
[~, dam, d_v(1), d_v(2)] = translateM(dam, d_v(1), d_v(2), 250, 0);


plot_scene(beaver, tree);
text(350, 600, 'Building the dam...', 'HorizontalAlignment', 'center', 'FontSize', 16, 'BackgroundColor', 'w', 'EdgeColor', 'k');
pause(2);
%beaver and tree move into screen from the right
for i = 0 : 35
    [~, beaver, b_v(1), b_v(2)] = translateM(beaver, b_v(1), b_v(2), 10, 0);
    if(i < 27)
        [~, tree, t_v(1), t_v(2)] = translateM(tree, t_v(1), t_v(2), 10, 0);
    end
    plot_scene(beaver, tree);
    pause(0.1);
end

% beaver turns around and chews the tree
%turns around
[~, beaver, b_v(1), b_v(2)] = reflectM(beaver, b_v(1), b_v(2));
[~, beaver, b_v(1), b_v(2)] = translateM(beaver, b_v(1), b_v(2), 300, 0);
plot_scene(beaver, tree);
pause(0.25);

%approach tree
for i = 0 : 5
    [~, beaver, b_v(1), b_v(2)] = translateM(beaver, b_v(1), b_v(2), -5, 0);
    plot_scene(beaver, tree);
    pause(0.1);
end

%chomp on tree, make it logs  
for i = 0 : 10
    [~, beaver, b_v(1), b_v(2)] = translateM(beaver, b_v(1), b_v(2), 0, 10);
    plot_scene(beaver, tree);
    pause(0.1);
    [~, beaver, b_v(1), b_v(2)] = translateM(beaver, b_v(1), b_v(2), 0, -10);

    [~, tree, t_v(1), t_v(2)] = morphM(tree, logs, t_v(1), t_v(2), i*10);
    
    plot_scene(beaver, tree);
    pause(0.1);
end

%pull logs to river
for i = 0 : 17
    [~, beaver, b_v(1), b_v(2)] = translateM(beaver, b_v(1), b_v(2), 10, -20);
    [~, tree, t_v(1), t_v(2)] = translateM(tree, t_v(1), t_v(2), 10, -20);
    
    plot_scene(beaver, tree);
    pause(0.1);
end

%beaver runs back and forth across river while log - (tree) morphs into dam
% - (tree). This one is a little more complicated.

for i = 0 : 20
    if i < 10
        [~, beaver, b_v(1), b_v(2)] = shearhorizontalM(beaver, b_v(1), b_v(2), -0.1);
    else
        [~, beaver, b_v(1), b_v(2)] = shearhorizontalM(beaver, b_v(1), b_v(2), 0.1);
    end
    [~, tree, t_v(1), t_v(2)] = morphM(tree, dam, t_v(1), t_v(2), i * 2.5);

    plot_scene(beaver, tree);
    pause(0.2);
end

for i = 0 : 20
    if i < 10
        [~, beaver, b_v(1), b_v(2)] = shearhorizontalM(beaver, b_v(1), b_v(2), -0.1);
    else
        [~, beaver, b_v(1), b_v(2)] = shearhorizontalM(beaver, b_v(1), b_v(2), 0.1);
    end
    [~, tree, t_v(1), t_v(2)] = scaleM(tree, t_v(1), t_v(2), 1.03, 1);

    plot_scene(beaver, tree);
    pause(0.2);
end

%beaver walks off screen
[~, beaver, b_v(1), b_v(2)] = reflectM(beaver, b_v(1), b_v(2));
[~, beaver, b_v(1), b_v(2)] = translateM(beaver, b_v(1), b_v(2), -200, 0);
plot_scene(beaver, tree);
pause(1);

for i = 1 : 15
    [~, beaver, b_v(1), b_v(2)] = translateM(beaver, b_v(1), b_v(2), 20, 0);

    plot_scene(beaver, tree);
    pause(0.2);
end