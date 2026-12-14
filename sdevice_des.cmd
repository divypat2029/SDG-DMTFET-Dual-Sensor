File {
* Input Files
Grid="@tdr@"
Parameter="sdevice.par"

* Output Files
Current = "@plot@"
Plot    = "@tdrdata@"
Output  = "@log@"
}

Electrode{
    {Name="source" voltage=0}
    {Name="drain"  voltage=0}
    {Name="gate"   voltage=0}
}

Material="Air"{
    Epsilon=5.0 ;Simulating a biomolecule with dielectric constant of 5
}

Physics {
    Fermi
    EffectiveIntrinsicDensity(OldSlotboom)
    Mobility(
        DopingDependence
        Enormal
    )
    Recombination(
        SRH
        Band2Band
    )
}

Plot{
    eDensity hDensity
    TotalCurrent/Vector eCurrent/Vector hCurrent/Vector
    eMobility hMobility
    eVelocity hVelocity
    Potential SpaceCharge
    Electrostaticpotential
    ElectricField/Vector

    Doping DonorConcentration AcceptorConcentration

    SRH Band2Band
    * Auger
    AvalancheGeneration eAvalancheGeneration hAvalancheGeneration
    BandGap
    BandGapNarrowing
    Affinity
    ConductionBand ValenceBand
    eQuasiFermi hQuasiFermi

    eGradQuasiFermi/Vector hGradQuasiFermi/Vector
    eEparallel hEparallel eSatVelocity hSatVelocity
}

Math {
    Extrapolate
    Derivatives
    RelErrControl
    Iterations=20
    NotDamped=50
    NewDiscretization
    Cylindrical
}

Solve {
    * Initial solution
    Coupled(Iterations=100) { Poisson }
    Coupled { Poisson Electron Hole }

    * Ramp drain
    Quasistationary(
        InitialStep=0.01 Increment=1.5
        MinStep=1e-5 MaxStep=0.1
        Goal { Name="drain" Voltage=1.0 }
    ) { Coupled { Poisson Electron Hole } }

    * Vgs sweep
    Quasistationary(
        InitialStep=0.01 Increment=1.5
        MinStep=1e-5 MaxStep=0.05
        Goal { Name="gate" Voltage=1.8 }
    ) { Coupled { Poisson Electron Hole } }
}
