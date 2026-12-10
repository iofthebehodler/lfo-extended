# LFO Extended

Alternative graphical interface for Faust's [LFO pack](https://github.com/LaP0573/open-field-packs/tree/main/lfo) for the Teenage Engineering OP-1 Field, running [open-field](https://github.com/LaP0573/open-field). Retains the four-LFO architecture and replaces the original UFO graphics with vertically scrolling modulation displays.

**[Download LFO Extended v111 — lfo.pack](https://github.com/iofthebehodler/lfo-extended/raw/refs/heads/main/dist/lfo.pack)**

## Screenshots

![TREMOLO, VALUE, RANDOM, VELOCITY](screenshots/lfo-v111-overview-a.webp)

![MIDI, ELEMENT, VALUE, RANDOM](screenshots/lfo-v111-overview-b.webp)


## Version 111

- VALUE and TREMOLO: rate-dependent oscillating waveforms, scaled to fit their lanes.
- RANDOM: continuously scrolling stepped visualization independent of note activity; illustrative rather than an exact readout of individual audio voices.
- ELEMENT: scrolling captured source values with source-specific display gains (initial synth-mode capture implementation).
- VELOCITY: centered ribbon holding the most recent note-on level (initial synth-mode capture implementation).
- MIDI: four adjacent bands showing received CC 1–4, each in a different shade of the encoder color.

## Installation

Download the compiled pack above. No compilation is required.

Requires compatible open-field firmware and base.pack. Development used OP-1 Field OS 1.7.3; other firmware versions have not been verified. The internal pack name is `lfo`: this is a replacement for the original LFO pack, not an additional pack to install beside it.

Back up the existing pack, replace it with the downloaded `lfo.pack` in the device's packs folder, and restart. See the [open-field documentation](https://github.com/LaP0573/open-field) for installation and recovery.

Unofficial modification. Not affiliated with or endorsed by Teenage Engineering. Use custom firmware and packs at your own risk.

## Building from source

This repository is a source overlay, not a standalone SDK or a complete copy of open-field-packs. The original LFO baseline was version 13; the exact upstream commit and SDK revision have not been pinned. A compatible upstream checkout and toolchain are required. See [upstream build documentation](https://github.com/LaP0573/open-field-packs/blob/main/BUILDING.md).

Expected directory layout:

```
op1-development/
  open-field/         # upstream SDK and toolchain
  LFO/
    build_lfo.sh
    open-field-packs/ # upstream checkout with the overlay applied
```

Apply the overlay to the upstream checkout without removing its other required files. From the LFO directory run `bash build_lfo.sh`. Expected output: `versions/v111/lfo.pack`. The script invokes the upstream build process, which may also build unrelated packs; only the LFO output is intended for this project.

The source overlay includes artwork, build definitions and a development changelog. The uploaded binary was compiled by the project owner; an independent reproducible build has not been established.

## Credits and license

Original LFO and open-field implementation: Faust (LaP0573) and the [open-field contributors](https://github.com/LaP0573/open-field-packs/blob/main/CREDITS.md). Alternative graphics and display changes: iofthebehodler, developed with AI assistance.

Distributed under the [MIT license](LICENSE), retaining the upstream copyright and permission notice. No ownership of Teenage Engineering firmware is asserted.
