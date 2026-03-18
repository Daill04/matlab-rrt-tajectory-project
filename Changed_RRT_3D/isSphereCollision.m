% function [sphereFlag,w1] = isSphereCollision(sphereInfo,nearCoor,newCoor,step,w1)
% ISSPHERECOLLISION 球形障碍物的碰撞检测
% 
% sphereFlag = 0;
% calcuDis = @(x,y) sqrt((x(1)-y(1))^2 + (x(2)-y(2))^2 + (x(3)-y(3))^2);
% 
% if sphereInfo.exist
%     for k1 = 1 : size(sphereInfo.centerX,2)     % 检测不同的障碍物
%         deltaX = newCoor(1) - nearCoor(1);
%         deltaY = newCoor(2) - nearCoor(2);
%         deltaZ = newCoor(3) - nearCoor(3);
% 
%         r = sqrt(deltaX^2+deltaY^2+deltaZ^2);
%         fai = atan2(deltaY,deltaX);
%         theta = acos(deltaZ/r);
% 
%         for k2 = 0 : step/100 :step
%             x = k2*sin(theta)*cos(fai);
%             y = k2*sin(theta)*sin(fai);
%             z = k2*cos(theta);
% 
%             checkPoint = [x+nearCoor(1) y+nearCoor(2) z+nearCoor(3)];
% 
%             if(calcuDis(checkPoint,[sphereInfo.centerX(k1) sphereInfo.centerY(k1) sphereInfo.centerZ(k1)]) < sphereInfo.radius(k1))
%                 sphereFlag = 1;
%                 w1 = w1 / 2;
%                 step = step * w1;
%                 return;
%             end 
% 
%         end
% 
% 
% 
% 
% 
% 
%     end
% 
% end
% 
% end
% 
% 
% 
% 















function sphereFlag = isSphereCollision(sphereInfo,nearCoor,newCoor,step)
%ISSPHERECOLLISION 球形障碍物的碰撞检测

sphereFlag = 0;
calcuDis = @(x,y) sqrt((x(1)-y(1))^2 + (x(2)-y(2))^2 + (x(3)-y(3))^2);

if sphereInfo.exist
    for k1 = 1 : size(sphereInfo.centerX,2)
        deltaX = newCoor(1) - nearCoor(1);
        deltaY = newCoor(2) - nearCoor(2);
        deltaZ = newCoor(3) - nearCoor(3);

        r = sqrt(deltaX^2+deltaY^2+deltaZ^2);
        fai = atan2(deltaY,deltaX);
        theta = acos(deltaZ/r);

        for k2 = 0 : step/100 :step
            x = k2*sin(theta)*cos(fai);
            y = k2*sin(theta)*sin(fai);
            z = k2*cos(theta);

            checkPoint = [x+nearCoor(1) y+nearCoor(2) z+nearCoor(3)];

            if(calcuDis(checkPoint,[sphereInfo.centerX(k1) sphereInfo.centerY(k1) sphereInfo.centerZ(k1)]) < sphereInfo.radius(k1)+5)
                sphereFlag = 1;
                return;
            end 

        end

    end

end

end

