function matrica = unfold(tenzor,broj)
    if(broj==1)
      matrica = unfold_1(tenzor);
    elseif(broj==2)
      matrica = unfold_2(tenzor);
    elseif(broj==3)
      matrica = unfold_3(tenzor);
    else
      disp('Kriva dimenzija')
    endif
end

