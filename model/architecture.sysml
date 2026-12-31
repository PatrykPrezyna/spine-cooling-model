// The parts of the system and what they exchange. The activities Decompose
// the system and Define the interfaces read and change this file in place.
// Edits by hand are kept.
package Architecture {
    private import ScalarValues::*;
    private import ComponentTypes::*;
    private import Project::*;
    private import SystemRequirements::*;
    private import Context::*;

    enum def InterfaceKind {
        doc /* What passes through an interface. */
        enum material;
        enum energy;
        enum signal;
        enum mechanical;
    }

    part def PowerSystem {
        doc /* Supplies the device from wall power, and from the battery when wall power is lost. */
        part ups : UPS;
        part battery : Battery;
    }

    part def UPS {
        doc /* Takes AC from the room, puts out DC for the device, and runs from the battery if wall power is lost. */
        satisfy 'REQ-CP-003';
    }

    part def Battery {
        doc /* One K2 Energy K2B24V11EB (LiFePO4, datasheet Rev C) on the battery input of the UPS. */
        attribute nominalCapacity_Ah : Real = 11.1;
        attribute averageOperatingVoltage_V : Real = 25.6;
        attribute recommendedContinuousDischarge_A : Real = 11.1;
        attribute dischargeCutoff_V : Real = 20.0;
        satisfy 'REQ-CP-003';
    }

    part def Controller {
        doc /* Reads all sensors, runs the user interface, sets the pump flow, and switches the cooling module. */
        part raspberryPi : RaspberryPi;
        part powerHat : PowerHat;
        part adafruitAnalogInput : AdafruitAnalogInput;
        part touchDisplay : TouchDisplay;
    }

    part def RaspberryPi {
        doc /* Computer that runs the control software, from setpoints and sensing to safety. */
        satisfy 'REQ-CP-006';
        satisfy 'REQ-CP-008';
        satisfy 'REQ-CP-014';
    }

    part def PowerHat {
        doc /* Board that takes DC from the UPS and powers the Raspberry Pi. */
    }

    part def AdafruitAnalogInput {
        doc /* Multi-channel ADC (ADS1115 or equivalent) that digitizes the temperature and pressure signals for the Raspberry Pi. */
    }

    part def TouchDisplay {
        doc /* Touch screen for the clinician, with start, stop, target temperature, status, and alarms. */
        satisfy 'REQ-CP-007';
        satisfy 'REQ-CP-015';
    }

    part def CustomMicroRefrigerationUnit {
        doc /* On-board cooling module that takes heat out of the saline. The controller switches it on and off. */
        part compressor : Compressor;
        part coolPlate : CoolPlate;
        part heatExchangerTemperatureSensor1 : HeatExchangerTemperatureSensor1;
        part heatExchangerTemperatureSensor2 : HeatExchangerTemperatureSensor2;
        satisfy 'REQ-CP-001';
        satisfy 'REQ-CP-002';
    }

    part def Compressor {
        doc /* Pushes refrigerant through the cold plate. */
    }

    part def CoolPlate {
        doc /* Metal cold plate where the saline is chilled. Heat moves from the saline into the refrigerant. */
    }

    part def HeatExchangerTemperatureSensor1 :> Thermistor {
        doc /* Temperature probe 1 on the heat exchanger of the cold plate. */
        satisfy 'REQ-CP-009';
        satisfy 'REQ-CP-010';
        satisfy 'REQ-CP-011';
        satisfy 'REQ-CP-012';
    }

    part def HeatExchangerTemperatureSensor2 :> Thermistor {
        doc /* Temperature probe 2 on the heat exchanger of the cold plate. */
        satisfy 'REQ-CP-009';
        satisfy 'REQ-CP-010';
        satisfy 'REQ-CP-011';
        satisfy 'REQ-CP-012';
    }

    part def SalineLoop {
        doc /* Holds the saline on the device and moves it through the catheter in a closed loop. */
        part peristalticPump : PeristalticPump;
        part fluidReservoir : FluidReservoir;
        part cartridgeInPlaceSensor : CartridgeInPlaceSensor;
    }

    part def PeristalticPump {
        doc /* Moves the saline around the loop at the speed the controller sets. */
        part pumpInletPressureSensor : PumpInletPressureSensor;
        part pumpOutletPressureSensor : PumpOutletPressureSensor;
        satisfy 'REQ-CP-005';
        satisfy 'REQ-CP-006';
    }

    part def PumpInletPressureSensor :> PressureSensor {
        doc /* Measures the saline pressure before the pump head. */
        satisfy 'REQ-CP-005';
    }

    part def PumpOutletPressureSensor :> PressureSensor {
        doc /* Measures the saline pressure after the pump head. */
        satisfy 'REQ-CP-005';
    }

    part def FluidReservoir {
        doc /* Saline tanks on the device. Cold saline goes out to the catheter, and warmer saline comes back from the pump. */
        part salineInletTemperatureSensor : SalineInletTemperatureSensor;
        part salineOutletTemperatureSensor : SalineOutletTemperatureSensor;
        satisfy 'REQ-CP-005';
    }

    part def SalineInletTemperatureSensor :> Thermistor {
        doc /* Measures the warmer saline that returns to the reservoir. */
        satisfy 'REQ-CP-009';
        satisfy 'REQ-CP-010';
        satisfy 'REQ-CP-011';
        satisfy 'REQ-CP-012';
    }

    part def SalineOutletTemperatureSensor :> Thermistor {
        doc /* Measures the cold saline that leaves the reservoir. */
        satisfy 'REQ-CP-009';
        satisfy 'REQ-CP-010';
        satisfy 'REQ-CP-011';
        satisfy 'REQ-CP-012';
    }

    part def CartridgeInPlaceSensor {
        doc /* Reports whether the disposable cartridge is seated. The controller reads it before it runs the loop. */
        satisfy 'REQ-CP-008';
    }

    part def Catheter {
        doc /* Multi-lumen tube in the intrathecal space. Two lumens carry the saline, and a third drains CSF by gravity. */
        part csfTemperatureSensor : CsfTemperatureSensor;
        satisfy 'REQ-CP-016';
    }

    part def CsfTemperatureSensor :> Thermistor {
        doc /* Measures the CSF temperature at the tip of the catheter. */
        satisfy 'REQ-CP-009';
        satisfy 'REQ-CP-010';
        satisfy 'REQ-CP-011';
        satisfy 'REQ-CP-012';
    }

    part def EnclosureAndCart {
        doc /* Holds the device together and lets it move with the patient between rooms. */
        satisfy 'REQ-CP-004';
    }

    part def CoolSpineArchitecture :> CoolSpine {
        doc /* The subsystems of CoolSpine and the interfaces between its parts. */
        part powerSystem : PowerSystem;
        part controller : Controller;
        part customMicroRefrigerationUnit : CustomMicroRefrigerationUnit;
        part salineLoop : SalineLoop;
        part catheter : Catheter;
        part enclosureAndCart : EnclosureAndCart;

        connection backupPowerWhenWallPowerIsGone connect powerSystem.battery to powerSystem.ups {
            doc /* Backup power when wall power is gone */
            attribute kind : InterfaceKind = InterfaceKind::energy;
        }
        connection dcPowerForTheController connect powerSystem.ups to controller.powerHat {
            doc /* DC power for the controller */
            attribute kind : InterfaceKind = InterfaceKind::energy;
        }
        connection dcPowerForTheRaspberryPi connect controller.powerHat to controller.raspberryPi {
            doc /* DC power for the Raspberry Pi */
            attribute kind : InterfaceKind = InterfaceKind::energy;
        }
        connection digitizedSensorReadingsOverI2C connect controller.adafruitAnalogInput to controller.raspberryPi {
            doc /* Digitized sensor readings over I2C */
            attribute kind : InterfaceKind = InterfaceKind::signal;
        }
        connection screenContentAndTouchInput connect controller.raspberryPi to controller.touchDisplay {
            doc /* Screen content and touch input */
            attribute kind : InterfaceKind = InterfaceKind::signal;
        }
        connection pumpSpeedCommand connect controller to salineLoop.peristalticPump {
            doc /* Pump speed command */
            attribute kind : InterfaceKind = InterfaceKind::signal;
        }
        connection coolingOnAndOffCommand connect controller to customMicroRefrigerationUnit {
            doc /* Cooling on and off command */
            attribute kind : InterfaceKind = InterfaceKind::signal;
        }
        connection refrigerant connect customMicroRefrigerationUnit.compressor to customMicroRefrigerationUnit.coolPlate {
            doc /* Refrigerant */
            attribute kind : InterfaceKind = InterfaceKind::material;
        }
        connection heatExchangerTemperatureAtProbe connect customMicroRefrigerationUnit.coolPlate to customMicroRefrigerationUnit.heatExchangerTemperatureSensor1 {
            doc /* Heat exchanger temperature at probe 1 */
            attribute kind : InterfaceKind = InterfaceKind::energy;
        }
        connection heatExchangerTemperatureAtProbe2 connect customMicroRefrigerationUnit.coolPlate to customMicroRefrigerationUnit.heatExchangerTemperatureSensor2 {
            doc /* Heat exchanger temperature at probe 2 */
            attribute kind : InterfaceKind = InterfaceKind::energy;
        }
        connection heatExchangerTemperature connect customMicroRefrigerationUnit.heatExchangerTemperatureSensor1 to controller {
            doc /* Heat exchanger temperature 1 */
            attribute kind : InterfaceKind = InterfaceKind::signal;
        }
        connection heatExchangerTemperature2 connect customMicroRefrigerationUnit.heatExchangerTemperatureSensor2 to controller {
            doc /* Heat exchanger temperature 2 */
            attribute kind : InterfaceKind = InterfaceKind::signal;
        }
        connection pumpInletPressure connect salineLoop.peristalticPump.pumpInletPressureSensor to controller {
            doc /* Pump inlet pressure */
            attribute kind : InterfaceKind = InterfaceKind::signal;
        }
        connection pumpOutletPressure connect salineLoop.peristalticPump.pumpOutletPressureSensor to controller {
            doc /* Pump outlet pressure */
            attribute kind : InterfaceKind = InterfaceKind::signal;
        }
        connection salineThroughThePumpHead connect salineLoop.peristalticPump.pumpInletPressureSensor to salineLoop.peristalticPump.pumpOutletPressureSensor {
            doc /* Saline through the pump head */
            attribute kind : InterfaceKind = InterfaceKind::material;
        }
        connection temperatureOfTheReturningSaline connect salineLoop.fluidReservoir.salineInletTemperatureSensor to controller {
            doc /* Temperature of the returning saline */
            attribute kind : InterfaceKind = InterfaceKind::signal;
        }
        connection temperatureOfTheColdSaline connect salineLoop.fluidReservoir.salineOutletTemperatureSensor to controller {
            doc /* Temperature of the cold saline */
            attribute kind : InterfaceKind = InterfaceKind::signal;
        }
        connection csfTemperature connect catheter.csfTemperatureSensor to controller {
            doc /* CSF temperature */
            attribute kind : InterfaceKind = InterfaceKind::signal;
        }
        connection cartridgeSeatedOrNot connect salineLoop.cartridgeInPlaceSensor to controller {
            doc /* Cartridge seated or not */
            attribute kind : InterfaceKind = InterfaceKind::signal;
        }
        connection coldSaline connect salineLoop.fluidReservoir to catheter {
            doc /* Cold saline */
            attribute kind : InterfaceKind = InterfaceKind::material;
        }
        connection warmerSalineFromTheCatheter connect catheter to salineLoop.peristalticPump {
            doc /* Warmer saline from the catheter */
            attribute kind : InterfaceKind = InterfaceKind::material;
        }
        connection warmerSalineBackToTheReservoir connect salineLoop.peristalticPump to salineLoop.fluidReservoir {
            doc /* Warmer saline back to the reservoir */
            attribute kind : InterfaceKind = InterfaceKind::material;
        }
        connection heatTakenOutOfTheSaline connect salineLoop.fluidReservoir to customMicroRefrigerationUnit.coolPlate {
            doc /* Heat taken out of the saline */
            attribute kind : InterfaceKind = InterfaceKind::energy;
        }
        connection mountingOfTheDevice connect enclosureAndCart to controller {
            doc /* Mounting of the device */
            attribute kind : InterfaceKind = InterfaceKind::mechanical;
        }
    }

    part def CoolSpineInContext :> SystemContext {
        doc /* The system in its context: which part takes part in each interaction. */
        part :>> coolSpine : CoolSpineArchitecture;

        connection heatFromTheCSF connect patient to coolSpine.catheter {
            doc /* Heat from the CSF */
            attribute kind : InterfaceKind = InterfaceKind::energy;
        }
        connection placementInTheIntrathecalSpace connect surgeon to coolSpine.catheter {
            doc /* Placement in the intrathecal space */
            attribute kind : InterfaceKind = InterfaceKind::mechanical;
        }
        connection targetTemperatureAndStartAndStopCommands connect anesthesiologist to coolSpine.controller.touchDisplay {
            doc /* Target temperature and start and stop commands */
            attribute kind : InterfaceKind = InterfaceKind::signal;
        }
        connection acPower connect mainsPower to coolSpine.powerSystem.ups {
            doc /* AC power */
            attribute kind : InterfaceKind = InterfaceKind::energy;
        }
        connection csfDrainedByGravity connect coolSpine.catheter to csfDrain {
            doc /* CSF drained by gravity */
            attribute kind : InterfaceKind = InterfaceKind::material;
        }
        connection heatRejectedToTheRoom connect coolSpine.customMicroRefrigerationUnit to operatingRoom {
            doc /* Heat rejected to the room */
            attribute kind : InterfaceKind = InterfaceKind::energy;
        }
        connection theDeviceMovedWithThePatient connect coolSpine.enclosureAndCart to intensiveCareUnit {
            doc /* The device moved with the patient */
            attribute kind : InterfaceKind = InterfaceKind::mechanical;
        }
    }
}
