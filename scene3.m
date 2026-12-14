%scene 3 - Alex Blasbalg
%two different beavers come and plant explosives on the dam
%the explosive blows up
%the pieces go everywhere and the dam is gone

%import all sprites and variables
%two beavers, dam, explosives, explosion, sticks, spark
background = imread("images\part2_river.png"); %load background image into matrix
current_sprites = {};

%import beavers with hat, convert to matrices
evil_beaver_img = imread("images\part3_evilbeaver.jpg");
evil_beaver1 = Jpeg2pointsConverterNoPause(evil_beaver_img, 100);
evil_beaver1 = [evil_beaver1; ones(1, size(evil_beaver1,2))];
evil_beaver2 = evil_beaver1; %same image
%scale beavers with hat and move to initial position
[~, evil_beaver1, b1_v(1), b1_v(2)] = scaleM(evil_beaver1, mean(evil_beaver1(1,:)), mean(evil_beaver1(2,:)), 0.25, 0.25);
[~, evil_beaver2, b2_v(1), b2_v(2)] = scaleM(evil_beaver2, mean(evil_beaver2(1,:)), mean(evil_beaver2(2,:)), 0.25, 0.25);
[~, evil_beaver1, b1_v(1), b1_v(2)] = translateM(evil_beaver1, b1_v(1), b1_v(2), -100 - b1_v(1), 520 - b1_v(2));
[~, evil_beaver2, b2_v(1), b2_v(2)] = translateM(evil_beaver2, b2_v(1), b2_v(2), -100 - b2_v(1), 150 - b2_v(2));

%import dynamite, convert to matrix
dynamite_img = imread("images\part3_dynamite.jpg");
dynamite = Jpeg2pointsConverterNoPause(dynamite_img, 100);
dynamite = [dynamite; ones(1, size(dynamite,2))];
%scale dynamite and move to initial position
[~, dynamite, d_v(1), d_v(2)] = scaleM(dynamite, mean(dynamite(1,:)), mean(dynamite(2,:)), 0.2, 0.2);
[~, dynamite, d_v(1), d_v(2)] = translateM(dynamite, d_v(1), d_v(2), -10 - d_v(1), 183 - d_v(2));

%import explosion, convert to matrix
explosion_img = imread("images\part3_explosion.jpg");
explosion = Jpeg2pointsConverterNoPause(explosion_img, 100);
explosion = [explosion; ones(1, size(explosion,2))];
%scale explosion and move to initial position
[~, explosion, e_v(1), e_v(2)] = scaleM(explosion, mean(explosion(1,:)), mean(explosion(2,:)), 0.5, 0.5);
[~, explosion, e_v(1), e_v(2)] = translateM(explosion, e_v(1), e_v(2), 300 - e_v(1), 100 - e_v(2));

%import dam, convert to matrix
dam_img = imread("images\part2_dam.png");
dam = Jpeg2pointsConverterNoPause(dam_img, 100);
dam = [dam; ones(1, size(dam,2))];
%scale dam and move to initial position
dam_v = [0,0];
[~, dam, dam_v(1), dam_v(2)] = scaleM(dam, dam_v(1), dam_v(2), 0.25, 0.25);
[~, dam, dam_v(1), dam_v(2)] = translateM(dam, dam_v(1), dam_v(2), 250, 0);
[~, dam, dam_v(1), dam_v(2)] = scaleM(dam, 350, 40, 1.03^21, 1);

%plot the empty scene continuing from scene 2 (river, dam)
current_sprites = {dam};
plot_scene(background, current_sprites);
text(350, 600, 'and then the evil beavers came...', 'HorizontalAlignment', 'center', 'FontSize', 16, 'BackgroundColor', 'w', 'EdgeColor', 'k');
pause(2);

