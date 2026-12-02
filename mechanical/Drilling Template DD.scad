use <threadlib/threadlib.scad>

width=94;
length=119;
thickness=10;
overlap=3;
adjust=overlap;
r=16.5;

difference() {
    union() {
        translate([-width/2-overlap,0,0])
            difference() {
                cube([width+2*overlap,length+2*overlap,thickness+overlap]);
                translate([overlap,overlap,thickness])
                    cube([width,length,thickness+1]);
            }
    }
        
    translate([0,97.7+adjust,-6])
        scale([1.05,1.05,1.05])
            tap("M14x1.5", turns=14);

    /*for (k=[-1:1]) {
        translate([k*31.4325,97.7+adjust,-6])
            scale([1.05,1.05,1.05])
                tap("M14x1.5", turns=14);

        theta=k*120-90;
        x=r*cos(theta);
        y=r*sin(theta);
        translate([x,y+97.7+adjust,-6])
            scale([1.05,1.05,1.05])
                tap("M14x1.5", turns=14);
    }*/
    
    guard(true);
    guard(false);

    for (k=[-1.5:1.5]) {
        translate([k*(20.955+0.15),59.6+adjust,-6])
            scale([1.05,1.05,1.05])
                tap("M14x1.5", turns=14);
    }

    translate([0,46.9+adjust,-6])
        scale([1.05,1.05,1.05])
            tap("M14x1.5", turns=14);

    translate([0,24.04+adjust,-14])
        scale([1.05,1.05,1.05])
            tap("M20x1.5", turns=20);
}

module guard(left=true) {
    c=(left)?-20.955:20.955;
    sa=(left)?180:0;
    
    translate([c,97.7+adjust,-6])
        scale([1.05,1.05,1.05])
            tap("M14x1.5", turns=14);

    for (k=[-1:1]) {
        theta=k*120+sa;
        x=r*cos(theta)+c;
        y=r*sin(theta);
        translate([x,y+97.7+adjust,-6])
            scale([1.05,1.05,1.05])
                tap("M14x1.5", turns=14);
    }
}