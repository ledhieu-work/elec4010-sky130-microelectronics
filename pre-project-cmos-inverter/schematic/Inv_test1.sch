v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 220 -90 220 -20 {lab=VOUT}
N 200 -90 220 -90 {lab=VOUT}
C {Inverter1.sym} 70 0 0 0 {name=x1}
C {vsource.sym} -120 50 0 0 {name=V1 value=0 savecurrent=false}
C {vsource.sym} -180 50 0 0 {name=V2 value=1.8 savecurrent=false}
C {gnd.sym} -120 80 0 0 {name=l1 lab=GND}
C {gnd.sym} -180 80 0 0 {name=l2 lab=GND}
C {gnd.sym} -80 20 0 0 {name=l3 lab=GND}
C {lab_pin.sym} -180 20 0 0 {name=p2 sig_type=std_logic lab=VDD
}
C {lab_pin.sym} -120 20 0 0 {name=p1 sig_type=std_logic lab=A

}
C {lab_pin.sym} -80 -20 0 0 {name=p3 sig_type=std_logic lab=VDD
}
C {lab_pin.sym} -80 0 0 0 {name=p4 sig_type=std_logic lab=A

}
C {lab_pin.sym} 200 -90 0 0 {name=p5 sig_type=std_logic lab=VOUT

}
C {sky130_fd_pr/corner.sym} 310 110 0 0 {name=CORNER only_toplevel=false corner=tt}
C {code_shown.sym} 40 100 0 0 {name=s1 only_toplevel=false value=".dc V1 0 1.8 0.01
.control
run
plot v(VOUT) vs v(A)
.endc"
}
