function [nearCoor,preIndex] = findNearPoint(T,randCoor)

%FINDNEARPOINT 找到离随机点最近的点

tempDis = inf;

% 定义了一个匿名函数，用于计算空间中两个点x和y的距离
calcuDis = @(x,y) sqrt((x(1)-y(1))^2 + (x(2)-y(2))^2 + (x(3)-y(3))^2);


for k1 = 1:size(T.x,2)      % 此处取树中的节点数目
    dis = calcuDis([T.x(k1) T.y(k1) T.z(k1)],randCoor);
    if tempDis > dis
        tempDis = dis;
        index = k1;
    end

end

nearCoor = [T.x(index) T.y(index) T.z(index)];
preIndex = index;       % 输出父节点的索引


end

