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
function [yi_, step_] = runge_kutta_change(odefun, ti, yi, step)
    k1 = odefun(ti, yi);  
    k2 = odefun(ti + step/2, yi + step/2 * k1);  
    k3 = odefun(ti + step/2, yi + step/2 * k2);  
    k4 = odefun(ti + step, yi + step * k3); 
    yi_ = yi + step/6 * (k1 + 2*k2 + 2*k3 + k4); 
    step_ = step;
    no = sum(abs((yi-yi_)./yi));
    if no < 0.01
        step_ = step .* 1.05;
    end
    if no > 0.015
        step_ = step .* 0.99;
    end

end