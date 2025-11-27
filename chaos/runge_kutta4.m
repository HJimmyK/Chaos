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
function [t, y] = runge_kutta4(odefun, tspan, init_conditions, dt)  
    % 初始化时间和状态  
    t = tspan(1):dt:tspan(2);  
    n = length(t);  
    y = zeros(length(init_conditions), n);  
    y(:, 1) = init_conditions;  

    for i = 1:n-1  
        ti = t(i);  
        yi = y(:, i);  

        k1 = odefun(ti, yi);  
        k2 = odefun(ti + dt/2, yi + dt/2 * k1);  
        k3 = odefun(ti + dt/2, yi + dt/2 * k2);  
        k4 = odefun(ti + dt, yi + dt * k3);  

        y(:, i+1) = yi + dt/6 * (k1 + 2*k2 + 2*k3 + k4);  
    end  
end
