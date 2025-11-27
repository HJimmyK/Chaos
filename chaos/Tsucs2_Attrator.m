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

%% Tsucs2 吸引子
clc,clear

p_len = 6;
p0 = zeros(p_len.*p_len,3);
% 生成点
A = 1;
for i=1:p_len
    for j=1:p_len
        p0((i-1)*p_len+j,:) = A.*[cos(2.*pi.*(i./p_len)),sin(2.*pi.*(i./p_len)).*sin(2.*pi.*(j./p_len)),sin(2.*pi.*(i./p_len)).*cos(2.*pi.*(j./p_len))];
    end
end
p_len = length(p0);


tsucs_ab = @(t,yi)( [ ...
    40.*(yi(2)-yi(1)) + 0.16.*yi(1).*yi(3) , ...
    55.*yi(1) - yi(1).*yi(3) + 20.*yi(2) , ...
    -0.65.*(yi(1))^2 + yi(1).*yi(2) + 1.833.*yi(3) ...
    ]);

% 计算的点的数量
len = 100000;
x = zeros(len,p_len);
y = zeros(len,p_len);
z = zeros(len,p_len);
step0 = 10^(-3);

for j=1:p_len
    temp = zeros(len,3);
    temp(1,:) = p0(j,:);
    step = step0;
    for i=2:len
        [temp(i,:), step] = runge_kutta_change(tsucs_ab, 1, temp(i-1,:), step);
    end
    x(:,j) = temp(:,1);
    y(:,j) = temp(:,2);
    z(:,j) = temp(:,3);
end

%% 绘图
clc
figure(Color='k')
scatter3(0,0,0,5,'filled','MarkerEdgeColor',"re","MarkerFaceColor","red")
hold on
%axis([-80 80 -75 75 0 60])
ax = gca;
grid off
ax.Color = 'k';
ax.XColor = 'w';
ax.YColor = 'w';
ax.ZColor = 'w';


maincolor = "#009efa";
pcolor  = "#00d2fc";
maincolors = generate_gradient_colors("#ffc75f",maincolor,  p_len);
pcolors = generate_gradient_colors( "#ffc75f",pcolor, p_len);
for j=1:p_len
scatter3(x(1:4:end,j),y(1:4:end,j),z(1:4:end,j),1,'filled','MarkerEdgeColor',maincolors(j,:),'MarkerFaceColor',maincolors(j,:));
hold on
plot3(x(1:2:end,j),y(1:2:end,j),z(1:2:end,j),'LineWidth',0.15,'Color',pcolors(j,:));
hold on
end


%% 动图

figure(Color='k',Position=[100, 100, 1000, 800])
scatter3(0,0,0,5,'filled','MarkerEdgeColor',"re","MarkerFaceColor","red")
hold on
axis([-150 150 -190 190 -50 250])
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
    temh(i).h = animatedline(x(1,i),y(1,i),z(1,i),'MaximumNumPoints',10000);
    tcolor = (i - 1) / (p_len - 1); % 计算插值比例   
    temh(i).h.Color = (1 - tcolor) * startColor + tcolor * endColor; % 线性插值 
end
for i=1:len
    for j=1:p_len
        temh(j).h.addpoints(x(i,j),y(i,j),z(i,j))
        % 刷新图形  
        drawnow limitrate; % 使用 limitrate 限制绘制速率，提高效率  
    end
end
