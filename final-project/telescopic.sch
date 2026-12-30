v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -650 -660 -650 -630 {lab=#net1}
N -650 -570 -650 -480 {lab=outn}
N -650 -420 -650 -380 {lab=#net2}
N -650 -310 -650 -250 {lab=#net3}
N -650 -250 -550 -250 {lab=#net3}
N -480 -660 -480 -630 {lab=#net4}
N -480 -570 -480 -480 {lab=outp}
N -480 -420 -480 -390 {lab=#net5}
N -480 -390 -450 -390 {lab=#net5}
N -450 -390 -450 -380 {lab=#net5}
N -450 -320 -450 -250 {lab=#net3}
N -550 -250 -450 -250 {lab=#net3}
N -550 -190 -550 -160 {lab=0}
N -610 -160 -550 -160 {lab=0}
N -650 -450 -610 -450 {lab=0}
N -650 -350 -610 -350 {lab=0}
N -520 -350 -450 -350 {lab=0}
N -530 -350 -520 -350 {lab=0}
N -480 -760 -480 -720 {lab=vdd}
N -650 -760 -650 -720 {lab=vdd}
N -830 -760 -650 -760 {lab=vdd}
N -830 -760 -830 -320 {lab=vdd}
N -830 -260 -830 -160 {lab=0}
N -830 -160 -610 -160 {lab=0}
N -740 -540 -650 -540 {lab=outn}
N -740 -460 -740 -160 {lab=0}
N -740 -540 -740 -520 {lab=outn}
N -480 -540 -410 -540 {lab=outp}
N -550 -160 -410 -160 {lab=0}
N -610 -450 -610 -160 {lab=0}
N -610 -350 -530 -350 {lab=0}
N -480 -450 -440 -450 {lab=0}
N -440 -450 -440 -410 {lab=0}
N -610 -410 -440 -410 {lab=0}
N -410 -540 -370 -540 {lab=outp}
N -370 -540 -370 -530 {lab=outp}
N -370 -470 -370 -160 {lab=0}
N -410 -160 -370 -160 {lab=0}
N -480 -600 -380 -600 {lab=vdd}
N -380 -760 -380 -600 {lab=vdd}
N -480 -690 -380 -690 {lab=vdd}
N -650 -600 -570 -600 {lab=vdd}
N -570 -600 -570 -560 {lab=vdd}
N -570 -560 -380 -560 {lab=vdd}
N -650 -690 -570 -690 {lab=vdd}
N -570 -740 -570 -690 {lab=vdd}
N -570 -740 -380 -740 {lab=vdd}
N -520 -690 -520 -650 {lab=vb3}
N -710 -650 -520 -650 {lab=vb3}
N -710 -690 -710 -650 {lab=vb3}
N -710 -690 -690 -690 {lab=vb3}
N -520 -630 -520 -600 {lab=vb2}
N -520 -640 -520 -630 {lab=vb2}
N -710 -640 -520 -640 {lab=vb2}
N -710 -640 -710 -600 {lab=vb2}
N -710 -600 -690 -600 {lab=vb2}
N -520 -490 -520 -450 {lab=vb1}
N -690 -490 -520 -490 {lab=vb1}
N -690 -490 -690 -450 {lab=vb1}
N -770 -450 -690 -450 {lab=vb1}
N -780 -450 -770 -450 {lab=vb1}
N -410 -200 -410 -160 {lab=0}
N -410 -350 -410 -250 {lab=vin2}
N -890 -640 -710 -640 {lab=vb2}
N -890 -640 -890 -600 {lab=vb2}
N -890 -540 -890 -160 {lab=0}
N -890 -160 -830 -160 {lab=0}
N -780 -190 -780 -160 {lab=0}
N -780 -450 -780 -250 {lab=vb1}
N -690 -350 -690 -250 {lab=vin1}
N -690 -190 -690 -160 {lab=0}
N -550 -220 -480 -220 {lab=0}
N -480 -220 -480 -160 {lab=0}
N -650 -760 -630 -760 {lab=vdd}
N -630 -760 -380 -760 {lab=vdd}
N -380 -600 -380 -560 {lab=vdd}
N -630 -220 -590 -220 {lab=#net6}
N -650 -320 -650 -310 {lab=#net3}
C {sky130_fd_pr/nfet_01v8.sym} -670 -450 0 0 {name=M3
W=11.2
L=0.5
nf=4 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -670 -690 0 0 {name=M7
W=40
L=0.5
nf=10
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/corner.sym} -310 -470 0 0 {name=CORNER only_toplevel=false corner=ss}
C {code_shown.sym} -1850 -780 0 0 {name=s1 only_toplevel=false
value="
* Ideal CMFB automatically adjusts vb3 to maintain Vout_DC = 1.0V
B_cmfb vb3 0 V = 1.1 + 100 * ( (v(outp) + v(outn))/2 - 1.0 )

.control
save all
op

echo === 1. DC OPERATING POINT & POWER ===
print v(outp) v(outn) v(vb3)
let p_mw = abs(i(vdd)) * 1.8 * 1000
print abs(i(vdd)) p_mw

echo === 2. SATURATION CHECK (Require |vds| greater than |vdsat|) ===
print @m.xm0.msky130_fd_pr__nfet_01v8[vds] @m.xm0.msky130_fd_pr__nfet_01v8[vdsat]
print @m.xm1.msky130_fd_pr__nfet_01v8[vds] @m.xm1.msky130_fd_pr__nfet_01v8[vdsat]
print @m.xm3.msky130_fd_pr__nfet_01v8[vds] @m.xm3.msky130_fd_pr__nfet_01v8[vdsat]
print @m.xm5.msky130_fd_pr__pfet_01v8[vds] @m.xm5.msky130_fd_pr__pfet_01v8[vdsat]
print @m.xm7.msky130_fd_pr__pfet_01v8[vds] @m.xm7.msky130_fd_pr__pfet_01v8[vdsat]

* AC analysis from 1Hz to 10GHz
ac dec 20 1 10G
let vout_diff = v(outp) - v(outn)
let gain_db = db(vout_diff)
let phase_deg = 180/pi * cph(vout_diff)

echo === 3. SPEC: DC GAIN, UGB, PHASE MARGIN ===
meas ac dc_gain FIND gain_db AT=10
meas ac ugb WHEN gain_db=0
meas ac ph_at_ugb FIND phase_deg WHEN gain_db=0
let pm = 180 + ph_at_ugb
print pm

plot gain_db
plot phase_deg
.endc
"}
C {sky130_fd_pr/pfet_01v8.sym} -500 -690 0 0 {name=M8
W=40
L=0.5
nf=10
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -670 -600 0 0 {name=M5
W=40
L=0.5
nf=10
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -500 -600 0 0 {name=M6
W=40
L=0.5
nf=10
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -500 -450 0 0 {name=M4
W=11.2
L=0.5
nf=4 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -670 -350 0 0 {name=M1
W=11.2
L=0.5
nf=4
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -430 -350 0 1 {name=M2
W=11.2
L=0.5
nf=4 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -570 -220 0 0 {name=M0
W=22.4
L=0.5
nf=8 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {vsource.sym} -830 -290 0 0 {name=VDD value=1.8 savecurrent=false}
C {vsource.sym} -410 -220 0 0 {name=Vin2 value= "dc 1 ac -0.5" savecurrent=false}
C {vsource.sym} -630 -190 0 1 {name=VB0 value=0.75 savecurrent=false}
C {vsource.sym} -890 -570 0 0 {name=VB2 value=0.4 savecurrent=false}
C {capa.sym} -740 -490 0 0 {name=C2
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -370 -500 0 0 {name=C3
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} -690 -350 0 0 {name=p3 sig_type=std_logic lab=vin1

}
C {lab_pin.sym} -410 -350 0 1 {name=p4 sig_type=std_logic lab=vin2


}
C {lab_pin.sym} -650 -540 0 0 {name=p5 sig_type=std_logic lab=outn


}
C {lab_pin.sym} -480 -540 0 1 {name=p6 sig_type=std_logic lab=outp


}
C {lab_pin.sym} -780 -450 0 1 {name=p8 sig_type=std_logic lab=vb1

}
C {lab_pin.sym} -710 -640 0 0 {name=p9 sig_type=std_logic lab=vb2

}
C {vsource.sym} -690 -220 0 1 {name=Vin1 value= "dc 1 ac 0.5" savecurrent=false}
C {vsource.sym} -780 -220 0 0 {name=VB1 value=1.3 savecurrent=false}
C {gnd.sym} -550 -160 0 0 {name=l2 lab=0}
C {lab_pin.sym} -710 -690 0 0 {name=p1 sig_type=std_logic lab=vb3


}
C {lab_pin.sym} -380 -760 0 1 {name=p2 sig_type=std_logic lab=vdd


}
