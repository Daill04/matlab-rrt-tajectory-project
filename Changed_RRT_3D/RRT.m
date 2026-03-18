% % 步长减小和增长
% function Path = RRT(startPoint,axisLWH,axisStart,goalPoint,cubeInfo,cylinderInfo,sphereInfo)
% 
% % RRT 轨迹规划
% 
% %% 变量定义
% iterMax = 5000;     % 最大迭代次数
% iter = 0;       % 当前迭代次数
% 
% step_initial = 10;       % 步长
% step = step_initial;    %初始步长
% w1_min = 0.1;   %最小步长系数
% w1 = 1;     % 步长减小系数
% w2_max = 10;    % 最大步长系数
% w2 = 1;     % 步长增长系数
% 
% count = 1;      % 计数次数
% Thr = 10;       % 阈值，以终点为圆心，阈值为半径的圆，当随机点落到阈值范围内时迭代结束
% 
% 
% calcuDis = @(x,y) sqrt((x(1)-y(1))^2 + (x(2)-y(2))^2 + (x(3)-y(3))^2);
% 
% 
% %% 构建树
% 
% % 构建当前节点的坐标
% T.x(1) = startPoint(1);
% T.y(1) = startPoint(2);
% T.z(1) = startPoint(3);
% T.pre(1) = 0;       % 父节点
% 
% while iter < iterMax
% 
%     iter = iter + 1;
% 
%     %% 在空间中随机采样
%     [randCoor,rand_Flag] = samplePoint(axisLWH,axisStart,goalPoint);
% 
%     %% 寻找树上的最近点
%     [nearCoor,preIndex] = findNearPoint(T,randCoor);
% 
%     %% 按照初始步长生成新的扩展点
%     newCoor = expandPoint(nearCoor,randCoor,step_initial);
%     
%     %% 动态步长设置
%     if rand_Flag == 0   % 目标点为随机生成
%         while w1 > w1_min
%             sphereFlag = isSphereCollision(sphereInfo,nearCoor,newCoor,step);   % 进行碰撞检测
%             if sphereFlag == 0  % 如果没有障碍物就退出循环
%                 objectFlag = 0;
%                 break
%             else    % 如果有障碍物就减小步长再次尝试
%                 w1 = w1 / 2;
%                 if w1<=w1_min   % 当w1为最小值后，
%                     w1 = 1;
%                     objectFlag = 1;
%                     break
%                 end
%                 step = step_initial * w1;
%             end
%         end
% 
%     elseif rand_Flag == 1 % 目标点为终点
% 
%         sphereFlag = isSphereCollision(sphereInfo,nearCoor,newCoor,step);   % 进行碰撞检测判断是步长增长还是步长减短
% 
%         if sphereFlag == 0  % 没有发生碰撞则进行步长增长
%             while w2 < w2_max
%                 sphereFlag = isSphereCollision(sphereInfo,nearCoor,newCoor,step);   % 进行碰撞检测
%                 if sphereFlag == 0  % 没有碰撞就增长步长
%                     w2 = w2 * 2;
%                     if w2 >= w2_max
%                         w2 = w2 / 2;
%                         objectFlag = 0;
%                         break;
%                     end
%                     step = step_initial * w2;
%                     objectFlag = 0;
%                 else  % 有碰撞就返回上一次的w2值
%                     w2 = w2 / 2;
%                     step = step_initial * w2;
%                     objectFlag = 0;
%                     break;
%                 end
% 
%             end
%         else  % 发生了碰撞就进行步长减小
%             while w1 > w1_min
%                 sphereFlag = isSphereCollision(sphereInfo,nearCoor,newCoor,step);   % 进行碰撞检测
%                 if sphereFlag == 0  % 如果没有障碍物就退出循环
%                     objectFlag = 0;
%                     break;
%                 else    % 如果有障碍物就减小步长再次尝试
%                     w1 = w1 / 2;
%                     if w1<=w1_min   % 当w1为最小值后，
%                         w1 = 1;
%                         objectFlag = 1;
%                         break;
%                     end
%                     step = step_initial * w1;
%                 end
%             end
%         end
%     else
%         disp("--- error ---");
%         break;
% 
%     end
% 
% 
% 
%     if objectFlag     % 如果有一个的标志位为1，则代表有障碍物，此时就结束此次循环
% %         objectFlag = 0;
%         continue  % 退出当前的迭代，即放弃这个节点
%     end
% 
%     %% 扩展带有最佳步长的新节点
%     newCoor = expandPoint(nearCoor,randCoor,step);
% 
%     %% 将新点插入树中
%     count = count + 1;
%     T.x(count) = newCoor(1);
%     T.y(count) = newCoor(2);
%     T.z(count) = newCoor(3);
%     T.pre(count) = preIndex;    % 插入父节点
%     line([nearCoor(1) newCoor(1)],[nearCoor(2) newCoor(2)],[nearCoor(3) newCoor(3)],'LineWidth',1);   % 绘制nearCoor和newCoor之间的连线，每一个点
% %     pause(0.01);    % 可以用来绘制动图
% 
%     if calcuDis(newCoor,goalPoint) < Thr    % 如果新点到阈值范围内，说明到达了终点，此时退出迭代
%         iter
%         break
%     end
% 
% 
% end
% 
% % 到达最大迭代次数后自动退出
% if iter == iterMax
%     Path = [];
%     disp('路径规划失败');
%     return;
% end
% 
% %% 寻找路径
% % 从终点往回寻找，通过父节点，将终点到起点的路径存储起来
% index = T.pre(end);     % 表示父节点的坐标
% count = 1;      % 计数
% 
% while T.pre(index) ~= 0     % 起点的父节点为0，当迭代到父节点时就退出，此处迭代得到的path不包括起点和终点
%     % 将父节点的坐标储存起来
%     Path(count,1) = T.x(index);
%     Path(count,2) = T.y(index);
%     Path(count,3) = T.z(index);
%     index = T.pre(index);       % 得到该父节点的父节点，为后续迭代做准备
%     count = count + 1;
% end
% 
% % 由于生成的Path是由后往前的，所以需要把初始点的坐标手动添加到最后一行
% Path(count,1) = startPoint(1);
% Path(count,2) = startPoint(2);
% Path(count,3) = startPoint(3);
% 
% % 把Path颠倒一下
% Path = flipud(Path);
% 
% % 手动加入终点
% count = count + 1;
% Path(count,1) = goalPoint(1);
% Path(count,2) = goalPoint(2);
% Path(count,3) = goalPoint(3);
% 
% 
% end




























