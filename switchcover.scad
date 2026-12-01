use <roundedSquare.scad>;

//<params>
inch = 25.4;

screwSpacing = (2+3/8)*inch;
screwHole = 0.138*inch;
switchWidth = 3/8*inch;
switchHeight = 1*inch;
switchStickout = 13.83;
screwHead = 7.25;
beyondScrews = screwHead/2+6;
screwTolerance = 0.2;
rounding = 3;

wall = 1.5; // 2
minWall = 1.5;
//</params>

$fn = 32;

tolerance = 4;

insideWidth = switchWidth + 2*tolerance;
chord = switchHeight * 1.5 + 2*tolerance;
sagitta = switchStickout + tolerance;
R = sagitta/2+chord*chord/(8*sagitta);

nudge = 0.01;

module profile(full=false) {
    $fn = 128;
    render(convexity=2)
    intersection() {
    difference() {
        union() {
            translate([0,-R+sagitta]) circle(r=R+wall);
            translate([-beyondScrews-screwSpacing/2,0]) square([beyondScrews*2+screwSpacing,wall]);
        }
        if (!full) translate([0,-R+sagitta]) circle(r=R);
    }
        translate([-beyondScrews-screwSpacing/2,0]) square([beyondScrews*2+screwSpacing,sagitta+wall]);
    }
}

module positive() {
    
    w = 2*wall+switchWidth+2*tolerance;
    
    module sharp() {
        linear_extrude(height=wall) profile(full=true);
        linear_extrude(height=wall+switchWidth+2*tolerance) profile(full=false);
        translate([0,0,wall+switchWidth+2*tolerance-nudge])
        linear_extrude(height=wall+nudge) profile(full=true);
    }

    rotate([-90,0,0]) 
    intersection() {
        rotate([90,0,0]) sharp();
        translate([0,-w/2,0]) 
        linear_extrude(height=50) 
            roundedSquare([beyondScrews*2+screwSpacing,w],center=true,radius=rounding);
        }
}


module screwHole() {
    $fn=16;
    translate([0,0,-nudge])
        cylinder(d=screwHole+2*screwTolerance,h=wall+2*nudge);
    translate([0,0,minWall])
        cylinder(d=screwHead+2*screwTolerance,h=wall);
}

module main() {
rotate([90,0,0])
render(convexity=4)
difference() {
    translate([0,wall+switchWidth/2+tolerance,0])
    rotate([90,0,0])
    positive();
    translate([screwSpacing/2,0,0]) screwHole();
    translate([-screwSpacing/2,0,0]) screwHole();
}
}

main();