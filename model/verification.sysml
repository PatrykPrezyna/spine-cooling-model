// Design verification (ISO 13485 7.3.6, 21 CFR 820.30(f)): objective evidence
// that a design output meets a design input. Not design validation, which
// shows that the device meets the user need in clinical use. Written by hand.
package Verification {
    private import Project::*;
    private import SystemRequirements::*;

    verification def <'VER-CP-003'> InternalElectricalPowerSourceOperatingTime {
        doc /* Test. Pass if the device is still operating 30 minutes after supply mains are disconnected, running from the backup battery. The bench run of 2026-11-17 ran for 72 minutes, with a restart during the run and without tubing or cartridge. Repeat it without a restart and with both installed. */
        subject device : CoolSpine;
        objective {
            verify 'REQ-CP-003';
        }
    }
}
