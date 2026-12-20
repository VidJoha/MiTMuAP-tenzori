load azip % 16 x 16 bitmape vekorizirane u 256 x 1 stupce od A
load dzip % dzip(i) = j <=> i-stupac od A sadrzi znamenku j
load dtest
load testzip
A = azip ;
D = dzip ;

testZnamenke = dtest;
testMatrice  = testzip;

brojZnamenki = zeros(10,1);
for i=1:1707
  brojZnamenki(D(i)+1)+=1;
endfor
disp('Popisao sve znamenke')

tenzori = zeros(10,16,16,max(brojZnamenki));

upisaneZnamenke = zeros(10,1);
for i=1:1707
  tenzori(D(i)+1,:,:,upisaneZnamenke(D(i)+1)+1)=reshape(A(:,i),16,16)';
  upisaneZnamenke(D(i)+1)+=1;
endfor
disp('Napravio tenzore za svaku znamenku')

cache_file = 'cache_znamenke.mat';

if exist(cache_file, 'file')
  disp('Matrice Alfe već postoje, loadam ih iz cachea')
  load(cache_file,'matriceAlfe');
else
  matriceAlfe=zeros(10,16,16,max(brojZnamenki));
  for i=1:10
    disp(i)
    [U1,S1,V1] = svd(unfold(permute(tenzori(i,:,:,1:upisaneZnamenke(i)),[2, 3, 4, 1]),1));
    [U2,S2,V2] = svd(unfold(permute(tenzori(i,:,:,1:upisaneZnamenke(i)),[2, 3, 4, 1]),2));
    [U3,S3,V3] = svd(unfold(permute(tenzori(i,:,:,1:upisaneZnamenke(i)),[2, 3, 4, 1]),3));

    S=mnozenje_t_i_m(mnozenje_t_i_m(mnozenje_t_i_m(permute(tenzori(i,:,:,1:upisaneZnamenke(i)),[2, 3, 4, 1]),U1',1),U2',2),U3',3);
    for j=1:upisaneZnamenke(i)
      matriceAlfe(i,:,:,j)=U1*S(:,:,j)*U2';
    endfor
  endfor

  save(cache_file,'matriceAlfe','-v7');

  disp('Izračunao i spremio matriceAlfe')

end


testZnamenke=dtest;
testMatrice=testzip;

kolikoZnamenki=10;
odkudPocet=150;

tZnamenka=testZnamenke(odkudPocet+1:odkudPocet+kolikoZnamenki);
tMatrica=zeros(16,16,kolikoZnamenki);

for i=1:kolikoZnamenki
  tMatrica(:,:,i)=reshape(testMatrice(:,odkudPocet+i),16,16)';
endfor
odgovori=-ones(kolikoZnamenki,1);

kk = 50;

for k=1:kolikoZnamenki
  odgovor=-1;
  epsilon=inf;
  Z = tMatrica(:,:,k);
  for i=1:10
    suma = zeros(16,16);
    for j=1:min(kk, upisaneZnamenke(i))
      Ai = reshape(matriceAlfe(i,:,:,j), 16, 16);
      nA = norm(Ai,'fro');
      if nA < 1e-10, continue; endif
      suma = suma + (trace(Z'*Ai)/nA^2)*Ai;
    endfor
    tempepsilon = norm(Z-suma,'fro');
    if tempepsilon < epsilon
      odgovor = i-1;
      epsilon = tempepsilon;
    endif
  endfor
  odgovori(k) = odgovor;
endfor

disp('Odgovori su ')
odgovori

disp('A točna rješenja su ')
tZnamenka

tocniOdgovori=0;

for i=1:kolikoZnamenki
  if(odgovori(i)==tZnamenka(i))
    tocniOdgovori+=1;
  endif
endfor

disp('Postotak točnosti')
postotak=tocniOdgovori/kolikoZnamenki

figure;
for k = 1:kolikoZnamenki
  tMatrica = reshape(testMatrice(:, k+odkudPocet), 16, 16)';

  subplot(2, 5, k);
  imagesc(tMatrica);
  axis image off;
  title(sprintf('y = %g', testZnamenke(k)));
end

