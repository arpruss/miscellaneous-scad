use <roundedSquare.scad>;

holeWidth = 173;
holeHeight = 166;
outerWidth = 22;
innerWidth = 17.5;
screwHoleOffset = 7;
screwHoleSize = 3.75;
miniScrewHoleSize = 1.5;
rounding = 4;

$fn =24;

difference() {
    translate([-outerWidth,-outerWidth]) roundedSquare([holeWidth+outerWidth*2,holeHeight+outerWidth*2],radius=rounding);
    translate([innerWidth,innerWidth]) roundedSquare([holeWidth-innerWidth*2,holeHeight-innerWidth*2],radius=rounding);
    for (x=[-outerWidth+screwHoleOffset,holeWidth+outerWidth-screwHoleOffset]) 
        for (y=[-outerWidth+screwHoleOffset,holeHeight+outerWidth-screwHoleOffset]) 
            translate([x,y]) circle(d=screwHoleSize);
    for (x=[innerWidth-screwHoleOffset,holeWidth-innerWidth+screwHoleOffset]) 
        for (y=[innerWidth-screwHoleOffset,holeHeight-innerWidth+screwHoleOffset]) 
            translate([x,y]) circle(d=miniScrewHoleSize);
        }
        
for (i=[0:3]) translate([innerWidth+12+i*22,innerWidth+12]) difference() {
    square([20,20],center=true);
    circle(.5);
    }