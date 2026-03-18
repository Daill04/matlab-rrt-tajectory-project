

%% 清空变量
clear
clc

tic;

%% 定义变量

% 定义空间
axisStart = [0 0 0];       %设置空间的原点
axisLWH = [1000 1000 1000];     %设置空间的长宽高

% 定义障碍物
% 定义是否存在长方体、圆柱体和球体的障碍物，0：不存在，1：存在
% 此处的cubeInfo、cylinderInfo、sphereInfo都是结构体
cubeInfo.exist = 0;
cylinderInfo.exist = 0;
sphereInfo.exist = 0;

% 定义起点和终点，中间还可以设置更多的via point，此处只考虑了双目标
pathPoint = [0 0 0;
             800 800 200];

% 创建障碍物的信息
cubeInfo = creatCubeObject(cubeInfo);
cylinderInfo = creatCylinderObject(cylinderInfo);
sphereInfo = creatSphereObject(sphereInfo);


%% 画图
% 绘制坐标空间和起点终点
figure(1)
colorMatCube = [0.8 0 1];         % 设置Cube障碍物的颜色为red
colorMatCylinder = [0 1 0];     % 设置Cylinder障碍物的颜色为green
colorMatSphere = [0 0 1];       % 设置Sphere障碍物的颜色为blue
pellucidity = 0.6;              % 设置障碍物的透明度
hold on;
scatter3(pathPoint(1,1),pathPoint(1,2),pathPoint(1,3),'MarkerEdgeColor','k',...
        'MarkerFaceColor',[0 .75 .75]);     % 画出起点，并设置边框颜色和填充颜色，更多颜色设置可使用doc scatter3指令进行查看
scatter3(pathPoint(end,1),pathPoint(end,2),pathPoint(end,3),'MarkerEdgeColor','k',...
        'MarkerFaceColor',[1 0 0]);     % 画出终点

drawCubeObject(cubeInfo,colorMatCube,pellucidity);  % 画长方体障碍物
drawCylinderObject(cylinderInfo,pellucidity,colorMatCylinder);  % 画圆柱体障碍物1
drawSphereObject(sphereInfo,colorMatSphere,pellucidity);    % 画圆形障碍物
% 
text(pathPoint(1,1),pathPoint(1,2),pathPoint(1,3),'起点','Color', 'red', 'FontSize', 20);
text(pathPoint(end,1),pathPoint(end,2),pathPoint(end,3),'终点','Color', 'red', 'FontSize', 20);

view(3);        % 定义从三维视角去看
grid on;        % 画出方格
axis equal;     % 令画出的方格的各轴长度相等
axis([0 1000 0 1000 0 1000]);       % 定义各轴的可视化长度
xlabel('x')
ylabel('y')
zlabel('z')


%% 寻找路径
totalPath = [];
for k1 = 1:size(pathPoint,1)-1
    startPoint = pathPoint(k1,:);
    goalPoint = pathPoint(k1+1,:);
    Path = RRT(startPoint,axisLWH,axisStart,goalPoint,cubeInfo,cylinderInfo,sphereInfo);

    if ~isempty(Path)
        for k2 = 1:size(Path,1)-1
%             line([Path(k2,1),Path(k2+1,1)],[Path(k2,2),Path(k2+1,2)],[Path(k2,3),Path(k2+1,3)],'LineWidth',1,'Color','red');    % 绘制路径图像
            line([Path(k2,1) Path(k2+1,1)],[Path(k2,2) Path(k2+1,2)],[Path(k2,3) Path(k2+1,3)],'LineWidth',2,'Color','red');
        end
        totalPath = [totalPath;Path];   % ';'表示拼接路径
    end
end


elapsed_time = toc

% % 创建机械臂模型
% L(1) = Link('revolute', 'd', 344.3, 'a', 0, 'alpha', 0, 'modified');
% L(2) = Link('revolute', 'd', 9.9, 'a', 0, 'alpha', -pi/2, 'modified');
% L(3) = Link('revolute', 'd', 0, 'a', 845, 'alpha', 0, 'modified');
% L(4) = Link('revolute', 'd', 734, 'a', 0, 'alpha', pi/2, 'modified');
% L(5) = Link('revolute', 'd',0, 'a', 0, 'alpha', -pi/2, 'modified');
% L(6) = Link('revolute', 'd', 121, 'a', 0, 'alpha', pi/2, 'modified');
% L(1).qlim = [-2*pi, 2*pi];
% L(2).qlim = [-125, 125]*pi/180;
% L(3).qlim = [-160, 160]*pi/180;
% L(4).qlim = [-2*pi, 2*pi];
% L(5).qlim = [-2*pi, 2*pi];
% L(6).qlim = [-2*pi, 2*pi];
% 
% robot = SerialLink(L, 'name', '机械臂');
% 
% % 提取关节限制到变量
% qlims = [L.qlim];          % 6×2矩阵：[q1_low, q1_high; q2_low, q2_high; ...]
% lower_bounds = qlims(:,1)'; % 下限转为行向量
% upper_bounds = qlims(:,2)'; % 上限转为行向量
% 
% % 初始姿态和路径处理
% q0 = [0, -pi/2, pi/2, 0, 0, 0];
% T_init = robot.fkine(q0);
% R_init = T_init.R;
% 
% [n, ~] = size(Path);
% Q = zeros(n, 6);
% prev_q = q0;
% 
% for i = 1:n
%     pos = Path(i, :);
%     T_des = eye(4);
%     T_des(1:3, 1:3) = R_init;
%     T_des(1:3, 4) = pos';
%     
%     [q, exit_flag] = robot.ikcon(T_des, prev_q);
%     
%     if exit_flag < 1
%         error('路径点 %d 逆解失败', i);
%     end
%     
%     % 使用预存的上下限进行检查
%     if any(q < lower_bounds) || any(q > upper_bounds)
%         warning('路径点 %d 关节超限', i);
%     end
%     
%     Q(i, :) = q;
%     prev_q = q;
% end
% 
