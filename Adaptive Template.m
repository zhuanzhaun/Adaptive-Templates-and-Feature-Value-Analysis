function xishu = zhongyangxishu(Wd,Fr,Fa)
%只涉及缺陷区域的卷积模板
W=Wd;
H=Fr;
deltaH=Fr-Fa;
xishu=ones(1,Wd);
equ1=@(k1,k2,k3) k1*1/3*W*W*W+k2*1/2*W*W+k3*W;
equ2=@(k1,k2) k1*W*W+k2*W-deltaH;
if deltaH>0;
equ3=@(k1,k2) k2*k2+4*k1*H;
else 
equ3=@(k1,k2) k2*k2+4*k1*(H+deltaH);
end
equ1=subs(equ1,W,num2str(W));
equ2=subs(equ2,{W,deltaH},{num2str(W),num2str(deltaH)});
equ3=subs(equ3,H,num2str(H));
[k1,k2,k3]=solve(equ1,equ2,equ3);
K1=double(k1);
K2=double(k2);
K3=double(k3);
n=size(K1);
a=ones(1,2);
for i=1;n(1);
    a(i)=K2(i)/2/K1(i);
end
[sa,index]=sort(a);
v=index(1);
x=0:0.01:W-1;
y2=K1(v)*((x+K2(v)/2/K1(v)).^2+(K3(v)/K1(v)-K2(v).^2/4/K1(v)/K1(v)));
y1=K1(v)*x.^2+K2(v)*x+K3(v);
for i1=1:W;
    syms t 
xishu(1,i1)=double(int(K1(v)*t.^2+K2(v)*t+K3(v),t,i1-1,i1)); 
end;
u=abs(xishu);
o=sum(u);
xishu=xishu(:)/o;
%等差数列求和
% equ4=@(n) xishu(1)*n+(n+1)*n*0.1*0.5;
% n=solve(equ4);
% xishu0=linspace(-xishu(1),xishu(1),Wc);
% xishu2=linspace(-xishu(Wd),xishu(Wd),Wi);
% xishu1=[xishu0';xishu;xishu2'];
 % plot(Hi_D);
% syms a b
% c=K1(v)*a.^2+K2(v)*a+K3(v);
% d=K1(v)*((a+K2(v)/2/K1(v)).^2+(K3(v)/K1(v)-K2(v).^2/4/K1(v)/K1(v)));
% e=K1(v)*b.^2+K2(v)*b+K3(v);
% % a1=0:1:W-1;
% % b1=0:1:W-1;
% a1=-100:1:100;
% b1=-100:1:100;
% [a1,b1]=meshgrid(a1,b1);
% e=K1(v)*((a1+K2(v)/2/K1(v)).^2+((b1+K2(v)/2/K1(v)).^2)+(K3(v)/K1(v)-K2(v).^2/4/K1(v)/K1(v)));
% % e=(K1(v)*a1.^2+K2(v)*a1+K3(v))/2+(K1(v)*b1.^2+K2(v)*b1+K3(v))/2;% 
% surf(a1,b1,e);
% colormap(cool);
% A1=xishu(1);
% l1=5;
% Hi_D1=ones(1,l1);
% A0=2*abs(A1);
% k=(A0-A1)/(l1-1);
% for j=0:l1-1
%     Hi_D1(1,j+1)=A0-j*k;
% end
% Hi_D2=xishu(i1)*ones(1,l1);
% xishu=[Hi_D1(1:l1-1),xishu(:)',Hi_D2(2:l1)];
end