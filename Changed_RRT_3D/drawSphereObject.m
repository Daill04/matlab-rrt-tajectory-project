function drawSphereObject(sphereInfo,colorMatSphere,pellucidity)

% 画圆形障碍物

if sphereInfo.exist
    for k1 = 1:size(sphereInfo.centerX,2)
        xCoor = sphereInfo.centerX(k1);
        yCoor = sphereInfo.centerY(k1);
        zCoor = sphereInfo.centerZ(k1);
        radius = sphereInfo.radius(k1);

%         [x,y,z] = sphere;
%         mesh(x*radius+xCoor,y*radius+yCoor,z*radius+zCoor);
        [x,y,z] = sphere(50);   %  返回半径等于 1 且包含 n×n 个面的球面的 x、y 和 z 坐标。该函数以三个 (n+1)×(n+1) 矩阵形式返回 x、y 和 z 坐标，n越大球面越光滑
        mesh(x*radius+xCoor,y*radius+yCoor,z*radius+zCoor,'FaceColor',colorMatSphere,'EdgeColor','none','FaceAlpha',pellucidity);   % 曲面绘图


    end

end


end


% 
% function drawSphereObject(sphereInfo,colorMatSphere,pellucidity)
%  
% if sphereInfo.exist
%     for k1 = 1:size(sphereInfo.centerX,2)
%         xCoor = sphereInfo.centerX(k1);
%         yCoor = sphereInfo.centerY(k1);
%         zCoor = sphereInfo.centerZ(k1);
%         radius = sphereInfo.radius(k1);
%         
%         [x,y,z] = sphere(50);
%         mesh(x*radius+xCoor,y*radius+yCoor,z*radius+zCoor,'FaceColor',colorMatSphere,'EdgeColor','none','FaceAlpha',pellucidity);
%         
%         
%     end 
%     
% end
%  
% end