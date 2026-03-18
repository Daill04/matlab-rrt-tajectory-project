function Path = draw_picture2(obj_mat,radius,left_down,left_up,right_down,x_G,y_G,T,x_I,y_I,car_wid,iter_max,flag)

Path = zeros(iter_max,2);

% 绘制障碍物
for KK = 1:size(obj_mat,2)
    
%     plot(obj_mat(1,KK)+radius*cos(0:0.01:2*pi),obj_mat(2,KK)+radius*sin(0:0.01:2*pi),'r-')
%     hold on
%     axis([-10 50 -10 110])
%     
%     axis equal

    % 生成圆形障碍物的坐标点
    theta = 0:0.01:2*pi;
    x_circle = obj_mat(1, KK) + radius * cos(theta);
    y_circle = obj_mat(2, KK) + radius * sin(theta);

    % 使用fill函数填充黑色实心障碍物
    fill(x_circle, y_circle, 'k', 'EdgeColor', 'none'); % 'k'表示黑色
    hold on;
    
    axis([-10 50 -10 110]);
    axis equal;
    
    
end

% 绘制矩形边界
plot([left_down(1)-car_wid/2 right_down(1)+car_wid/2 right_down(1)+car_wid/2 left_down(1)-car_wid/2 left_down(1)-car_wid/2],...
    [left_down(2) left_down(2) left_up(2) left_up(2) left_down(2)],'LineStyle','-','Color',[0.0500 0.0250 0.9980],'LineWidth',2)

if flag
    % 把 终点坐标作为第一个点，树上的最后一个点作为第二个点 加入到路径中
    path.pos(1).x = x_G; path.pos(1).y = y_G;
    path.pos(2).x = T.v(end).x; path.pos(2).y = T.v(end).y;

    pathIndex = T.v(end).indPrev; % 找到树上最后一个点的父节点索引
    j=0;
    while 1
        path.pos(j+3).x = T.v(pathIndex).x;
        path.pos(j+3).y = T.v(pathIndex).y;
        pathIndex = T.v(pathIndex).indPrev;
        if pathIndex == 1
            break
        end
        j=j+1;
    end  % 沿终点回溯到起点

    path.pos(end+1).x = x_I; path.pos(end).y = y_I; % 起点加入路径

    for k1 = 0:length(path.pos)-2
        Path(k1+1,1) = path.pos(end-k1).x;
        Path(k1+1,2) = path.pos(end-k1).y;
        plot([path.pos(end-k1).x path.pos(end-k1-1).x],[path.pos(end-k1).y path.pos(end-k1-1).y],'r-', 'Linewidth',1);
%         pause(0.1)
    end
%     Path(k1+2,1) = path.pos(end-k1-1).x;
%     Path(k1+2,2) = path.pos(end-k1-1).y;
    Path(k1+3:end,:) = [];

    
end

text(x_I,y_I,'起点');
text(x_G,y_G,'终点')


end

