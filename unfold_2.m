function matrica = unfold_2(tenzor)
    dimenzija_unfolda = size(tenzor,3);
    i = size(tenzor,2);
    j = size(tenzor,1);
    matrica = zeros(i,dimenzija_unfolda*j);
    for k=1:dimenzija_unfolda
      matrica(1:i,1+(k-1)*j:j+(k-1)*j) = tenzor(:,:,k)';
    end
end