% 只有步长减小的程序
% function Path = RRT(startPoint,axisLWH,axisStart,goalPoint,cubeInfo,cylinderInfo,sphereInfo)
% 
% % RRT 轨迹规划
% 
% %% 变量定义
% iterMax = 5000;     % 最大迭代次数
% iter = 0;       % 当前迭代次数
% 
% step_initial = 30;       % 步长
% step = step_initial;    %初始步长
% w1_min = 0.1;   %最小步长
% w1 = 1;     % 步长减小系数
% 
% count = 1;      % 计数次数
% Thr = 10;       % 阈值，以终点为圆心，阈值为半径的圆，当随机点落到阈值范围内时迭代结束
% calcuDis = @(x,y) sqrt((x(1)-y(1))^2 + (x(2)-y(2))^2 + (x(3)-y(3))^2);
% 
% 
% % 构建树
% 
% % 构建当前节点的坐标
% T.x(1) = startPoint(1);
% T.y(1) = startPoint(2);
% T.z(1) = startPoint(3);
% T.pre(1) = 0;       % 父节点
% 
% while iter < iterMax
% 
%     iter = iter + 1;
% 
%     %% 在空间中随机采样
%     randCoor = samplePoint(axisLWH,axisStart,goalPoint);
% 
%     %% 寻找树上的最近点
%     [nearCoor,preIndex] = findNearPoint(T,randCoor);
% 
%     %% 按照初始步长生成新的扩展点
%     newCoor = expandPoint(nearCoor,randCoor,step_initial);
%     
%     %% 动态步长设置
%     while w1 > w1_min
%         sphereFlag = isSphereCollision(sphereInfo,nearCoor,newCoor,step);   % 进行碰撞检测
% 
%         if sphereFlag == 0  % 如果没有障碍物就退出循环
%             objectFlag = 0;
%             break
%         else    % 如果有障碍物就减小步长再次尝试
%             w1 = w1 / 2;
%             if w1<=w1_min
%                 w1 = 1;
%                 objectFlag = 1;
%                 break
%             end
%             step = step_initial * w1;
%         end
% 
%     end
% 
% 
%     if objectFlag     % 如果有一个的标志位为1，则代表有障碍物，此时就结束此次循环
% %         objectFlag = 0;
%         continue  % 退出当前的迭代，即放弃这个节点
%     end
% 
%     %% 扩展带有最佳步长的新节点
%     newCoor = expandPoint(nearCoor,randCoor,step);
% 
%     %% 将新点插入树中
%     count = count + 1;
%     T.x(count) = newCoor(1);
%     T.y(count) = newCoor(2);
%     T.z(count) = newCoor(3);
%     T.pre(count) = preIndex;    % 插入父节点
%     line([nearCoor(1) newCoor(1)],[nearCoor(2) newCoor(2)],[nearCoor(3) newCoor(3)],'LineWidth',1);   % 绘制nearCoor和newCoor之间的连线，每一个点
% %     pause(0.01);    % 可以用来绘制动图
% 
%     if calcuDis(newCoor,goalPoint) < Thr    % 如果新点到阈值范围内，说明到达了终点，此时退出迭代
%         break
%     end
% 
% 
% end
% 
% % 到达最大迭代次数后自动退出
% if iter == iterMax
%     Path = [];
%     disp('路径规划失败');
%     return;
% end
% 
% %% 寻找路径
% % 从终点往回寻找，通过父节点，将终点到起点的路径存储起来
% index = T.pre(end);     % 表示父节点的坐标
% count = 1;      % 计数
% 
% while T.pre(index) ~= 0     % 起点的父节点为0，当迭代到父节点时就退出，此处迭代得到的path不包括起点和终点
%     % 将父节点的坐标储存起来
%     Path(count,1) = T.x(index);
%     Path(count,2) = T.y(index);
%     Path(count,3) = T.z(index);
%     index = T.pre(index);       % 得到该父节点的父节点，为后续迭代做准备
%     count = count + 1;
% end
% 
% % 由于生成的Path是由后往前的，所以需要把初始点的坐标手动添加到最后一行
% Path(count,1) = startPoint(1);
% Path(count,2) = startPoint(2);
% Path(count,3) = startPoint(3);
% 
% % 把Path颠倒一下
% Path = flipud(Path);
% 
% % 手动加入终点
% count = count + 1;
% Path(count,1) = goalPoint(1);
% Path(count,2) = goalPoint(2);
% Path(count,3) = goalPoint(3);
% 
% 
% % index = T.pre(end);
% % count = 1;
% % 
% % while T.pre(index)~=0
% %     Path(count,1) = T.x(index);
% %     Path(count,2) = T.y(index);
% %     Path(count,3) = T.z(index);
% %     index = T.pre(index);
% %     count = count+1;
% % end
% % 
% % %将初始点添加到Path中
% % Path(count,1) = startPoint(1);
% % Path(count,2) = startPoint(2);
% % Path(count,3) = startPoint(3);
% % 
% % %将目标点添加到Path中
% % Path = flipud(Path);
% % count = count+1;
% % Path(count,1) = goalPoint(1);
% % Path(count,2) = goalPoint(2);
% % Path(count,3) = goalPoint(3);
% 
% 
% end
































































