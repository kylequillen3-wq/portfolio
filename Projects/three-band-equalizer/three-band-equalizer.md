# Three-Band Equalizer

Project for my Analog Electronics class. This three-band equalizer takes in a line-level input and adjusts the gain across three separate frequency bands with a $\pm 14\text{ dB}$ target range.

- **Tools:** LTspice, MATLab, Oscilloscope, Signal Generator, Power Supply, Multimeter

## How It Works

<p align="center">
  <img src="./assets/Block%20Diagram.png" alt="Block Diagram" width="90%">
  <br>
  <em>Figure 1: System block diagram showing signal flow.</em>
</p>

### Inverter 1

This stage inverts the input so that when each band filter adjusts it, the gain follows an inverting op-amp configuration. With a non-inverting configuration, cutting the signal would be impossible because of the constant $+1$ term:

$$
A_{vo} = 1 + \frac{R_f}{R_{\text{in}}}
$$

No matter the ratio between $R_f$ and $R_{\text{in}}$, that $+1$ keeps the output magnitude greater than the input. Using an inverting configuration,

$$
A_{vo} = -\frac{R_f}{R_{\text{in}}}
$$

lets the ratio between $R_f$ and $R_{\text{in}}$ drop below $1$, making the output smaller than the input so the stage can cut as well as boost.

### Voltage Buffer

The voltage buffer ties the op-amp output directly to the inverting input and feeds the signal into the non-inverting input for unity gain. Each frequency band stage draws current even when its gain is $1$, which would otherwise load down a weak line-level source and drop the input voltage. Buffering isolates the input from the downstream stages.

### Low, Mid, and High Bands

All three bands share the same topology and differ only in component values. Each band is an inverting op-amp with adjustable gain and a parallel bypass path for frequencies outside that band. Figure 2 shows the low-band amplifier circuit.

<p align="center">
  <img src="./assets/Low-Band.png" alt="Figure 2: Low-band amplifier schematic" width="90%">
  <br>
  <em>Figure 2: Low-band amplifier circuit.</em>
</p>

A capacitor and inductor route around the op-amp from before the input to the output. The capacitor acts like a short at high frequencies and an open circuit at low frequencies, while the inductor does the opposite. In parallel, they bypass both extremes around the op-amp so only the band blocked by both components sees gain or cut.

The op-amp itself uses a $100\text{ k}\Omega$ potentiometer split at its wiper (node 2): node 1 to node 2 forms $R_{\text{in}}$, and node 2 to node 3 forms $R_f$. Two equal limit resistors sit before and after the potentiometer so turning it all the way to one end never sets $R_{\text{in}} = 0$ and clips the output. Each band uses different limit resistor values to account for its LC network impedance and hold the boost/cut range to $\pm 14\text{ dB}$.

Because practical inductors above $0.25\text{ H}$ are bulky and hard to source, the mid and low bands replace physical inductors with Generalized Impedance Converters (GICs) built from op-amps, resistors, and capacitors.

For each band amplifier (referencing Figure 2), the transfer function is:

$$
H(s) = \frac{(sL - \omega^2 C L)(R_2 + R_{lf} + R_{p2}) + R_2(R_{p1} + R_{p2} + R_{li} + R_{lf})}{(sL - \omega^2 C L)(R_1 + R_{li} + R_{p1}) + R_1(R_{p1} + R_{p2} + R_{li} + R_{lf})}
$$

From this expression, the center frequency is:

$$
f_c = \frac{1}{2\pi\sqrt{LC}}
$$

The stage behaves as a bandpass boost when $R_{p2} > R_{p1}$ and a bandstop cut when $R_{p1} > R_{p2}$.

### Inverting Summer

The inverting summer combines the outputs from all three bands without reintroducing the non-inverting $+1$ offset. Because the signal is inverted once at Inverter 1 and again inside each band stage, all three band outputs arrive in phase—and each one still carries a copy of the dry signal. Summing all three directly adds three copies of the unaffected signal together. To cancel the two extra copies, the summer also takes the inverted input from Inverter 1 at a gain of $2$ (using an input resistor half the value of the feedback resistor, while each band uses a resistor equal to the feedback resistor).

### Inverter 2

Because the summer inverts the combined signal, this final inverting stage flips it once more so the output is back in phase with the original input.

## Simulation

### MATLab: Calculated Response
Matlab was used to graph the calculated frequency response for each band. The following shows the responses for each band, Red being high band, green being mid band, and blue being low band. Dark colors are for max cut and Light colors are for max boost.

<p align="center">
  <img src="./assets/mlall.png" alt="Figure 3.1: Matlab Generated Frequency Response for all bands" width="90%">
  <br>
  <em>Figure 3.1: Matlab Generated Frequency Response for all bands.</em>
</p>

<p align="center">
  <img src="./assets/mllow.png" alt="Figure 3.2: Matlab Generated Frequency Response for low band" width="90%">
  <br>
  <em>Figure 3.2: Matlab Generated Frequency Response for low bands</em>
</p>

<p align="center">
  <img src="./assets/mlmid.png" alt="Figure 3.3: Matlab Generated Frequency Response for mid band" width="90%">
  <br>
  <em>Figure 3.3: Matlab Generated Frequency Response for mid bands</em>
</p>

<p align="center">
  <img src="./assets/mlhigh.png" alt="Figure 3.4: Matlab Generated Frequency Response for high band" width="90%">
  <br>
  <em>Figure 3.4: Matlab Generated Frequency Response for high bands</em>
</p>

## Results & What's Next

Add your measured center frequencies, max boost/cut readings from the oscilloscope or LTspice AC sweep, and any revisions planned for the next build.
