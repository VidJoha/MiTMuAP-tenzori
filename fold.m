function tenzor=fold(matrica,broj,deskriptor)
  if(broj==1)
    tenzor=fold_1(matrica,deskriptor);
  elseif(broj==2)
    tenzor=fold_2(matrica,deskriptor);
  elseif(broj==3)
    tenzor=fold_3(matrica,deskriptor);
  else
    disp('Krivi broj')
  endif
end
