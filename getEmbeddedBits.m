function [B]= getEmbeddedBits(n)
fileID = fopen('EmbeddedBits.txt','r');
[B] = fscanf(fileID, '%s');
B=B(1:n);
fclose(fileID);
end