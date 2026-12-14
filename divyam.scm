;; Sentaurus Workbench Project File
;; NMOS Transistor Simulation - divyam

(sdedr:set-process-up-direction "+Y")

;; ---------------------------------------------------
;; Global Parameters
;; ---------------------------------------------------
(define Lg    0.17)   ; Gate length  (um)
(define Tox   0.0024) ; Gate oxide thickness (um)
(define Xj    0.05)   ; Junction depth (um)
(define Vdd   1.8)    ; Supply voltage (V)
(define Vth   0.45)   ; Threshold voltage (V)

;; ---------------------------------------------------
;; Substrate doping
;; ---------------------------------------------------
(define Na_sub 1.5e18) ; Boron substrate doping (cm^-3)

;; ---------------------------------------------------
;; Source/Drain doping
;; ---------------------------------------------------
(define Nd_sd  5e19)   ; Phosphorus S/D peak doping (cm^-3)

;; ---------------------------------------------------
;; Mesh parameters
;; ---------------------------------------------------
(define MeshChannel 0.005)
(define MeshBulk    0.02)

;; ---------------------------------------------------
;; Run tools in sequence:
;;   1. SDE   -> sde_dvs.cmd   (geometry + doping)
;;   2. Snmesh -> divyam_msh.cmd (meshing)
;;   3. SDevice -> sdevice_des.cmd (device simulation)
;; ---------------------------------------------------

(display "Sentaurus project loaded: divyam\n")
(display (string-append "Gate Length: " (number->string Lg) " um\n"))
(display (string-append "Gate Oxide:  " (number->string Tox) " um\n"))
(display (string-append "Supply Vdd:  " (number->string Vdd) " V\n"))
