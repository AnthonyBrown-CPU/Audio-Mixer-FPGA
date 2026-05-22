# Audio Mixer V1

A digital audio mixer built as a university final year project, using a Terasic DE0-SoC-Nano FPGA development board. The project produced a working prototype and a more ambitious final board design that was never fabricated.

![Prototype PCB](assets/protoboard.png)

---

## Background

The project originated from frustration with Windows audio source switching — constantly switching between audio sources manually with no good hardware solution available. The scope expanded from a simple desktop audio router into a full-featured multi-input digital mixer to meet university final project requirements.

The project was completed during COVID-19, which reduced the presentation requirements to a prototype and written report rather than a live demonstration. The audio quality issues discovered during development were not resolved before submission.

---

## Architecture

Audio mixing is performed in the FPGA fabric of the Cyclone V SoC. The ARM Cortex-A9 HPS runs embedded Linux and handles higher-level tasks: accepting commands over SSH, controlling the FPGA state via memory-mapped I/O, and providing a network audio path for streaming audio from a PC into the mixer.

![System Design](assets/system-design.png)

![System Connection Diagram](assets/connection-layout.png)

```
Analog Input → ADC (PCM1808, I2S) → FPGA Fabric (Mixer, Gain) → DAC (PCM1748, I2S) → Analog Output
                                           ↕
                               HPS (ARM Cortex-A9, Linux)
                                           ↕
                              Network / SSH / ESP32 Bluetooth
```

### I2S Clock Configuration

A dedicated PLL1705 clock generator IC was used instead of FPGA-generated clocks — the DE0-SoC FPGA clocks introduced too much jitter for audio.

| Signal | Frequency |
|--------|-----------|
| SCKI   | 12.288 MHz |
| BCK    | 3.072 MHz |
| LRCK   | 98 kHz |

### Verilog Modules

| File | Description |
|------|-------------|
| `I2S_RECV.v` | I2S receiver — reads audio samples from ADC |
| `I2S_SEND.v` | I2S transmitter — writes audio samples to DAC |
| `MIXER_6.v` | 6-channel digital mixer |
| `MIXER_COEFFICENTS.v` | Mixing coefficient store (controls per-channel gain) |
| `ADC_FRAME_BUFFER.v` | Frame buffer for incoming ADC samples |
| `SF_AUDIO_BUFFER.v` | Single-frame audio buffer |
| `Audio_Sample_Clock.v` | Audio sample clock divider |
| `DeBounce.v` | Input debounce |

Volume gain is applied using the `*` operator in Verilog — no dedicated DSP chip required for simple multiplication.

### ARM C

C code running on the Cortex-A9 HPS handles FPGA communication via memory-mapped I/O and the network audio path.

---

## Prototype (Built and Tested)

The working prototype proved the core concept: I2S audio in, digital mixing in FPGA fabric, I2S audio out.

### Hardware

| Component | Part | Notes |
|-----------|------|-------|
| FPGA / SBC | Terasic DE0-SoC | Cyclone V SoC — FPGA fabric + ARM Cortex-A9 HPS running Linux |
| ADC | PCM1808 | 24-bit stereo I2S input |
| DAC | PCM1748 | I2S output |
| Clock | PLL1705 | Dedicated I2S clock generation IC |
| Output amp | INA105 | Differential amp — converts DAC differential output to single-ended |
| Negative supply | Charge pump (−5V) | Required for INA105 rail-to-rail operation |

**Inputs:** 2× 3.5mm 
**Outputs:** 2× 3.5mm

### PCB

Custom designed in Altium Designer (PROTOBOARD V1.7). Two boards were produced. Designed to interface with the DE0-SoC-Nano via GPIO headers.

Notable design decisions:

- **Two output filter topologies** — both output jacks were populated with different filter types simultaneously to compare: one with an active reconstruction filter (op-amp based), one with a passive RC filter
- **0Ω bypass resistors** on filter stages to allow bypassing individual stages during debugging
- **Trim potentiometers** on outputs for adjustable gain
- **Zener diodes** on inputs for over-voltage protection
- **Header switches** per input for manually selecting I2S left/right channel routing
- **Extensive debug headers** throughout for oscilloscope/logic analyser access
- **Dual decoupling** (10µF + 0.1µF) on all ADC/DAC supply pins

### Network Audio Test Path

A network audio path was implemented to test multi-source mixing:

1. One audio source enters via 3.5mm jack
2. A second source is streamed from a PC via a Python script reading a `.wav` file and sending raw PCM over the network
3. The HPS receives the stream and passes PCM data to the FPGA via the I2S link
4. FPGA mixes both sources and outputs to the 3.5mm jack

**Notable bug:** Several weeks were spent debugging screeching, distorted output. The root cause was the Python script sending PCM bytes in the wrong endian order — correct-looking data that sounded completely wrong. Identified after systematically oscilloscope-debugging each stage in the chain individually.

---

## Final Board Design (Designed, Never Fabricated)

A more ambitious board was designed in Altium but never fabricated — insufficient time remained after resolving the prototype issues. The power supply problem identified in the prototype was not solved, so the final board would have had the same audio quality issues if built.

![Panel Layout](assets/panel-layout.png)

| Aspect | Prototype | Final Board |
|--------|-----------|-------------|
| Inputs | 2× 3.5mm | XLR (mic + line), 6.35mm, RCA, 3.5mm, network, Bluetooth |
| Outputs | 2× 3.5mm | XLR, 6.35mm, RCA, 3.5mm, network, Bluetooth, S/PDIF |
| Mic preamp | — | INA818 instrumentation amp |
| Display | — | Newhaven NHD-0216K1Z 2×16 LCD |
| Fabricated | Yes | No |

---

## Known Issues

### Audio Quality (Primary Failure)

The entire analog audio circuit was powered from the DE0-SoC digital supply rail — no separation between analog and digital power. The DE0-SoC is a high-power device with significant switching noise from the FPGA fabric, DDR memory, Ethernet PHY, and onboard regulators. This noise coupled directly into the audio signal chain, producing audible noise and degraded audio quality significant enough to cause headaches during testing.

All the careful analog design — two-stage filtering, differential amps from the datasheet recommended circuit, decoupling capacitors — was undermined entirely by the power supply.

### PCB Footprint Error (3.5mm Jacks)

The 3.5mm jack footprints were missing the panel cutout for the jack body, causing the jacks to sit above the PCB surface rather than flush. Resolved by drilling out the PCB manually with a drill press. A subsequent shorting issue was discovered and fixed — the jack ground shield was shorting the GND and 5V planes together due to the improvised machining.

### Partial Ground Plane

A ground plane was implemented for the audio input section only. The rest of the board had no ground plane.

---

## Lessons Learned

- **Separate analog and digital power** — the DE0-SoC is an extremely noisy power source; no amount of filtering compensates for a dirty supply rail
- **Full ground plane separation** (analog vs digital, connected at a single star point) is essential for audio PCB design
- **Panel mount connector footprints** must include the correct board cutout geometry
- **Dedicated clock ICs** for I2S are worth the extra component — FPGA-generated clocks introduce jitter
- **Endianness** — always verify byte order when transmitting binary data over a network
- **A partial ground plane is better than none**, but not a substitute for proper analog/digital separation

---

## Superseded By

**Audio Mixer Prototype V2** — addresses the power supply and ground plane issues from V1, with a simpler processor (ESP32-S3 replacing the DE0-SoC), SMD construction, dedicated low-noise LDO for the analog section, and cleaner overall analog design.
