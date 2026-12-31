// What is outside the system and interacts with it. The activity Define the
// system context reads and changes this file in place. Edits by hand are kept.
// SystemContext is the boundary. OperationalContext lists who has a stake.
package Context {
    private import Project::*;
    private import Stakeholders::*;

    enum def FlowDirection {
        doc /* Which way an interaction crosses the boundary of the system. */
        enum intoSystem;
        enum outOfSystem;
        enum bothWays;
    }

    abstract part def ExternalEntity {
        doc /* Something outside the system of interest that interacts with it. */
    }

    abstract part def Person :> ExternalEntity {
        doc /* A person or role outside the system of interest. */
    }

    abstract part def ExternalSystem :> ExternalEntity {
        doc /* A device, software system, or utility outside the system of interest. */
    }

    abstract part def Environment :> ExternalEntity {
        doc /* A place or surroundings the system is used, stored, or transported in. */
    }

    part def MainsPower :> ExternalSystem;

    part def CsfDrain :> ExternalSystem;

    part def OperatingRoom :> Environment;

    part def IntensiveCareUnit :> Environment;

    part def SystemContext {
        doc Purpose /* Cools the CSF, and with it the spinal cord, by circulating chilled saline in a closed loop through a catheter. */
        doc /* The system of interest and the people, systems, and places that interact with it. OperationalContext lists who has a stake, including roles that do not cross this boundary. */
        part coolSpine : CoolSpine;
        part patient : Patient, Person;
        part surgeon : Surgeon, Person;
        part anesthesiologist : Anesthesiologist, Person;
        part mainsPower : MainsPower;
        part csfDrain : CsfDrain;
        part operatingRoom : OperatingRoom;
        part intensiveCareUnit : IntensiveCareUnit;

        connection givesUpHeatFromTheCSFToTheChilledSalineInTheCatheter connect patient to coolSpine {
            doc /* gives up heat from the CSF to the chilled saline in the catheter */
            attribute direction : FlowDirection = FlowDirection::intoSystem;
        }
        connection placesTheCoolingCatheter connect surgeon to coolSpine {
            doc /* places the cooling catheter */
            attribute direction : FlowDirection = FlowDirection::intoSystem;
        }
        connection setsTheTargetTemperatureStartsAndStopsTherapyReadsTemperaturesAndAlarms connect anesthesiologist to coolSpine {
            doc /* sets the target temperature, starts and stops therapy, reads temperatures and alarms */
            attribute direction : FlowDirection = FlowDirection::bothWays;
        }
        connection suppliesACPowerAndChargesTheBattery connect mainsPower to coolSpine {
            doc /* supplies AC power and charges the battery */
            attribute direction : FlowDirection = FlowDirection::intoSystem;
        }
        connection receivesCSFByGravityFromTheDrainageLumenOfTheCatheter connect coolSpine to csfDrain {
            doc /* receives CSF by gravity from the drainage lumen of the catheter */
            attribute direction : FlowDirection = FlowDirection::outOfSystem;
        }
        connection takesUpTheHeatTheCoolingModuleRejects connect coolSpine to operatingRoom {
            doc /* takes up the heat the cooling module rejects */
            attribute direction : FlowDirection = FlowDirection::outOfSystem;
        }
        connection receivesTheDeviceWhenItMovesWithThePatientAfterSurgery connect intensiveCareUnit to coolSpine {
            doc /* receives the device when it moves with the patient after surgery */
            attribute direction : FlowDirection = FlowDirection::bothWays;
        }
    }
}
