use <../pointHull.scad>;

//<params>
width=16.75;
depth=8;
rearHeight=4.72-.65;
frontHeight=2.17;
thickness=1.5;
bumpWidth=2;
bumpHeight=1.25;
bumpLength=2.5;
touchPadHole=6;
//</params>

module inner(space=0) {
    polygon([ [0,0], [depth,0], [depth+space,0], [depth+space,rearHeight], [depth,rearHeight], [0,frontHeight]]);
}

module wedge(size=[10,10,10]) {
    x = size[0];
    y = size[1];
    z = size[2];
    pointHull( [ [0,0,0],[x,0,0],[x,y,0],[0,y,0], [0,y,z], [x,y,z] ]);
}

module main() {
    difference() {
        linear_extrude(height=width)
        difference() {
            offset(r=thickness,$fn=16) inner();
            inner(space=5);
        }
        translate([-5,-20+.01,width-touchPadHole+.01]) 
        cube([20,20,touchPadHole]);
    }
}

mirror([1,0,0]) {
main();
translate([depth-bumpLength+thickness,rearHeight-bumpHeight,0]) {
    wedge([bumpLength,bumpHeight,bumpWidth]);
    translate([0,0,width])
    mirror([0,0,1]) wedge([bumpLength,bumpHeight,bumpWidth]);
}
}