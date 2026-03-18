function cylinderFlag = isCylinderCollision(cylinderInfo,nearCoor,newCoor,step)
%ISCYLINDERCOLLISION 圆柱体的碰撞检测，返回1时代表有障碍物
% 将Xnear和Xnew的连线分成100份，并检测是否每个点都在圆柱体内
% 首先考虑当前点是否在圆内，即目标点与圆心的距离是否小于半径
% 然后考虑是否在Z轴上，即是否目标点的z轴坐标在圆柱体上下面之间

cylinderFlag = 0;
calcuDis = @(x,y) sqrt((x(1)-y(1))^2 + (x(2)-y(2))^2);

if cylinderInfo.exist
    for k1 = 1 : size(cylinderInfo.X,2)
        zMin = cylinderInfo.Z(k1);
        zMax = cylinderInfo.Z(k1) + cylinderInfo.height(k1);

        for k2 = 0 : step/100 : step    % 计算每个点的坐标
            deltaX = newCoor(1) - nearCoor(1);
            deltaY = newCoor(2) - nearCoor(2);
            deltaZ = newCoor(3) - nearCoor(3);

            r = sqrt(deltaX^2+deltaY^2+deltaZ^2);
            fai = atan2(deltaY,deltaX);
            theta = acos(deltaZ/r);

            x = k2*sin(theta)*cos(fai);
            y = k2*sin(theta)*sin(fai);
            z = k2*cos(theta);

            checkPoint = [x+nearCoor(1) y+nearCoor(2) z+nearCoor(3)];

            if calcuDis(checkPoint(1:2),[cylinderInfo.X(k1) cylinderInfo.Y(k1)]) < cylinderInfo.radius(k1) && zMin < checkPoint(3) && checkPoint(3) < zMax
                cylinderFlag = 1;
                return;
            end

        end

    end
end

end

