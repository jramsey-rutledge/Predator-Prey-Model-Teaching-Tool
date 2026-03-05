function [t, x, y] = predator_prey_model(x0, y0, a, b, c, d, dt, T)

% x = prey population
% y = predator population

N = floor(T/dt);

t = zeros(1,N);
x = zeros(1,N);
y = zeros(1,N);

x(1) = x0;
y(1) = y0;

for i = 1:N-1
    
    t(i+1) = t(i) + dt;
    
    dx = a*x(i) - b*x(i)*y(i);
    dy = -c*y(i) + d*x(i)*y(i);
    
    x(i+1) = x(i) + dt*dx;
    y(i+1) = y(i) + dt*dy;
    
end

end