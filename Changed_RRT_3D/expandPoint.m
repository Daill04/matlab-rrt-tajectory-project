function newCoor = expandPoint(nearCoor,randCoor,step)

%EXPANDPOINT 扩展新的节点

deltaX = randCoor(1) - nearCoor(1);
deltaY = randCoor(2) - nearCoor(2);
deltaZ = randCoor(3) - nearCoor(3);

r = sqrt(deltaX^2 + deltaY^2 + deltaZ^2);
fai = atan2(deltaY,deltaX);
theta = acos(deltaZ/r);

x = step*sin(theta)*cos(fai);
y = step*sin(theta)*sin(fai);
z = step*cos(theta);

newCoor = [x+nearCoor(1),y+nearCoor(2),z+nearCoor(3)];

end





% 
% function newCoor = expandPoint(nearCoor, randCoor, step)
% % EXPANDPOINT 沿nearCoor到randCoor方向扩展指定步长
% 
% % 计算方向向量和实际距离
% direction = randCoor - nearCoor;
% distance = norm(direction);
% 
% % 处理零向量情况
% if distance == 0
%     newCoor = nearCoor;
%     return;
% end
% 
% % 限制步长不超过实际距离
% step_actual = min(step, distance);
% 
% % 沿单位方向扩展
% newCoor = nearCoor + (direction / distance) * step_actual;
% end