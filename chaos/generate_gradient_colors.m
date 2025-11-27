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

function gradient_colors = generate_gradient_colors(maincolor, pcolor, num)  
    % 将十六进制颜色转换为RGB  
    main_rgb = hex2rgb(maincolor);  
    p_rgb = hex2rgb(pcolor);  
    
    % 生成主颜色与目标颜色之间的RGB渐变  
    gradient_colors = zeros(num, 3); % 初始化颜色数组  
    for i = 1:num  
        % 计算插值  
        t = (i - 1) / (num - 1); % 范围从0到1  
        gradient_colors(i, :) = main_rgb * (1 - t) + p_rgb * t; % 线性插值  
    end  
end  

function rgb = hex2rgb(hex)  
    % 将十六进制颜色转换为RGB格式  
    hex = char(hex);  
    rgb = sscanf(hex(2:end), '%2x') / 255; % 从十六进制获取RGB并归一化  
end  
