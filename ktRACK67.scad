//
// ktRACK67
//
//

gap1 = 0.001;
gap2 = 0.003;
th = 2;





wakua();
wakub();

module wakua()
{
R=3.4;
RR=3;
X=46-0.7-0.3;
Y=37-0.3-0.2;
translate([0, -(Y+1)/2, 0])
difference()
{
    union()
    {
        $fn=100;
        translate([-((X+1)-R*2)/2, -((Y+1)-R*2)/2, 0])
        minkowski()
        {
            cube([(X+1)-R*2, (Y+1)-R*2, 16-1+gap1]);
            cylinder(r=R, h=1);
        }
    }

    $fn=100;
    translate([-(X-RR*2)/2, -(Y-RR*2)/2, 0-gap1])
    minkowski()
    {
        cube([X-RR*2, Y-RR*2, 16-1+gap2]);
        cylinder(r=RR, h=1);
    }
}

}


module wakub()
{
L=150;
R=3.4;
RR=3;
X=46-0.7-0.3;
Y=37-0.3-0.2;
translate([0, -(Y+1)/2, 0])
difference()
{
    union()
    {
        translate([-20/2, L-7, 0]) cube([20, 7, 27+10]);
        //translate([-2/2, 0, 0]) cube([2, L, 8]);
        translate([-5/2, 0, 0]) cube([5, L, 16]);
    }
    $fn=100;
    translate([-(X-RR*2)/2, -(Y-RR*2)/2, 0-gap1])
    minkowski()
    {
        cube([X-RR*2, Y-RR*2, 16-1+gap2]);
        cylinder(r=RR, h=1);
    }

    translate([-20/2, L-7-2, 27]) cube([20, 7, 7]);
    translate([-20/2, L-7, 10]) cube([5, 7, 4]);
    
    translate([5/2, 0, 8]) rotate([0, -10, 0]) cube([5, L-7, 16]);
    translate([-5/2, L-7, 8]) rotate([0, -10, 180]) cube([5, L-7, 16]);
    
}
}

