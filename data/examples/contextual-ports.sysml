// Original handwritten native-v2 example; not converted output or instantiation.
// Source-reviewed against SysML 2.0 Language formal/2026-03-02.
// Not parser-validated or executed. See docs/examples/contextual-ports.md.
package ContextualPortsExample {
    item def Command;
    item def Report;
    item def Session;

    port def ControlPort {
        in item command : Command;
        out item report : Report;
        inout item session : Session;
    }

    part def Device {
        port control : ControlPort;
    }

    part def Controller {
        port primaryControl : ~ControlPort;
        port secondaryControl : ~ControlPort;
    }

    part def Installation {
        part devices : Device[2..*];
        part primary : Device[1] subsets devices;
        part secondary : Device[1] subsets devices;
        ref part spare : Device[0..1];
        part controller : Controller;

        connection primaryLink[1]
            connect controller.primaryControl to primary.control;
        connection secondaryLink[1]
            connect controller.secondaryControl to secondary.control;
    }

    part def TwoDeviceInstallation :> Installation {
        part redefines devices[2];
    }
}
