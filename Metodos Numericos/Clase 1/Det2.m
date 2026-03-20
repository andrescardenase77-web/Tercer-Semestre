function[D2] = Det2(M)
%[D2]=Det2([3 4 ;  -1 5])
[D2]=M(1,1)*M(2,2)-M(1,2)*M(2,1);
end