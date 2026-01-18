# f32c-docker

Docker environment for building f32c soft-core CPU with open-source FPGA toolchain.

## Toolchain

- **GHDL** - VHDL analysis and synthesis
- **Yosys** - RTL synthesis (with ghdl-yosys-plugin)
- **nextpnr-ecp5** - Place and route for Lattice ECP5
- **ecppack** - Bitstream generation

All tools from [oss-cad-suite](https://github.com/YosysHQ/oss-cad-suite-build).

## Quick Start

```bash
# Clone this repo
git clone https://github.com/valentt/f32c-docker.git
cd f32c-docker

# Clone f32c fork with open-source toolchain support
git clone https://github.com/valentt/f32c.git

# Build Docker image
docker-compose build

# Run build for ECP5-12F
docker-compose run --rm fpga-build bash -c "
  yosys -m ghdl synth.ys && \
  nextpnr-ecp5 --12k --package CABGA381 \
    --json f32c.json \
    --lpf ../../constraints/ulx3s_v20.lpf \
    --textcfg f32c.config \
    --timing-allow-fail && \
  ecppack --compress f32c.config f32c.bit
"

# For ECP5-85F, use --85k instead of --12k
```

## Build Output

- `f32c.json` - Synthesized netlist
- `f32c.config` - Place & route result
- `f32c.bit` - FPGA bitstream

## Programming ULX3S

```bash
# Install fujprog
# Then:
fujprog f32c.bit

# For volatile (SRAM) programming:
fujprog -j SRAM f32c.bit
```

## Target Boards

- **ULX3S** - Lattice ECP5 (12F/25F/45F/85F)

## Build Results

| FPGA | Frequency | LUTs | FFs | BRAM |
|------|-----------|------|-----|------|
| ECP5-12F | 47.51 MHz | 2575 | 1760 | 33 |
| ECP5-85F | 47.58 MHz | 2745 | 1687 | 33 |

## Links

- [f32c Project](https://github.com/f32c/f32c)
- [f32c Fork (open-source build)](https://github.com/valentt/f32c)
- [ULX3S Board](https://radiona.org/ulx3s/)
- [oss-cad-suite](https://github.com/YosysHQ/oss-cad-suite-build)

## License

Same as f32c - BSD 2-Clause
