function [randCoor,rand_Flag] = samplePoint(axisLWH,axisStart,goalPoint)

% SAMPLEPOINT 生成空间中的随机采样点
% 此处的逻辑是，有50%的概率会随机采样一个点，有50%的概率会直接导向终点，这是为了防止树走偏

if rand < 0.5

    randX = rand * axisLWH(1) + axisStart(1);       % 此处加上axisStart的原因是防止原点不是[0 0 0]的情况
    randY = rand * axisLWH(2) + axisStart(2);
    randZ = rand * axisLWH(3) + axisStart(3);

    randCoor = [randX randY randZ];

    rand_Flag = 0;

else

    randCoor = goalPoint;

    rand_Flag = 1;

end


% 
% randX = rand * axisLWH(1) + axisStart(1);       % 此处加上axisStart的原因是防止原点不是[0 0 0]的情况
% randY = rand * axisLWH(2) + axisStart(2);
% randZ = rand * axisLWH(3) + axisStart(3);
% randCoor = [randX randY randZ];



end

