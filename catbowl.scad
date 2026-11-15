use <ribbon.scad>;

//<params>
bowlD2 = 132;
bowlD1 = 100; 
innerHeight = 36;
extraHeight = 15; 
lip1 = 7;
lip2 = 4.5;
lip2Up = 6;
wall = 1.5;
extraDiameter = 15;
builtInSupports = 1; //[0:No,1:Yes]
//</params>

module dummy() {}

r1 = bowlD1/2 + wall/2;
r2 = bowlD2/2 + wall/2;
r3 = r2 + lip1-wall/2;
r4 = r3 + wall/2+lip2;
r5 = r4 + extraDiameter/2;


innerSlope = innerHeight/(r2-r1);

module profile() {
  ribbon(
    [ [wall/2,innerHeight+wall/2],
    [r1,innerHeight+wall/2], [r2-lip1/2,innerSlope*lip1/2],[r3-lip1/2,0], [r3,0],
      [r4,lip2Up],[r5,innerHeight+extraHeight]]) square(wall,center=true);

  if(builtInSupports)
  ribbon([[r1,innerHeight+extraHeight+wall/2-.5],[r1,innerHeight+wall/2]],thickness=1) square(1,center=true);
    
    intersection() {
        square([r5+5,max(lip2Up,lip1/2)+2*wall]);
  polygon(
[[r2-lip1/2,innerSlope*lip1/2],[r3-lip1/2,0],[r3,0],
      [r4,lip2Up],[r5,innerHeight+extraHeight]]); 
    }
}


rotate([180,0,0]) {
rotate_extrude($fn=128) 
profile();
    if(builtInSupports)
translate([-r1,-0.5,innerHeight])
cube([2*r1,1,extraHeight+wall/2]);
}

