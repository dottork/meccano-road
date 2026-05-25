$fn=20;
si=25.4;
thick=0.9;
extradius=9/32*si;
holeradius=2.1844;
n_pezzi=5;
n_buchi=9;
module MeccanoRod(size){
    difference(){
        cube([12.7,2*5.953125+12.7*(size-1),thick]);
        translate([12.7/2,12.7/2,0]) {
            for ( i = [1:1:size]) {
                translate([0,(i-1)*12.7, 0]) cylinder(thick,holeradius,holeradius);
            }
        }
        translate([12.7/2,12.7/2+holeradius,0]) difference() {
            cylinder(thick,2*extradius,2*extradius);
            cylinder(thick,extradius,extradius);
            translate([-20,0,0]) cube([40,40,thick]);
        }
       translate([12.7/2,12.7*(size)-12.7/2-holeradius,0]) difference() {
            cylinder(thick,2*extradius,2*extradius);
            cylinder(thick,extradius,extradius);
            translate([-20,-40,0]) cube([40,40,thick]);
        }
    }
}

for ( ii = [1:1:n_pezzi]) {
translate([15*(ii-1),0,0]) MeccanoRod(n_buchi);
}
