% MIT License
% 
% Copyright (c) 2025 Jecricho Knox
% 
% Permission is hereby granted, free of charge, to any person obtaining a copy
% of this software and associated documentation files (the "Software"), to deal
% in the Software without restriction, including without limitation the rights
% to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
% copies of the Software, and to permit persons to whom the Software is
% furnished to do so, subject to the following conditions:
% 
% The above copyright notice and this permission notice shall be included in all
% copies or substantial portions of the Software.
% 
% THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
% IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
% FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
% AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
% LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
% OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
% SOFTWARE.


%% 1-Chen-Lee Attractor 

clc,clear
chen_lee_ab = @(t,yi)( [ ...
    5.*yi(1) - yi(2).*yi(3) , ...
    -10.*yi(2) + yi(1).*yi(3) , ...
    -0.38.*yi(3)+yi(1).*yi(2)./3 ...
    ]);


p_len = 6;
p0 = zeros(p_len.*p_len,3);
% 生成点
A = 10;
for i=1:p_len
    for j=1:p_len
        p0((i-1)*p_len+j,:) = A.*[cos(2.*pi.*(i./p_len)),sin(2.*pi.*(i./p_len)).*sin(2.*pi.*(j./p_len)),sin(2.*pi.*(i./p_len)).*cos(2.*pi.*(j./p_len))];
    end
end
p_len = length(p0);

% 计算的点的数量
len = 100000;

x=p0(:,1)' .* ones(len,p_len);
y=p0(:,2)' .* ones(len,p_len);
z=p0(:,3)' .* ones(len,p_len);
step0 = 10^(-3);


for j = 1:p_len
    step = step0;
    for i = 2:len
        [x(i,j),y(i,j),z(i,j),step] = myfun2(x(i-1,j),y(i-1,j),z(i-1,j),step);
    end
end

% 彼此两点间开始计算的差值点数
pnum = 1000;
x_ = zeros(len+(p_len-1)*pnum,p_len);
y_ = zeros(len+(p_len-1)*pnum,p_len);
z_ = zeros(len+(p_len-1)*pnum,p_len);
for i=1:p_len
    tempx = (x(1,i).*ones(1,(i-1).*pnum))';
    tempy = (y(1,i).*ones(1,(i-1).*pnum))';
    tempz = (z(1,i).*ones(1,(i-1).*pnum))';
    tempx_ = (x(1,i).*ones(1,(p_len-i).*pnum))';
    tempy_ = (y(1,i).*ones(1,(p_len-i).*pnum))';
    tempz_ = (z(1,i).*ones(1,(p_len-i).*pnum))';
    x_(:,i) = [tempx;x(:,i);tempx_];
    y_(:,i) = [tempy;y(:,i);tempy_];
    z_(:,i) = [tempz;z(:,i);tempz_];
end


%% 动画

clc
figure(Color='k',Position=[100, 100, 1000, 800])
scatter3(0,0,0,5,'filled','MarkerEdgeColor',"red","MarkerFaceColor","red")
hold on
scatter3(p0(:,1),p0(:,2),p0(:,3),5,'filled','MarkerEdgeColor',"k","MarkerFaceColor","k")
axis([-30 30 -30 30 0 25])
ax = gca;
grid off
ax.Color = 'k';
ax.XColor = 'k';
ax.YColor = 'k';
ax.ZColor = 'k';



startColor = [0.8, 0.5, 0.2]; % 橙色 RGB  
endColor = [0, 0.5, 1];   % 青色 RGB  
colors = zeros(p_len,3);

for i=1:p_len
    temh(i).h = animatedline(x_(1,i),y_(1,i),z_(1,i),'MaximumNumPoints',7000);
    tcolor = (i - 1) / (p_len - 1); % 计算插值比例   
    temh(i).h.Color = (1 - tcolor) * startColor + tcolor * endColor; % 线性插值 
end



% % 创建 VideoWriter 对象  
% v = VideoWriter('temp.mp4', 'MPEG-4'); % 设置视频文件名和格式  
% open(v); % 打开 VideoWriter 对象以开始写入  

for i=1:len
    for j=1:p_len
        temh(j).h.addpoints(x_(i,j),y_(i,j),z_(i,j))
        % 刷新图形  
        drawnow limitrate; % 使用 limitrate 限制绘制速率，提高效率  
        
    end
    % % 将当前帧写入视频  
    % if mod(i,2)
    %     continue;
    % end
    % if mod(i,3)
    %     continue;
    % end
    % frame = getframe(gcf); % 捕获当前图形窗口  
    % writeVideo(v, frame);  % 将帧写入视频  
end
% close(v)