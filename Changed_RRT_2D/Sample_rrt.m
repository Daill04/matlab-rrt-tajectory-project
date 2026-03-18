
% 随机采样函数，具体目标偏向性，体现在有50%的概率随机生成，有50%的概率直接前往目标点
% 这能放置陷入局部搜索
% 但是狭窄通道可能无效

function x_rand=Sample_rrt(left_down,road_len,road_wid,goal,Sobel_points,Sobel_k)

% if unifrnd(0,1)<0.5
%    x_rand(1)= left_down(1)+unifrnd(0,1)* road_wid;   % 均匀采样
%    x_rand(2)= left_down(2)+unifrnd(0,1)* road_len;   % random sample
% else
%    x_rand=goal;


% x_rand(1)= left_down(1)+unifrnd(0,1)* road_wid;   % 均匀采样
% x_rand(2)= left_down(2)+unifrnd(0,1)* road_len;   % random sample


% x_rand(1)= left_down(1)+Sobel_points(Sobel_k,1)* road_wid;   % 均匀采样
% x_rand(2)= left_down(2)+Sobel_points(Sobel_k,2)* road_len;   % random sample

if unifrnd(0,1)<0.5
   x_rand(1)= left_down(1)+Sobel_points(Sobel_k,1)* road_wid;   % 均匀采样
   x_rand(2)= left_down(2)+Sobel_points(Sobel_k,2)* road_len;   % random sample
else
   x_rand=goal;




end
 