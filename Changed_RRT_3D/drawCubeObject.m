function drawCubeObject(cubeInfo,colorMatCube,pellucidity)

% 绘制长方体障碍物
% 使用plotcube函数，其定义如下
%   * EDGES : 3-elements vector that defines the length of cube edges
%   * ORIGIN: 3-elements vector that defines the start point of the cube
%   * ALPHA : scalar that defines the transparency of the cube faces (from 0
%             to 1)
%   * COLOR : 3-elements vector that defines the faces color of the cube


if cubeInfo.exist
    for k1 = 1:size(cubeInfo.axisX,2)   %用于绘制多个长方体，其中的2代表选取矩阵的列数、

        plotcube([cubeInfo.length(k1) cubeInfo.width(k1) cubeInfo.height(k1)], [cubeInfo.axisX(k1) cubeInfo.axisY(k1) cubeInfo.axisZ(k1)], pellucidity, colorMatCube);
%         plotcube([cubeInfo.length(k1) cubeInfo.width(k1) cubeInfo.height(k1)],[cubeInfo.axisX(k1) cubeInfo.axisY(k1) cubeInfo.axisZ(k1)],pellucidity,colorMatCube);


    end

end


end

