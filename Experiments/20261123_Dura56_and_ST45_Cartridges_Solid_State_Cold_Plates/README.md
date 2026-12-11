# Dura56 and ST45 cartridges on solid-state cold plates

**Date:** 2026-11-23  
**Operator:** Patryk Prezyna  
**Goal:** Characterize the two new 3D-printed cartridges, Dura56 and ST45, on the solid-state cold plates, because the compressor is no longer working properly.

## Protocol

1. Connect the system in the real-device configuration: pump, cartridge, catheter, inlet and outlet temperature sensors, and pressure sensors.
2. Place the catheter in the heated, mixed bath. Set the bath to 36°C and place one additional temperature sensor in the bath.
3. Fill the cartridge and tubing with PBS 1× (phosphate-buffered saline).
4. Run the cooling test on the solid-state cold plates. Repeat for the second cartridge (Dura56 and ST45).

## Setup

- Hardware: real-device layout — pump, cartridge, catheter, inlet and outlet temperature sensors, pressure sensors, and one bath temperature sensor.
- Cartridges under test: Dura56 and ST45, received from the 3D-printing company.
- Cooling: solid-state cold plates. The compressor is not in this test.
- Fluid: PBS 1× (phosphate-buffered saline) in the cartridge and tubing.
- Thermal boundary: catheter in a heated, mixed bath set to 36°C.
- Key setpoints still to record: plate set temperature, flow, and pump speed.
- Photo or schematic: place under `setup/`.

Prefer raw logs named `sensor_log_YYYYMMDD_HHMMSS_<condition>.csv` or `pressure_log_YYYYMMDD_HHMMSS_<condition>.csv`. Do not hand-edit `raw_data/`; regenerate analysis into `output_data/`.

## Results

- TODO: key plots from `output_data/`
- TODO: summary table (Dura56 vs ST45)
- TODO: links to the raw logs used

Commit the final result figure(s) cited here; regenerate the rest locally.

## Conclusion

- TODO: what we learned
- TODO: implications for the next design / test
- TODO: open questions or follow-ups
