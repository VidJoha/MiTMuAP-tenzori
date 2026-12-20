x = [1,2,3,4,5,6,7,8];
tenzor = reshape(x,2,2,2);
deskriptor=size(tenzor);
disp('Matrica')
matrica = unfold(tenzor,3)
disp('Tenzor')
tenzor2 = fold(matrica,3,deskriptor)
