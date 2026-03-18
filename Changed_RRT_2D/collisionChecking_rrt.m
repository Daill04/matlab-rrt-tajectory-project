function feasible=collisionChecking_rrt(x_near,x_new,obj_mat,po)%冲突检查：判断起始点到终点之间是否有障碍物
% collisionChecking(x_near,x_new,Imp) %如果有障碍物则跳出,没有障碍返回true
feasible=true;%可行的，可执行的
dir=atan2(x_new(2)-x_near(2),x_new(1)-x_near(1));%目标点和起始点之间的角度
num = size(obj_mat,2);   %障碍物个数
index = 0;
for r=linspace(0,sqrt(sum((x_near-x_new).^2)),20)%sqrt(sum((startPose-goalPose).^2)):两点间的距离
    posCheck = x_near + r.*[cos(dir) sin(dir)];%以0.5的间隔得到中间的点
    for k1 = 1:num
        if sqrt((posCheck(1)-obj_mat(1,k1))^2+(posCheck(2)-obj_mat(2,k1))^2)<po
            feasible = false;
            index = 1;
            break;
        end
    end
    if index 
        break;
    end
end
%     if ~(feasiblePoint(ceil(posCheck),Imp) && feasiblePoint(floor(posCheck),Imp) && ...
%             feasiblePoint([ceil(posCheck(1)) floor(posCheck(2))],Imp) && feasiblePoint([floor(posCheck(1)) ceil(posCheck(2))],Imp))
%         feasible=false;break;
%     end
%     if ~feasiblePoint([floor(x_new(1)),ceil(x_new(2))],Imp), feasible=false; end


 