% 无动态步长
function Path = RRT(startPoint,axisLWH,axisStart,goalPoint,cubeInfo,cylinderInfo,sphereInfo)

% RRT 轨迹规划

%% 变量定义
iterMax = 50000;     % 最大迭代次数
iter = 0;       % 当前迭代次数
step = 10;       % 步长
count = 1;      % 计数次数
Thr = 10;       % 阈值，以终点为圆心，阈值为半径的圆，当随机点落到阈值范围内时迭代结束
calcuDis = @(x,y) sqrt((x(1)-y(1))^2 + (x(2)-y(2))^2 + (x(3)-y(3))^2);


% 构建树

% 构建当前节点的坐标
T.x(1) = startPoint(1);
T.y(1) = startPoint(2);
T.z(1) = startPoint(3);
T.pre(1) = 0;       % 父节点

while iter < iterMax

    iter = iter + 1;

    %% 在空间中随机采样
    randCoor = samplePoint(axisLWH,axisStart,goalPoint);

    %% 寻找树上的最近点
    [nearCoor,preIndex] = findNearPoint(T,randCoor);

    %% 按照指定步长生成新的扩展点
    newCoor = expandPoint(nearCoor,randCoor,step);
    
    %% 碰撞检测
    cubeFlag = isCubeCollision(cubeInfo,nearCoor,newCoor,step);     % 长方体的碰撞检测
    cylinderFlag = isCylinderCollision(cylinderInfo,nearCoor,newCoor,step);     % 圆柱体的碰撞检测
    sphereFlag = isSphereCollision(sphereInfo,nearCoor,newCoor,step);       % 球体的碰撞检测

    if cubeFlag || cylinderFlag || sphereFlag     % 如果有一个的标志位为1，则代表有障碍物，此时就结束此次循环
        continue
    end

    %% 将新点插入树中
    count = count + 1;
    T.x(count) = newCoor(1);
    T.y(count) = newCoor(2);
    T.z(count) = newCoor(3);
    T.pre(count) = preIndex;    % 插入父节点
    line([nearCoor(1) newCoor(1)],[nearCoor(2) newCoor(2)],[nearCoor(3) newCoor(3)],'LineWidth',1);   % 绘制nearCoor和newCoor之间的连线，每一个点
