// Component types that several parts of the architecture share. Written by
// hand: no guided activity reads or changes this file.
package ComponentTypes {
    private import ScalarValues::*;

    abstract part def TemperatureSensor {
        doc /* Any temperature probe the controller can read. Every probe in this design is a thermistor. */
        attribute accuracy_C : Real;
    }

    part def Thermistor :> TemperatureSensor {
        doc /* Temperature sensor whose resistance changes with temperature. Read through the analog input board. Accuracy is ± 0.1 °C. */
        attribute :>> accuracy_C = 0.1;
    }

    part def PressureSensor {
        doc /* Fluid pressure sensor in the saline loop. */
    }
}
