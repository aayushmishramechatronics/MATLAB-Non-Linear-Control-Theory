% phase portraits for xdot = A x , A = [a 0; 0 b]
% and eigenvalues, determinant and trace of A

M  = [-1 -1; 2 2; 1 -2; 2 0];
Values = {'a=-1, b=-1','a=2, b=2','a=1, b=-2','a=2, b=0'};
Coordinates = [-2 -1 1 2];
figure;
fprintf('Eigenvalues, Determinant and Trace of A\n');

for k = 1:4
    a = M(k,1);
    b = M(k,2);
    A = [a 0; 0 b];

    eigA = eig(A);
    detA = det(A);
    trA  = trace(A);

    if eigA(1)*eigA(2) < 0
        type = 'Saddle Point';
    elseif eigA(1) < 0 && eigA(2) < 0
        type = 'Stable Node';
    elseif eigA(1) > 0 && eigA(2) > 0
        type = 'Unstable Node';
    else
        type = 'Non-Hyperbolic';
    end

    fprintf('for %s : eigenvalue = [%g  %g], determinant = %g, trace = %g : %s\n', ...
        Values{k}, eigA(1), eigA(2), detA, trA, type);

    subplot(2,2,k); hold on; box on; axis equal;
    xlim([-3 3]); ylim([-3 3]);
    title({Values{k}, type});
    xlabel('x1'); ylabel('x2');

    for x0 = Coordinates
        for y0 = Coordinates
            [~,x] = ode45(@(t,x) A*x, [-6 6], [x0; y0]);
            plot(x(:,1), x(:,2), 'k');
        end
    end

    plot([-3 3],[0 0],'--k');
    plot([0 0],[-3 3],'--k');
    hold off;
end
