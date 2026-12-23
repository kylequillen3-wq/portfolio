%Code by Kyle Quillen
%Set color and resistor values for unity boost and cut
for i = 1:1:3
    if (i == 1)
        color = '#FF0000';
        Rp1 = 50000;
        Rp2 = 50000;
    elseif (i == 2)
        color = '#FF8A8A';
        Rp1 = 1000;
        Rp2 = 99000;
    elseif (i == 3)
        color = '#470000';
        Rp1 = 99000;
        Rp2 = 1000;
    end
 %Set Remaining Values
    Rlf = 28000;

    R2 = 100;

    R1 = R2;

    Rli = Rlf; 

    Rin = Rp1 + Rli;

    Rf = Rp2 + Rlf;

    C = 15e-9;

    L = 0.015;
    
    format long g;

    f = 1:0.1:100000;

    w = 2 .* pi .* f;
    Z = (1i .* w .* L) ./ (1 - w.^2 .* L .* C);

    %Freqency Response
    H = (Z .* (R2 + Rf) + R2.* (Rf + Rin)) ./ (Z .* (R1 + Rin) + R1 .* (Rf + Rin));
    semilogx(f, 20 * log10(abs(H)), 'Color', color);

    grid on;
    xlabel("Frequency (Hz)")
    ylabel("Magnitude (db)")

end