%two beavers with explosives enter from the left
for i = 1 : 25
    [~, evil_beaver1, b1_v(1), b1_v(2)] = translateM(evil_beaver1, b1_v(1), b1_v(2), 9, -10);
    [~, evil_beaver2, b2_v(1), b2_v(2)] = translateM(evil_beaver2, b2_v(1), b2_v(2), 12, 0);
    [~, dynamite, d_v(1), d_v(2)] = translateM(dynamite, d_v(1), d_v(2), 12, 0);

    current_sprites = {dam, evil_beaver1, evil_beaver2, dynamite};
    plot_scene(background, current_sprites);
    pause(0.1);
end

%beavers go to dam and plant exposives
for i = 1 : 4
    [~, evil_beaver2, b2_v(1), b2_v(2)] = rotateM(evil_beaver2, b2_v(1), b2_v(2), -pi/12);
    [~, dynamite, d_v(1), d_v(2)] = translateM(dynamite, d_v(1), d_v(2), 0, -5);

    current_sprites = {dam, evil_beaver1, evil_beaver2, dynamite};
    plot_scene(background, current_sprites);
    pause(0.2);

    [~, evil_beaver2, b2_v(1), b2_v(2)] = rotateM(evil_beaver2, b2_v(1), b2_v(2), pi/12);

    current_sprites = {dam, evil_beaver1, evil_beaver2, dynamite};
    plot_scene(background, current_sprites);
    pause(0.2);
end

%beavers reflect, walk away while dynamite pulses
[~, evil_beaver1, b1_v(1), b1_v(2)] = reflectM(evil_beaver1, b1_v(1), b1_v(2));
[~, evil_beaver2, b2_v(1), b2_v(2)] = reflectM(evil_beaver2, b2_v(1), b2_v(2));
current_sprites = {dam, evil_beaver1, evil_beaver2, dynamite};
plot_scene(background, current_sprites);
pause(0.5);

for i = 1 : 24
    [~, evil_beaver1, b1_v(1), b1_v(2)] = translateM(evil_beaver1, b1_v(1), b1_v(2), -10, 10);
    [~, evil_beaver2, b2_v(1), b2_v(2)] = translateM(evil_beaver2, b2_v(1), b2_v(2), -13, 0);
    if mod(i, 2) == 1
        [~, dynamite, d_v(1), d_v(2)] = scaleM(dynamite, d_v(1), d_v(2), 1.25, 1.25);
    else
        [~, dynamite, d_v(1), d_v(2)] = scaleM(dynamite, d_v(1), d_v(2), 1/1.25, 1/1.25);
    end

    current_sprites = {dam, evil_beaver1, evil_beaver2, dynamite};
    plot_scene(background, current_sprites);
    pause(0.15);
end

%explosives morph into explosion, then down into one point
for i = 0 : 10
    [~, dynamite, d_v(1), d_v(2)] = morphM(dynamite, explosion, d_v(1), d_v(2), i*10);

    if i < 3
        current_sprites = {dam, dynamite}; %dam disappears after 3 loops
    else
        current_sprites = {dynamite};
    end
    plot_scene(background, current_sprites);
    pause(0.06);
end
pause(1);

point = [e_v(1); e_v(2); 1]; %define a single point at center of explosion
for i = 0 : 10 %morph down to single point
    [~, dynamite, d_v(1), d_v(2)] = morphM(dynamite, point, d_v(1), d_v(2), i*10);

    current_sprites = {dynamite};
    plot_scene(background, current_sprites);
    pause(0.2);
end
pause(0.5);

current_sprites = {};
plot_scene(background, current_sprites);
pause(1);

%functions definitions
function plot_scene(background, sprites) %plots the scene and all sprites
    hold off
    imagesc(150, -400, flipud(background)); %draw on background
    hold on
    for i = 1:numel(sprites) %for every sprite
        plot(sprites{i}(1,:), sprites{i}(2,:), 'k.'); %plot sprites
    end
    set(gca, 'YDir', 'normal'); %fix axes
    axis equal
    axis([0 700 0 650]); %fix axes
    text(10, 630, 'Alex', 'FontSize', 14);
end