% 2020.3.5
% ----------------------------------------------------
% ----------- 32元阵仿真 sectorscan imaging -----------
% ----------------------------------------------------
clear;clc;
close all;
tic;
fc=100*1e3;                   % 中心频率(Hz)
c0=1500.0;                    % 水中声速(m/s)
lamba=c0/fc;
target_location = target_location_generate();       
source_location = [ 0 0 0 ];
% -------------------------- 产生水平接收阵阵元全局坐标 --------------------------
arrary_location_horizontal = arrary_location_horizontal_generate();   % 
N_horizontal=size(arrary_location_horizontal,1); 

figure;
plot(source_location(1),source_location(2),'rp','LineWidth',2);
hold on;
plot(target_location(:,1),target_location(:,2),'bo','LineWidth',2);
plot(arrary_location_horizontal(:,1),arrary_location_horizontal(:,2),'k.','LineWidth',2);
xlim([-15 15]);
ylim([0 30])
xlabel('x(m)');
ylabel('y(m)');

% ================================================================
% -------------------- 主动发射信号参数 ---------------------------
% ================================================================
fs = 1*1e6;                                          % 采样频率(Hz)
T = 50*1e-3;                                         % 重复周期   确定最远探测距离
T1 = 0.1*1e-3;                                       % 脉宽(s) 2毫秒
ch = sonar_data_generate(target_location,source_location,arrary_location_horizontal,fc,fs,c0,T,T1);
t = 0:1/fs:T;  
figure;plot(t,real(ch(7,:)));
% 
figure;
imagesc(abs(ch));colormap('jet');colorbar;

% % ================================= 频域波束形成 ==================================
% startpoint = ceil(sqrt((ship_location(1))^2+(ship_location(2))^2+(ship_location(3))^2)*2/c0*fs)-3000;
% endpoint = ceil(sqrt((ship_location(1))^2+(ship_location(2))^2+(ship_location(3))^2)*2/c0*fs)+12000;
% ch_horizontal = ch_horizontal(:,startpoint:endpoint);
% t = t( startpoint : endpoint );

horizontal_theta = 0:0.1:180;                 % 方案报告中30度水平开角

window_horizontal = hamming(N_horizontal)';   % 对信号进行加窗，生成N_horizontal点对称的汉宁窗
%------------CBF波束形成-------------------
horizontal_out_cbf_beam =  horizontal_array_frequency_domain_cbf_beamforming(ch,c0,fs,horizontal_theta,2.5*lamba,window_horizontal);
% horizontal_array_frequency_domain_cbf_beamforming(ch_horizontal,c0,fc,band,fs,horizontal_theta,window_horizontal,0.25*lamba);
disp('水平阵CBF波束形成完成');

figure;
imagesc(horizontal_theta-90,t,20*log10(abs(horizontal_out_cbf_beam)'));
% imagesc(horizontal_theta,t,abs(horizontal_out_cbf_beam)');
% imagesc(abs(horizontal_out_cbf_beam)');
colormap('jet');
colorbar
xlabel('方位角(度)');
ylabel('时间(s)');
ylim([0.008 0.012])
xlim([-20 20])
caxis([-60 -50])
% y = radiatednoise(ang)
toc;
