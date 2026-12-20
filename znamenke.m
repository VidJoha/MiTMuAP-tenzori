load azip % 16 x 16 bitmape vekorizirane u 256 x 1 stupce od A
load dzip % dzip(i) = j <=> i-stupac od A sadrzi znamenku j
load dtest
load testzip
A = azip ;
D = dzip ;

testZnamenke = dtest;
testMatrice  = testzip;

figure;
for k = 1:10
  tMatrica = reshape(testMatrice(:, k+100), 16, 16)';

  subplot(2, 5, k);
  imagesc(tMatrica);
  axis image off;
  title(sprintf('y = %g', testZnamenke(k)));
end

colormap(gray);

brojZnamenki = zeros(10,1);
for i=1:1707
  brojZnamenki(D(i)+1)+=1;
endfor
disp('Popisao sve znamenke')
tenzori = zeros(10,16,16,max(brojZnamenki));

upisaneZnamenke = ones(10,1);
for i=1:1707
  tenzori(D(i)+1,:,:,upisaneZnamenke(D(i)+1))=reshape(A(:,i),16,16)';
  upisaneZnamenke(D(i)+1)+=1;
endfor
disp('Napravio tenzore za svaku znamenku')

matriceAlfe=zeros(10,16,16,max(brojZnamenki));

for i=1:10
  disp(i)
  [U1,S1,V1] = svd(unfold(permute(tenzori(i,:,:,:),[2, 3, 4, 1]),1));
  [U2,S2,V2] = svd(unfold(permute(tenzori(i,:,:,:),[2, 3, 4, 1]),2));
  [U3,S3,V3] = svd(unfold(permute(tenzori(i,:,:,:),[2, 3, 4, 1]),3));

  S=mnozenje_t_i_m(mnozenje_t_i_m(mnozenje_t_i_m(permute(tenzori(i,:,:,:),[2, 3, 4, 1]),U1',1),U2',2),U3',3);
  for j=1:brojZnamenki(i)
    matriceAlfe(i,:,:,j)=U1*S(:,:,j)*U2';
  endfor
endfor

disp('Izračunao matriceAlfe')

epsilon=inf;
odgovor=-1;
testZnamenke=dtest;
testMatrice=testzip;
tZnamenka=testZnamenke(107);
tMatrica=reshape(testMatrice(:,107),16,16)';

tMatrica

for i=1:10
  tempepsilon=inf;
  suma=0;
  for j=1:brojZnamenki(i)
    sz = size(matriceAlfe);
    Ai = reshape(matriceAlfe(i, :, :, j), sz(2), sz(3));
    z_k_j=trace(tMatrica'*Ai)/norm(Ai,'fro')^2;
    suma=suma+z_k_j*Ai;
  endfor
  tempepsilon=norm(tMatrica-suma,'fro')
  if(tempepsilon<epsilon)
    odgovor=i-1;
    epsilon=tempepsilon;
  endif
endfor
disp('Odgovor je ')
odgovor

disp('A zapravo je znamenka ')
tZnamenka

figure;
imagesc(tMatrica);
axis image off;          % square 16x16 pixels, no axes clutter
colormap(gray);          % or parula / hot / jet
colorbar;
title('tMatrica (16x16)');
