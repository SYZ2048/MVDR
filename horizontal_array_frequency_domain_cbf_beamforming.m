function out_beam = horizontal_array_frequency_domain_cbf_beamforming(ch,c0,fs,H_ang,d,window)
%采用宽带波束形成
%in_data：输入数据
%c0：水速
%f0 ：中心频率
%band：带宽
%fs  ：采样频率
%H_ang ：水平扫描角度
%V_ang ：垂直扫描角度
%arrary_location ：阵元位置
% ch = hilbert(ch.').';      % 复信号
[N,len] = size(ch);          % 求输入信号的第二维长度。ch为240*100001，即每个阵元单独输出的复信号数据长度
out_beam=zeros(length(H_ang),len);     % 定义输出波束的格式，即扫描角度*数据长度
DEG2RAD=pi/180;              % 转换为弧度
data=fft(ch.').';            % 对输入信号FFT ：FFT只对列数据有效，因此必须转置。
% df=fs/len;                   % 频域采样间隔   频域波束形成，相比时域波束形成优势在于计算速度
% kL=floor((f0-band*0.5)/df);  % 频率下降两倍带宽  
% kH=ceil((f0+band*0.5)/df);   % 频率上限
% fi=(kL:kH)/len*fs;           % 频点对齐
fi=(0:floor(len*0.5)-1)/len*fs;      % 负频部分不能参与波束形成！！！！！！
% ang1 = pi/2;               % 俯仰角  90度说明基阵暂时没有俯仰
parfor jj=1:length(H_ang)
    jj
    ang2=H_ang(jj)*DEG2RAD;
    A=zeros(size(ch));       % 预设内存空间240*100001
%     d=arrary_location(:,1)*cos(ang2)*sin(ang1)+arrary_location(:,2)*sin(ang2)*sin(ang1)+arrary_location(:,3)*cos(ang1);
    tao=(-N/2+1:N/2)*d*cos(ang2)/c0;
%     window=window(:)./sum(window);
    win=window(:)*ones(size(fi));   %每个频点均要加窗
    A(:,1:floor(len*0.5))=win.*exp(-1j*2*pi*tao(:)*fi);   %导向   % '-'符号代表正x轴为0度，负x轴为180度
    out_beam(jj,:)=abs(ifft(sum(A.*data)))/N;   %对每个频率点的信号进行加窗处理，形成相加
end



