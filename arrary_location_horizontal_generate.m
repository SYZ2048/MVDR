function arrary_location_horizontal = arrary_location_horizontal_generate()
fc = 100*1e3;                                                 % 中心频率(Hz)
c0 = 1500.0;                                                 % 水中声速(m/s)
lamba = c0/fc;
N_horizontal = 32;                                        % 水平阵的阵元数量
arrary_location_horizontal=zeros(N_horizontal,3);    % 形成水平阵坐标存储矩阵
n=0:N_horizontal-1;    
arrary_location_horizontal(:,1) = n*2.5*lamba - 0.6;   
