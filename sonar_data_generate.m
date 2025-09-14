% 2020.2.26
% 2020.3.5
% 参考Soumekh的时域回波生成方法
% 32元阵仿真
function ch = sonar_data_generate(target_location,source_location,receiver_location,fc,fs,c,T,T1)
 N_target=size(target_location,1);                     
 N_receiver=size(receiver_location,1);                  
 t = 0:1/fs:T;                                                                                                 
 ch=zeros(N_receiver,length(t));                               
for jj=1:N_receiver                   
    r_receiver = receiver_location(jj,:);                 
    for ii=1:N_target                                  
         r_target=target_location(ii,:);                 
         r1 = sqrt(sum((r_receiver-r_target).^2));     
         r2 =  sqrt(sum((source_location-r_target).^2));  
         td = t - (r1 + r2)/c;
         ch(jj,:) = ch(jj,:) + sin( 2*pi*fc*td )/r1/r2.*(td >= 0 & td <= T1);
    end              
end
