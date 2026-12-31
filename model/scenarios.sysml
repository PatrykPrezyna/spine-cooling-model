// How the device is used, one use case each. The activity Define operational
// scenarios reads this file. The activity diagrams change it in place.
package Scenarios {
    private import ScalarValues::*;
    private import Project::*;
    private import Stakeholders::*;
    private import Context::*;

    use case def ClinicalCooling {
        doc /* A cooling case from the request to standby. The clinician sets a target temperature and the device adjusts the flow to reach it (design decision DD-003). */
        subject coolSpine : CoolSpine {
            perform deliverTherapy;
            perform applyAdjustment;
            perform goToStandby;
        }
        actor surgeon : Surgeon {
            perform requestCooling;
            perform placeCatheter;
            perform requestChange;
            perform endProcedure;
        }
        actor anesthesiologist : Anesthesiologist {
            perform setTargetTemperature;
            perform adjustTargetTemperature;
            perform stopTherapy;
        }
        actor patient : Patient;
        attribute changeRequested : Boolean;
        action requestCooling { doc /* The surgeon asks for therapeutic cooling for this patient. */ }
        action placeCatheter { doc /* The surgeon places, or oversees placement of, the cooling catheter in the intrathecal space. */ }
        action setTargetTemperature { doc /* The anesthesiologist enters the target CSF temperature. */ }
        action deliverTherapy { doc /* The device cools the saline, runs the loop, and adjusts the flow to hold the target temperature. */ }
        action requestChange { doc /* The surgeon asks for a different target during the case. */ }
        action adjustTargetTemperature { doc /* The anesthesiologist changes the target temperature on the screen. */ }
        action applyAdjustment { doc /* The device applies the new target. */ }
        action endProcedure { doc /* The surgeon says cooling is no longer needed. */ }
        action stopTherapy { doc /* The anesthesiologist stops therapy on the device. */ }
        action goToStandby { doc /* The device stops the loop and goes to standby. */ }
        merge beforeEnd;
        decide changeDecision;
            if changeRequested then requestChange;
            else beforeEnd;
        first start then requestCooling;
        first requestCooling then placeCatheter;
        first placeCatheter then setTargetTemperature;
        first setTargetTemperature then deliverTherapy;
        first deliverTherapy then changeDecision;
        first requestChange then adjustTargetTemperature;
        first adjustTargetTemperature then applyAdjustment;
        first applyAdjustment then beforeEnd;
        first beforeEnd then endProcedure;
        first endProcedure then stopTherapy;
        first stopTherapy then goToStandby;
        first goToStandby then done;
    }

    use case def PatientTransfer {
        doc /* Move the patient with the device. It is off, or on battery if cooling continues. Wall power and charging are restored afterwards. */
        subject coolSpine : CoolSpine {
            perform enterBatteryMode;
            perform enterChargingMode;
        }
        actor surgeon : Surgeon {
            perform decideCoolAfterTransfer;
        }
        actor anesthesiologist : Anesthesiologist {
            perform switchDeviceOff;
            perform unplugFromWall;
            perform movePatient;
            perform reconnectWallPower;
        }
        actor patient : Patient;
        attribute coolingContinues : Boolean;
        action decideCoolAfterTransfer { doc /* The surgeon decides whether cooling continues after the transfer. */ }
        action switchDeviceOff { doc /* The anesthesiologist switches the device off, because cooling will not continue. */ }
        action unplugFromWall { doc /* The anesthesiologist pulls the power plug so the device can move. */ }
        action enterBatteryMode { doc /* The device switches to battery by itself. */ }
        action movePatient { doc /* The patient is moved with the device, off or on battery. */ }
        action reconnectWallPower { doc /* The anesthesiologist plugs wall power back in. */ }
        action enterChargingMode { doc /* The device returns to charging. */ }
        merge readyToMove;
        decide transferDecision;
            if coolingContinues then unplugFromWall;
            else switchDeviceOff;
        first start then decideCoolAfterTransfer;
        first decideCoolAfterTransfer then transferDecision;
        first unplugFromWall then enterBatteryMode;
        first enterBatteryMode then readyToMove;
        first switchDeviceOff then readyToMove;
        first readyToMove then movePatient;
        first movePatient then reconnectWallPower;
        first reconnectWallPower then enterChargingMode;
        first enterChargingMode then done;
    }

    use case def OperateWithoutGroundPower {
        doc /* Therapy goes on through a loss of wall power, for at least 30 minutes, with safety monitoring still working. */
        subject coolSpine : CoolSpine {
            perform switchToBattery;
            perform continueTherapyAndMonitoring;
            perform returnToCharging;
        }
        actor mainsPower : MainsPower {
            perform loseWallPower;
            perform restoreWallPower;
        }
        actor anesthesiologist : Anesthesiologist;
        action loseWallPower { doc /* Wall power is lost, for example in a short outage. */ }
        action switchToBattery { doc /* The UPS takes over from the battery without an operator. */ }
        action continueTherapyAndMonitoring { doc /* The device keeps cooling. Safety monitoring and fail-safes stay active. */ }
        action restoreWallPower { doc /* Wall power comes back. */ }
        action returnToCharging { doc /* The device runs from wall power again and charges the battery. */ }
        first start then loseWallPower;
        first loseWallPower then switchToBattery;
        first switchToBattery then continueTherapyAndMonitoring;
        first continueTherapyAndMonitoring then restoreWallPower;
        first restoreWallPower then returnToCharging;
        first returnToCharging then done;
    }
}
