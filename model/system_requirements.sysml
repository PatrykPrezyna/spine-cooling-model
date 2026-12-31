// What the system shall do, each traced to a stakeholder need. The activity
// Define system requirements reads and changes this file in place. Edits by
// hand are kept.
package SystemRequirements {
    private import RequirementDerivation::*;
    private import Project::*;
    private import Stakeholders::*;
    private import StakeholderNeeds::*;

    requirement def SystemRequirement {
        doc /* An observable property of the system of interest, derived from a stakeholder need. */
        subject system : CoolSpine;
    }

    requirement <'REQ-CP-001'> PeakCoolingPower : SystemRequirement {
        subject system : CoolSpine;
        doc /* The CoolSpine shall remove heat at a peak rate of at least 250 W. */
        attribute kind = "performance";
        attribute metric = "Peak cooling power";
        attribute unit = "W";
        attribute marginal = "250";
        attribute rationale = "From the sponsor's animal studies and modeling. It sizes the cooling module. Up to 500 W more is acceptable.";
    }

    #derivation connection {
        end #original ::> LocalizedNeuroprotection;
        end #derive ::> PeakCoolingPower;
    }

    requirement <'REQ-CP-002'> SteadyStateCoolingPower : SystemRequirement {
        subject system : CoolSpine;
        doc /* While therapy is running, the CoolSpine shall remove heat at a continuous rate of at least 150 W. */
        attribute kind = "performance";
        attribute metric = "Continuous cooling power";
        attribute unit = "W";
        attribute marginal = "150";
        attribute rationale = "Same study basis as the peak power. It is the continuous duty of the cooling module and the loop. Up to 300 W more is acceptable.";
    }

    #derivation connection {
        end #original ::> LocalizedNeuroprotection;
        end #derive ::> SteadyStateCoolingPower;
    }

    requirement <'REQ-CP-003'> OperationWithoutGroundPower : SystemRequirement {
        subject system : CoolSpine;
        doc /* If wall power is lost, then the CoolSpine shall keep operating for at least 30 minutes. */
        attribute kind = "performance";
        attribute metric = "Operating time without wall power";
        attribute unit = "min";
        attribute marginal = "30";
        attribute verificationMethod = "test";
        attribute successCriterion = "The device is still operating 30 minutes after supply mains are disconnected (VER-CP-003).";
        attribute rationale = "Covers moving the patient and a short outage. Aligned with clinical practice and IEC 60601-2-24. Up to 60 minutes more is acceptable.";
    }

    #derivation connection {
        end #original ::> FollowPatientThroughCare;
        end #derive ::> OperationWithoutGroundPower;
    }

    requirement <'REQ-CP-004'> PortableFormFactor : SystemRequirement {
        subject system : CoolSpine;
        doc /* The CoolSpine shall be movable between rooms together with the patient. */
        attribute kind = "constraint";
        attribute rationale = "Drives packaging, weight, and cable layout. No size or weight limit is set yet.";
    }

    #derivation connection {
        end #original ::> CompactMobileFootprint;
        end #derive ::> PortableFormFactor;
    }

    #derivation connection {
        end #original ::> FollowPatientThroughCare;
        end #derive ::> PortableFormFactor;
    }

    requirement <'REQ-CP-005'> OperatingPressure : SystemRequirement {
        subject system : CoolSpine;
        doc /* While the saline loop is running, the CoolSpine shall keep the loop pressure between 13 PSI and 25 PSI. */
        attribute kind = "performance";
        attribute metric = "Saline loop pressure";
        attribute unit = "PSI";
        attribute rationale = "Nominal 15 PSI, minus 2 and plus 10 PSI. Sized for the catheter design.";
    }

    #derivation connection {
        end #original ::> ReliableCatheterInterface;
        end #derive ::> OperatingPressure;
    }

    requirement <'REQ-CP-006'> MaximumFlowRate : SystemRequirement {
        subject system : CoolSpine;
        doc /* The CoolSpine shall limit the saline flow to at most 50 mL/min. */
        attribute kind = "performance";
        attribute metric = "Saline flow";
        attribute unit = "mL/min";
        attribute marginal = "50";
        attribute criticality = "safety";
        attribute rationale = "A hard ceiling that protects the catheter and the patient. The software and the pump both enforce it.";
    }

    #derivation connection {
        end #original ::> ReliableCatheterInterface;
        end #derive ::> MaximumFlowRate;
    }

    requirement <'REQ-CP-007'> AppropriateUserInterface : SystemRequirement {
        subject system : CoolSpine;
        doc /* The CoolSpine shall provide a touch user interface that complies with IEC 60601-1. */
        attribute kind = "interface";
        attribute criticality = "regulation";
        attribute rationale = "The anesthesiologist operates it under operating room conditions, including alarms and labels.";
    }

    #derivation connection {
        end #original ::> ClinicianAdjustableControl;
        end #derive ::> AppropriateUserInterface;
    }

    requirement <'REQ-CP-008'> SafetyMonitoringAndFailSafes : SystemRequirement {
        subject system : CoolSpine;
        doc /* If an unsafe condition occurs, then the CoolSpine shall raise an alarm and fail safe as IEC 60601-1-8 and IEC 60601-1-10 require. */
        attribute kind = "function";
        attribute criticality = "safety";
        attribute rationale = "Covers sensor faults, pressure trips, and loss of control, not only the normal case.";
    }

    #derivation connection {
        end #original ::> OperationalSafetyMonitoring;
        end #derive ::> SafetyMonitoringAndFailSafes;
    }

    #derivation connection {
        end #original ::> ContinuousTemperatureMonitoring;
        end #derive ::> SafetyMonitoringAndFailSafes;
    }

    requirement <'REQ-CP-009'> UncalibratedTemperatureAccuracy : SystemRequirement {
        subject system : CoolSpine;
        doc /* The CoolSpine shall measure temperatures from 30 °C to 36 °C with an error below 0.2 °C without calibration. */
        attribute kind = "performance";
        attribute metric = "Temperature measurement error";
        attribute unit = "°C";
        attribute marginal = "0.2";
        attribute rationale = "The range is the CSF target band the clinician holds. It applies to every temperature sensor.";
    }

    #derivation connection {
        end #original ::> LocalisedSpinalHypothermia;
        end #derive ::> UncalibratedTemperatureAccuracy;
    }

    #derivation connection {
        end #original ::> LocalizedNeuroprotection;
        end #derive ::> UncalibratedTemperatureAccuracy;
    }

    requirement <'REQ-CP-010'> TemperatureSensorSize : SystemRequirement {
        subject system : CoolSpine;
        doc /* The CoolSpine shall use temperature sensors smaller than 0.5 mm in their largest dimension. */
        attribute kind = "constraint";
        attribute rationale = "A sensor must sit in the catheter or the saline path without blocking the flow.";
    }

    #derivation connection {
        end #original ::> ReliableCatheterInterface;
        end #derive ::> TemperatureSensorSize;
    }

    requirement <'REQ-CP-011'> CommonTemperatureSensorTechnology : SystemRequirement {
        subject system : CoolSpine;
        doc /* The CoolSpine shall use the same sensing technology for all its temperature sensors. */
        attribute kind = "constraint";
        attribute rationale = "Readings at the reservoir, the catheter, and the heat exchanger are then comparable on one readout path.";
    }

    #derivation connection {
        end #original ::> ContinuousTemperatureMonitoring;
        end #derive ::> CommonTemperatureSensorTechnology;
    }

    requirement <'REQ-CP-012'> AssemblyTemperatureResilience : SystemRequirement {
        subject system : CoolSpine;
        doc /* When its temperature sensors have been exposed to 230 °C during assembly, the CoolSpine shall still meet REQ-CP-009. */
        attribute kind = "constraint";
        attribute rationale = "Soldering and joining expose the sensors to this temperature.";
    }

    #derivation connection {
        end #original ::> SensorsSurviveAssembly;
        end #derive ::> AssemblyTemperatureResilience;
    }

    requirement <'REQ-CP-014'> HoldTargetTemperature : SystemRequirement {
        subject system : CoolSpine;
        doc /* When the anesthesiologist sets a target CSF temperature, the CoolSpine shall control the cooling to reach and hold that temperature. */
        attribute kind = "function";
        attribute rationale = "Proposed on 2026-12-31 from design decision DD-003 (temperature-based control). To be confirmed by the team.";
    }

    #derivation connection {
        end #original ::> ClinicianAdjustableControl;
        end #derive ::> HoldTargetTemperature;
    }

    requirement <'REQ-CP-015'> DisplayTemperatures : SystemRequirement {
        subject system : CoolSpine;
        doc /* While therapy is running, the CoolSpine shall display the CSF, saline, and heat exchanger temperatures continuously. */
        attribute kind = "function";
        attribute rationale = "Proposed on 2026-12-31 from UN-CS-006, which no requirement covered fully. To be confirmed by the team.";
    }

    #derivation connection {
        end #original ::> ContinuousTemperatureMonitoring;
        end #derive ::> DisplayTemperatures;
    }

    requirement <'REQ-CP-016'> SalineIsolatedFromCsf : SystemRequirement {
        subject system : CoolSpine;
        doc /* The CoolSpine shall keep the saline coolant isolated from the CSF. */
        attribute kind = "constraint";
        attribute criticality = "safety";
        attribute rationale = "Proposed on 2026-12-31 from UN-CS-005 and the project charter. To be confirmed by the team.";
    }

    #derivation connection {
        end #original ::> ReliableCatheterInterface;
        end #derive ::> SalineIsolatedFromCsf;
    }

    comment DeferredUNCS011 about DesignVerificationEvidence /* Deferred: Met by the design verification records in verification.sysml, not by a property of the device. */
}
