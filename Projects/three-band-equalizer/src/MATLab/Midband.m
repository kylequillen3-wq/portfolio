%Code made by Kyle Quillen
%Set color for unity boost and cut
for i = 1:1:3
    if (i == 1)
        color = '#00FF00';
        Rp1 = 50000;
        Rp2 = 50000;
    elseif (i == 2)
        color = '#B8FFB8';
        Rp1 = 1000;
        Rp2 = 99000;
    elseif (i == 3)
        color = '#004700';
        Rp1 = 99000;
        Rp2 = 1000;
    end
 %Set Remaining Values
    Rlf = 25000;

    R2 = 150;

    R1 = R2;

    Rli = Rlf; 

    Rin = Rp1 + Rli;

    Rf = Rp2 + Rlf;

    C = 150e-9;

    L = 0.25;
    
    format long g;
%Comment out if showing all bands
    f = 1:.1:10000;

    w = 2 .* pi .* f;
    Z = (1i .* w .* L) ./ (1 - w.^2 .* L .* C);


%Freqency Response
    H = (Z .* (R2 + Rf) + R2.* (Rf + Rin)) ./ (Z .* (R1 + Rin) + R1 .* (Rf + Rin));
    semilogx(f, 20 * log10(abs(H)), 'Color', color);

    grid on;
    xlabel("Frequency (Hz)")
    ylabel("Magnitude (db)")

end




