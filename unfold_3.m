function matrica = unfold_3(tenzor)
    dimenzija_unfolda = size(tenzor,1);
    i = size(tenzor,3);
    j = size(tenzor,2);
    matrica = zeros(i,dimenzija_unfolda*j);
    for k=1:dimenzija_unfolda
      matrica(1:i,1+(k-1)*j:j+(k-1)*j) = squeeze(tenzor(k, :, :))';
    end
end
