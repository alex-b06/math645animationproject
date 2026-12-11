function [exitflag, MatrixOut, x_final, y_final] = morphM(MatrixIn, MatrixMorph, x_init, y_init, percent)
    %percent 0 = MatrixIn, 100 = MatrixMorph
    n = max(size(MatrixIn,2), size(MatrixMorph,2));
    B = MatrixIn(:,    round(linspace(1, size(MatrixIn,2), n)));
    A = MatrixMorph(:, round(linspace(1, size(MatrixMorph,2), n)));

    k = percent / 100;
    MatrixOut = (1-k)*B + k*A;

    x_final = x_init;
    y_final = y_init;
    exitflag = 0;
end