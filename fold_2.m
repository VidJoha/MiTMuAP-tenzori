function tenzor=fold_2(matrica,deskriptor)

  if(size(matrica,1)!=deskriptor(2) | size(matrica,2)!=deskriptor(1)*deskriptor(3))
    disp('Krive dimenzije')
  endif

  l=deskriptor(1);
  m=deskriptor(2);
  n=deskriptor(3);
  tenzor=zeros(l,m,n);

  for i=0:n-1
    tenzor(:,:,i+1)=matrica(:,1+i*l:l+i*l)';
  endfor
end
