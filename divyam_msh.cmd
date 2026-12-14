Title ""

Controls {
}

IOControls {
    outputFile = "/home/vlsi19/Desktop/divyam"
    EnableSections
}

Definitions {
    Constant "Const Substrate" {
        Species = "BoronActiveConcentration"
        Value = 1.5e+18
    }
    Constant "ConstantProfileDefinition_1" {
        Species = "BoronActiveConcentration"
        Value = 1.5e+18
    }
}

Placements {
    Constant "ConstantProfilePlacement_1" {
        Reference = "ConstantProfileDefinition_1"
        EvaluateWindow {
            Element = region ["region_2"]
        }
    }
}
