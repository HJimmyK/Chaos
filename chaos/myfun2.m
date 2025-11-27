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

function [x, y, z, step] = myfun2(x_, y_, z_, step_t)  
    a = 5;  
    b = -10;  
    c = -0.38;  

    % 当前状态导数  
    k1x = a .* x_ - y_ .* z_;         
    k1y = b .* y_ + x_ .* z_;        
    k1z = c .* z_ + (x_ .* y_) / 3;  

    % 计算中间值  
    x_temp = x_ + 0.5 .* k1x .* step_t;  
    y_temp = y_ + 0.5 .* k1y .* step_t;  
    z_temp = z_ + 0.5 .* k1z .* step_t;  
    
    % 中间导数  
    k2x = a .* x_temp - y_temp .* z_temp;         
    k2y = b .* y_temp + x_temp .* z_temp;        
    k2z = c .* z_temp + (x_temp .* y_temp) / 3;  

    % 计算中间值  
    x_temp = x_ + 0.5 .* k2x .* step_t;  
    y_temp = y_ + 0.5 .* k2y .* step_t;  
    z_temp = z_ + 0.5 .* k2z .* step_t;  
    
    % 中间导数  
    k3x = a .* x_temp - y_temp .* z_temp;         
    k3y = b .* y_temp + x_temp .* z_temp;        
    k3z = c .* z_temp + (x_temp .* y_temp) / 3;  

    % 计算最后的中间值  
    x_temp = x_ + k3x .* step_t;  
    y_temp = y_ + k3y .* step_t;  
    z_temp = z_ + k3z .* step_t;  
    
    % 最后的导数  
    k4x = a .* x_temp - y_temp .* z_temp;         
    k4y = b .* y_temp + x_temp .* z_temp;        
    k4z = c .* z_temp + (x_temp .* y_temp) / 3;  

    % 更新新的值  
    x = x_ + (k1x + 2.*k2x + 2.*k3x + k4x) .* step_t / 6;         
    y = y_ + (k1y + 2.*k2y + 2.*k3y + k4y) .* step_t / 6;        
    z = z_ + (k1z + 2.*k2z + 2.*k3z + k4z) .* step_t / 6;  
    
    step = step_t;
    
   
    if abs((x(1)-x_(1))./x_(1))+abs((y(1)-y_(1))./y_(1))+abs((z(1)-z_(1))./z_(1)) < 0.01
        step = 1.005.*step_t;
    end
    if abs((x(1)-x_(1))./x_(1))+abs((y(1)-y_(1))./y_(1))+abs((z(1)-z_(1))./z_(1)) > 0.015
        step = 0.99.*step_t;
    end
end