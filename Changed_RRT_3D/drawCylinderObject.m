function drawCylinderObject(cylinderInfo,pellucidity,colorMatCylinder)

% 画圆柱体障碍物，使用plotcylinder
%  第一个参数是圆柱体的底部圆心坐标值，第二个参数是圆柱体直径，第三个参数是圆柱高度
%  第四个参数是透明度，第五个参数是颜色矩阵

if cylinderInfo.exist

    for k1 = 1:size(cylinderInfo.X,2)
        plotcylinder([cylinderInfo.X(k1) cylinderInfo.Y(k1) cylinderInfo.Z(k1)],cylinderInfo.radius(k1)*2,cylinderInfo.height(k1),pellucidity,colorMatCylinder);
    end

end


end

