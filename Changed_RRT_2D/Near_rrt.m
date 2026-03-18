
% 找临近点
% 从树中遍历，找到距离离Xrand最小的点

function [x_near,index]=Near_rrt(x_rand,T)
min_distance=sqrt((x_rand(1)-T.v(1).x)^2+(x_rand(2)-T.v(1).y)^2);
for T_iter=1:size(T.v,2)
    temp_distance=sqrt((x_rand(1)-T.v(T_iter).x)^2+(x_rand(2)-T.v(T_iter).y)^2);
    if temp_distance<=min_distance
        min_distance=temp_distance;
        x_near(1)=T.v(T_iter).x;
        x_near(2)=T.v(T_iter).y;
        index=T_iter;
    end
end
 