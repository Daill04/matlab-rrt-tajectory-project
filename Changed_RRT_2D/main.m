% %% 清空变量
% clear;
% clc
% 
% %% 用户可定义参数
% 
% road_len = 100;      %道路长度
% left_down = [1.25,0];%左下角起始点
% radius = 5;   %障碍物半径
% car_wid = 2.5;  %车宽
% po = radius+car_wid/2;%障碍影响距离，安全阈值
% road_wid = 100-car_wid;%道路宽度
% 
% 
% left_up = [left_down(1),left_down(2)+road_len];%左上角起始点
% right_up = [left_down(1)+road_wid,left_down(2)+road_len];  %右上角起始点
% right_down = [left_down(1)+road_wid,left_down(2)];  %右下角起点
% 
% % x_I=left_down(1); y_I=left_down(2);           % 设置初始点
% % x_G=right_up(1); y_G=right_up(2);             % 设置目标点
% 
% x_G=100; y_G=100;           %  设置目标点
% x_I=0; y_I=0;             % 设置初始点
% 
% 
% goal(1)=x_G;
% goal(2)=y_G;
% 
% obj_mat = [ 10  50  30  40 ;
%            40 50 30 50  ];     %障碍物的坐标
% 
% 
% %% rrt
% 
% Thr=5;                 %设置目标点阈值 当到这个范围内时则认为已到达目标点
% Delta= 3;              % 设置扩展步长，扩展结点允许的最大距离
% iter_max = 5000;
% iter_flag = 1;
% while iter_flag
%     %% 建树初始化
%     T.v(1).x = x_I;         % T是我们要做的树，v是节点，这里先把起始点加入到T里面来
%     T.v(1).y = y_I;
%     T.v(1).xPrev = x_I;     % 起始节点的父节点仍然是其本身
%     T.v(1).yPrev = y_I;
%     T.v(1).dist=0;          %从父节点到该节点的距离，这里可取欧氏距离
%     T.v(1).indPrev = 0;     %父节点的索引
%     count=1;
%     
% 
%     
%     for iter = 1:iter_max
%         %此函数表示在空间中找到一个随机点作为x_rand
%         x_rand=Sample_rrt(left_down,road_len,road_wid,goal);
%         
%         %遍历树，从树中找到最近邻近点x_near   
%         [x_near,index]= Near_rrt(x_rand,T);
%         
%         %扩展得到x_new节点
%         x_new=Steer_rrt(x_rand,x_near,Delta);
%         
%         %检查新节点是否不发生碰撞
%         if ~collisionChecking_rrt(x_near,x_new,obj_mat,po) %如果有障碍物则跳出
%             continue;
%         end
%         count=count+1;
%         
%         %将x_new插入树T
%         T.v(count).x = x_new(1);
%         T.v(count).y = x_new(2);
%         T.v(count).xPrev = x_near(1);     % 起始节点的父节点仍然是其本身
%         T.v(count).yPrev = x_near(2);
%         T.v(count).dist=sqrt((x_new(1)-goal(1))^2+(x_new(2)-goal(2))^2);          %从父节点到该节点的距离，这里可取欧氏距离
%         T.v(count).indPrev = index;     %父节点的索引
%         %检查是否到达目标点附近
%         %提示：注意使用目标点阈值Thr，若当前节点和终点的欧式距离小于Thr，则跳出当前for循环
%         if sqrt((x_new(1)-goal(1))^2+(x_new(2)-goal(2))^2) < Thr
%             break;
%         end
%         
%     end
% 
% 
%     if iter==iter_max
%         iter_flag = 0;
%         disp(['当障碍物数为',num2str(size(obj_mat,2)),'没有找到路径']);
%     else
%         iter_flag = 0;
%         disp(['当障碍物数为',num2str(size(obj_mat,2)),'时可以找到路径'])
%         %保存路径的点
%         Path = draw_picture2(obj_mat,radius,left_down,left_up,right_down,x_G,y_G,T,x_I,y_I,car_wid,iter_max,1);
% 
%     end
% end
% 
% 
% 
% 
% 
















%% 清空变量
clear;
clc

%% 用户可定义参数
road_len = 100;      %道路长度
left_down = [1.25,0];%左下角起始点
radius = 5;   %障碍物半径
car_wid = 2.5;  %车宽
po = radius+car_wid/2;%障碍影响距离，安全阈值
road_wid = 100-car_wid;%道路宽度

% Sobel_k = 1;

left_up = [left_down(1),left_down(2)+road_len];%左上角起始点
right_up = [left_down(1)+road_wid,left_down(2)+road_len];  %右上角起始点
right_down = [left_down(1)+road_wid,left_down(2)];  %右下角起点

x_G=100; y_G=100;           %  设置目标点
x_I=0; y_I=0;             % 设置初始点

goal(1)=x_G;
goal(2)=y_G;

obj_mat = [ 10  50  30  40 80 20 66 77 90;
           40 50 30 50 10 70 88 77 90];     %障碍物的坐标

%% rrt
Thr=5;                 %设置目标点阈值
Delta= 3;              % 扩展步长
iter_max = 5000;
iter_flag = 1;

%% 初始化图形窗口并绘制障碍物（新增代码）
figure;
hold on;
% 先绘制障碍物和道路边界（不绘制路径）
draw_picture2(obj_mat,radius,left_down,left_up,right_down,x_G,y_G,[],x_I,y_I,car_wid,iter_max,0);


Sobel_points = sobolset(2);
Sobel_points = scramble(Sobel_points, 'MatousekAffineOwen');  % 对序列进行扰动，进一步改善均匀性
Sobel_points = net(Sobel_points, 5010);


while iter_flag
    %% 建树初始化
    T.v(1).x = x_I;         
    T.v(1).y = y_I;
    T.v(1).xPrev = x_I;     
    T.v(1).yPrev = y_I;
    T.v(1).dist=0;          
    T.v(1).indPrev = 0;     
    count=1;
    
    for iter = 1:iter_max
        x_rand=Sample_rrt(left_down,road_len,road_wid,goal,Sobel_points,iter);
        [x_near,index]= Near_rrt(x_rand,T);
        x_new=Steer_rrt(x_rand,x_near,Delta);
        
        if ~collisionChecking_rrt(x_near,x_new,obj_mat,po)
            continue;
        end
        
        count=count+1;
        
        % 插入新节点
        T.v(count).x = x_new(1);
        T.v(count).y = x_new(2);
        T.v(count).xPrev = x_near(1);
        T.v(count).yPrev = x_near(2);
        T.v(count).dist=sqrt((x_new(1)-goal(1))^2+(x_new(2)-goal(2))^2);
        T.v(count).indPrev = index;
        
        % 实时绘制所有扩展路径（新增代码）
        plot([x_near(1), x_new(1)], [x_near(2), x_new(2)], 'b-', 'LineWidth', 0.5);
        drawnow; % 立即刷新图形
        
        if sqrt((x_new(1)-goal(1))^2+(x_new(2)-goal(2))^2) < Thr
            break;
        end
    end

    if iter==iter_max
        iter_flag = 0;
        disp(['当障碍物数为',num2str(size(obj_mat,2)),'没有找到路径']);
    else
        iter_flag = 0;
        disp(['当障碍物数为',num2str(size(obj_mat,2)),'时可以找到路径'])
        % 绘制最终路径（保持原有颜色）
        Path = draw_picture2(obj_mat,radius,left_down,left_up,right_down,x_G,y_G,T,x_I,y_I,car_wid,iter_max,1);
    end
end



