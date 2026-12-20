function tenzor_rezultat = mnozenje_t_i_m(tenzor,matrica,i)
  if(size(tenzor,i)!=size(matrica,2))
  size(tenzor,i);
  size(matrica,2);
    disp('Krive dimenzije')
  endif
  if(i==1)
    tenzor_rezultat = zeros(size(matrica,1),size(tenzor,2),size(tenzor,3));
  elseif(i==2)
    tenzor_rezultat = zeros(size(tenzor,1),size(matrica,1),size(tenzor,3));
  else
    tenzor_rezultat = zeros(size(tenzor,1),size(tenzor,2),size(matrica,1));
  endif

  if(i==1)
    deskriptor=size(tenzor);
    deskriptor(1)=size(matrica,1);
    tenzor_rezultat=fold_1(matrica*unfold_1(tenzor),deskriptor);
  elseif(i==2)
    deskriptor=size(tenzor);
    deskriptor(2)=size(matrica,1);
    tenzor_rezultat=fold_2(matrica*unfold_2(tenzor),deskriptor);
  elseif(i==3)
    deskriptor=size(tenzor);
    deskriptor(3)=size(matrica,1);
    tenzor_rezultat=fold_3(matrica*unfold_3(tenzor),deskriptor);
  else
    disp('Krivi broj')
  endif
end
