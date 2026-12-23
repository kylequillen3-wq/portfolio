# Three Band Equalizer

Project for my analog Electronics Class. Three band equalizer takes in a line level input and allows you to adjust the gain for three separate frequency bands.

- LT-Spice, Ossiclisope, Signal Generator, Power Supply, Multi-Meter

## How it works

<p align="center">
  <img src="./assets/Block%20Diagram.png" alt="Block Diagram" width="90%">
  <br>
  <em>System block diagram showing signal flow.</em>
</p>


## Inverter 1: 

This stage inverts the input so that when it is adjusted by each band filter, the gain can follow that of an inverting op amp. If we used a non inverting configuration it would be impossible to cut the signal, we could only boost the relationship of a non inverting amplifier introducing a constant. 

					
$$
A_{vo} = 1 + \frac{R_f}{R_{\text{in}}}
$$



No matter the relationship between Rf and Rin, the plus one ensures that no matter what the output is always greater than the output. If we use an inverting configuration, 

$$
A_{vo} = -\frac{R_f}{R_{\text{in}}}
$$

then the ratio between Rf and Rin would allow for values of the gain to be less than 1. Allowing for the output to be less than the input, which would effectively act as our cut.
Voltage Buffer: The voltage buffer consists of an op amp with the output tied to the inverting input, and the input voltage going straight into the non inverting input which makes the gain equal to one. This allows for our input signal to be unaffected by any components later down the line.
Each frequency band stage pulls current even when their gain is exactly one. This signal is naturally already pretty weak, so when each band is loading it, it causes the input voltage to drop. This voltage buffer strengthens the signal so that there isn’t any loading effect on the signal.



## Low, Mid and High Band: 
All three bands work exactly the same just with different values.
Each band is effectively an Op amp with adjustable gain and a bypass line for unwanted frequencies.
In Figure 2 the circuit for the high band amplifier is shown

<p align="center">
  <img src="./assets/Low-Band.png" alt="Figure 2" width="90%">
  <br>
  <em>Figure 2: the circuit for the high band amplifier is shown</em>
</p>


The core idea is that the capacitor and inductor routes from before the input of the op amp and to the output of the opamp. For the capacitor it allows high frequencies through because it is effectively a short circuit; while for low frequencies, it acts as an open circuit, which forces the signal to take the route through the op amp. The inductor acts very similarly, for high frequencies it acts as an open circuit forcing the circuit to go through the opamp, and for low frequencies acts as a short circuit so the signal bypasses the opamp.  With these in parallel it makes the opamp only affect the band of frequencies that is blocked by both the capacitor and inductor.


The remainder of the op amp circuit acts as any normal inverting configuration. A 100k ohm potentiometer is placed so that from node 1 to node 2 acts as Rin and from node 2 to node 3 acts as Rf, node 2 is then routed to the inverting input of the opamp. Therefore for this use case, the potentiometer is modeled as two resistors. For and after the potentiometer two equal value resistors are placed in order to limit the gain of the op amp. If the potentiometer is turned all the way in a certain direction to make Rf = 100k ohms and Rin = 0, this would theoretically cause the circuit to have infinite gain, causing the signal to clip on the output. The main goal is to make the magnitude of the maximum and minimum gain to be 14 db, therefore the values of the resistors differ for each band due to each IC filter having different impedances.
The inductance values for the Mid and Low band were both very high in order to have the proper cutoff frequencies. This isn’t practical for a real system because any inductor above .25 H is hard to get and is quite large. In order to compensate for this, we used a General Impedance converter, which allowed us to simulate the response of an inductor with just op amps and capacitors.  


## Inverting Summer: 
The inverting summer takes the input from all the Bands and adds them together. This summer is put in an inverting configuration to avoid the same constant problem presented for the band amplifiers. Since the signal was inverted at the beginning of circuit, and then inverted again from the band amplifiers, each band amplifier's output should be in phase. Each band amplifier still has part of the original signal within it, so if we just added each output together, the parts of the signal that are unaffected by the band amplifiers combine making it so they have constructive interference. In order to account for this, we all take the original inverted input and add it with a gain of 2 to the summer, which will add enough destructive interference to cancel out the constructive interference. In order to do this we just make it so each resistor present in the summer is the same as the feedback resistor, except for the inverted input, which would have a resistor that is half the value of the feedback resistor.

## Inverter 2: 
This inverter exists due to the output of the summer being inverted. This takes the signal and inverts it back so that it is now in phase with the original signal


Stage-by-stage operation. For each band, describe the filter type, the cutoff or center frequency, and the gain. Example of how to present an equation:
For each band amplifier the Transfer function is as shown below, please reference figure 2 for corresponding components


$$
H(s) = \frac{(sL_1 - \omega^2 C L)(R_2 + R_{lf} + R_{p2}) + R_2(R_{p1} + R_{p2} + R_{li} + R_{lf})}{(sL_1 - \omega^2 C L)(R_1 + R_{li} + R_{p1}) + R_1(R_{p1} + R_{p2} + R_{li} + R_{lf})}
$$

From this equation, the center frequency can be derived to be the following:

$$
f_c = \frac{1}{\sqrt{LC}}
$$

This response follows that as a band pass when Rp2 > Rp1 and a band stop when Rp1 > Rp2




## Results & what's next

