function matrica = unfold_1(tenzor)
    dimenzija_unfolda = size(tenzor,2);
    i = size(tenzor,1);
    j = size(tenzor,3);
    matrica = zeros(i,dimenzija_unfolda*j);
    for k=1:dimenzija_unfolda
      matrica(1:i,1+(k-1)*j:j+(k-1)*j) = tenzor(:,k,:);
    end
end