%     pause(0.01);    % 可以用来绘制动图

    if calcuDis(newCoor,goalPoint) < Thr    % 如果新点到阈值范围内，说明到达了终点，此时退出迭代
        iter
        break
    end


end

% 到达最大迭代次数后自动退出
if iter == iterMax
    Path = [];
    disp('路径规划失败');
    return;
end

%% 寻找路径
% 从终点往回寻找，通过父节点，将终点到起点的路径存储起来
index = T.pre(end);     % 表示父节点的坐标
count = 1;      % 计数

while T.pre(index) ~= 0     % 起点的父节点为0，当迭代到父节点时就退出，此处迭代得到的path不包括起点和终点
    % 将父节点的坐标储存起来
    Path(count,1) = T.x(index);
    Path(count,2) = T.y(index);
    Path(count,3) = T.z(index);
    index = T.pre(index);       % 得到该父节点的父节点，为后续迭代做准备
    count = count + 1;
end

% 由于生成的Path是由后往前的，所以需要把初始点的坐标手动添加到最后一行
Path(count,1) = startPoint(1);
Path(count,2) = startPoint(2);
Path(count,3) = startPoint(3);

% 把Path颠倒一下
Path = flipud(Path);

% 手动加入终点
count = count + 1;
Path(count,1) = goalPoint(1);
Path(count,2) = goalPoint(2);
Path(count,3) = goalPoint(3);


% index = T.pre(end);
% count = 1;
% 
% while T.pre(index)~=0
%     Path(count,1) = T.x(index);
%     Path(count,2) = T.y(index);
%     Path(count,3) = T.z(index);
%     index = T.pre(index);
%     count = count+1;
% end
% 
% %将初始点添加到Path中
% Path(count,1) = startPoint(1);
% Path(count,2) = startPoint(2);
% Path(count,3) = startPoint(3);
% 
% %将目标点添加到Path中
% Path = flipud(Path);
% count = count+1;
% Path(count,1) = goalPoint(1);
% Path(count,2) = goalPoint(2);
% Path(count,3) = goalPoint(3);


end


