% phase portraits for xdot = A x , A = [a jb; jb a]

M = [ 2  1; -2  1; 0  2; 2  0 ];
Values = {'a=2, b=1','a=-2, b=1','a=0, b=2','a=2, b=0'};
Coordinates = [-2 -1 1 2];
figure;
fprintf('Eigenvalues, Determinant and Trace of A\n');

for k = 1:4
    a = M(k,1);
    b = M(k,2);
    A = [a 1i*b; 1i*b a];

    % eigenvalues, determinant, trace
    eigA = eig(A);
    detA = det(A);
    trA = trace(A);

    % phase portrait type
    if real(eigA(1)) > 0 && imag(eigA(1)) ~= 0
        type = 'Unstable Spiral';
    elseif real(eigA(1)) < 0 && imag(eigA(1)) ~= 0
        type = 'Stable Spiral';
    elseif real(eigA(1)) == 0 && imag(eigA(1)) ~= 0
        type = 'Center';
    else
        type = 'Node';
    end

    fprintf('for %s : eigenvalue = [%g%+gj  %g%+gj], determinant = %g, trace = %g : %s\n', ...
        Values{k}, real(eigA(1)), imag(eigA(1)), ...
        real(eigA(2)), imag(eigA(2)), detA, trA, type);

    % phase portrait
    subplot(2,2,k); hold on; box on; axis equal;
    xlim([-3 3]); ylim([-3 3]);
    title({Values{k}, type});
    xlabel('x_1'); ylabel('x_2');

    for x0 = Coordinates
        for y0 = Coordinates
            [~,x] = ode45(@(t,x) real(A*x), [-6 6], [x0; y0]);
            plot(x(:,1), x(:,2), 'k');
        end
    end

    plot([-3 3],[0 0],'--k');
    plot([0 0],[-3 3],'--k');
    hold off;
end
