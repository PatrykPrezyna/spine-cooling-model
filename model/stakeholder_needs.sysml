// What each stakeholder needs. The activity Define stakeholder needs reads and
// changes this file in place. Edits by hand are kept.
package StakeholderNeeds {
    private import Project::*;
    private import Stakeholders::*;

    requirement def StakeholderNeed {
        doc /* A need stated by one stakeholder, before it is turned into a system requirement. */
        subject system : CoolSpine;
    }

    requirement <'UN-CS-002'> LocalizedNeuroprotection : StakeholderNeed {
        subject system : CoolSpine;
        doc /* The patient needs the spinal tissue cooled during an ischemic injury, with the CSF between 30 °C and 36 °C, while the rest of the body stays normothermic. */
        stakeholder patient : Patient;
    }

    requirement <'UN-CS-001'> LocalisedSpinalHypothermia : StakeholderNeed {
        subject system : CoolSpine;
        doc /* The surgeon needs a safe, rapidly deployable, precise way to induce localized hypothermia in the spinal cord. */
        stakeholder surgeon : Surgeon;
    }

    requirement <'UN-CS-004'> ClinicianAdjustableControl : StakeholderNeed {
        subject system : CoolSpine;
        doc /* The anesthesiologist needs to fine-tune the CSF temperature during the procedure, because a fixed cooling setting does not suit every patient. */
        stakeholder anesthesiologist : Anesthesiologist;
    }

    requirement <'UN-CS-006'> ContinuousTemperatureMonitoring : StakeholderNeed {
        subject system : CoolSpine;
        doc /* The anesthesiologist needs to see the temperature at the critical points of the system at all times, to know that cooling works safely. */
        stakeholder anesthesiologist : Anesthesiologist;
    }

    requirement <'UN-CS-007'> FollowPatientThroughCare : StakeholderNeed {
        subject system : CoolSpine;
        doc /* The anesthesiologist needs the device to follow the patient from surgery into recovery, including in an emergency. */
        stakeholder anesthesiologist : Anesthesiologist;
    }

    requirement <'UN-CS-008'> CompactMobileFootprint : StakeholderNeed {
        subject system : CoolSpine;
        doc /* The anesthesiologist needs a footprint small enough for operating rooms, ICUs, patient transport. */
        stakeholder anesthesiologist : Anesthesiologist;
    }

    requirement <'UN-CS-009'> OperationalSafetyMonitoring : StakeholderNeed {
        subject system : CoolSpine;
        doc /* The anesthesiologist needs unsafe conditions to be visible, with the device failing safe when one occurs. */
        stakeholder anesthesiologist : Anesthesiologist;
    }

    requirement <'UN-CS-005'> ReliableCatheterInterface : StakeholderNeed {
        subject system : CoolSpine;
        doc /* The catheter supplier needs a reliable connection to the multi-lumen catheter, with the closed saline loop isolated from the CSF. */
        stakeholder catheterSupplier : CatheterSupplier;
    }

    requirement <'UN-CS-011'> DesignVerificationEvidence : StakeholderNeed {
        subject system : CoolSpine;
        doc /* The regulatory authority needs objective evidence that each design output meets its design input. */
        stakeholder regulatoryAuthority : RegulatoryAuthority;
    }

    requirement <'UN-CS-010'> SensorsSurviveAssembly : StakeholderNeed {
        subject system : CoolSpine;
        doc /* The development team needs the temperature sensors to stay accurate after the heat of soldering during assembly. */
        stakeholder developmentTeam : DevelopmentTeam;
    }
}
