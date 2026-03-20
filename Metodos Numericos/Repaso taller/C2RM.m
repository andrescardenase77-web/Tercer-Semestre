function S = C2RM(n)
    % S = C2RM(49)
    s = 0;
    t(1)=5;
    for i = 2:n
        t(i)=t(i-1)+7;
        s = s+1/t(i);
    end
    S = s;
end