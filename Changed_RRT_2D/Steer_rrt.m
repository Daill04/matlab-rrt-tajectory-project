function X_new=Steer_rrt(x_rand,x_near,Delta)
theta = atan2(x_rand(2)-x_near(2),x_rand(1)-x_near(1));  % direction to extend sample to produce new node
X_new = x_near(1:2) + Delta * [cos(theta)  sin(theta)];