// uniBox - pizzaBox Chasiss
// 20260917, Ondrej DURAS NOKIA Public OpenWare GNU/GPLv2
/* [PREVIEW] */
preview="basic"; // [basic,plate,bases,covers]

$fn=100;   // pocet fragmentov kruhu
spi=0.2;   // odsadenie od kolika
spo=0.2;   // odsadenie v diere
spp=5.0;   // odsadenie medzi suciastkami na vyrobnej doske
head=0.4;  // primer 3D tlacovej hlavy tlaciarne / podstava bodky filamentu
slice=0.2; // vyska bodky filamenty / hrubka jednej tlacovej vrstvy

shift1=10;  // [0:1:100]  
shift2=10;  // [0:1:100]  
//posun suciatky oproti inej suciastke v pracovnej polohe basic
// shift1 pocuva vrchnak
// shift2 posuva MDA  

MM=5;  // pocet vyrobkov na sirku
NN=4;  // pocet vyrobkov na hlbku

// F1..F4 - povolenie pouzitia filamentov
// MONOchromatic - pouzitie iba jedneho filamentu - ked skusame zrnitost modelu (1 filament 13min 4filamenty 1h3min)

F1=true;    // [0:Enabled 1:Disabled] Extruder_1
F2=true;    // [0:Enabled 1:Disabled] Extruder_2
F3=true;    // [0:Enabled 1:Disabled] Extruder_3
F4=true;    // [0:Enabled 1:Disabled] Extruder_4
MONO=false; // [0:Enabled 1:Disabled] 

// Suhvezdia juznej pologuje
// --- anticke
// Orion (Orion)
// Crux (Juzny Kriz)
// Cygnus (Labut)
// Hydra (Hydra - 9-hlava ludozrutka)
// Centaurus (Kentaur)  (nachadza sa v nom Apha Centauri ...najblizsi hviezdny system k nasemu slnku)
// Carina (Kyl) (povodne sucast bajnej lode Argo) Obsahuje Canopus - 2.najjasnejsiu hviezdu nocnej oblohy
// Vela (Plachy)
// Puppis (Korma) ... spolu s Velou a Carinou tvorili bajnu lod Argo
// Scorpius (Skorpion)
// Sagittarius (Strelec) ... pocas zimi ukazuju najjasnejsie casti mliecnej drahy
// Eridanus (Eridanus) ... dlha "nebezska rieka" na konci zdobena ziarivou hviezdou Achernar
// --- novodobe (objavene 17-18.storoci) 
// Pavo (Pav) 
// Dorado (Meciar) ... meciarom sa mysli druh ryby s mecom namiesto hornej pery :-)
// Tucana (Tukan)
// Apus (Rajka)
// Volans (Lietajuca ryba)
// Chamaeleon (Chameleon)
// Phoenix (Fenix) ... jednodnovy vtak, co na konci dna odletel a zhorel, lebo sa dotkol slnka
// Octans (Oktant) obsahuje juznu polarku - Polaris Australis)   iba Polaris je severna polarka
// Antlia (Vyveva) ...odsavacka ...ale suhvezdie ma skor tvar vejara na palici
// Fornax (Pec)
// Horologium (Kyvadlove hodiny)
// Microscopium (Mikroskop)
// Pyrix (Kompas)
// Mensa (Stolovy vrch)
// ---

/* [COLORS] */
// Svetla farebna schema (krabicky, skrinky, stoziare, anteny)
C1="#c0c0c0"; // Extruder_1 Biela
C2="#c09090"; // Extruder_2 Cervena
C3="#90c090"; // Extruder_3 Zelena
C4="#9090c0"; // Extruder_4 Modra
// Tmava farebna schema (routre, suciastky)
C5="#505050"; // Extruder_1 Siva plechy chassis
C6="#101010"; // Extruder_2 Cierna - konektory
C7="#c0c0c0"; // Extruder_3 Kovova - chladice
C8="#4040c0"; // Extruder_4 Zelena/Modra - PCB doska plosneho spoja
C9="#707070"; // Extruder_1 Siva plechy chassis, trosku ina kvoli rozliseniu

// GREY varianta svetlej farebnej schemy (skatulky,skrinky,stoziare)
G1="#c0c0c0"; // Extruder_1 Biela                    (was #c0c0c0)
G2="#9e9e9e"; // Extruder_2 Cervena                  (was #c09090)
G3="#acacac"; // Extruder_3 Zelena                   (was #90c090)
G4="#959595"; // Extruder_4 Modra                    (was #9090c0)
G5="#505050"; // Extruder_1 Siva plechy chassis      (was #505050) // GREY Varianta tmavej farebnej chemy (routre)
G6="#101010"; // Extruder_2 Cierna - konektory       (was #101010)
G7="#c0c0c0"; // Extruder_3 Kovova - chladice        (was #c0c0c0)
G8="#4f4f4f"; // Extruder_4 Zelena/Modra - PCB doska (was #4040c0)
G9="#707070"; // Extruder_1 Siva plechy chassis 2    (was #707070)

/* [EXTRUDERS] */
// extrudery, ktore idu do systemu ako premmena "e" do "F"

EXTRUDER_1=1;
EXTRUDER_2=2;
EXTRUDER_3=3;
EXTRUDER_4=4;

/* [COLOR_INDEX] */
// indexy farieb (tu neriesime farebnu/grey schemu)

WHITE=1;  // zakladny material - mramorovy filament
RED=2;
GREEN=3;
BLUE=4;
PLATE=5;  // vonkajsie plechy - base
RUBER=6;  // umelohmotne obaly
METAL=7;  // kov chladicov
BOARD=8;  // doska plosnych spojov
PLATX=9;  // vonkajsie plechy - trochu inde kvoli rozliseniu - cover

FF=[0,F1,F2,F3,F4]; // povolenie jednotlivych extruderov
// pouzitie farebnych filamentov
FC = (MONO==false) ? ["",C1,C2,C3,C4,C5,C6,C7,C8,C9] // farebne
                   : ["",G1,G2,G3,G4,G5,G6,G7,G8,G9] // sive
                   ; // pridelenie RGB jednotlivymi farebnym indexom

FE = (MONO==false) ? [0 ,1 ,2 ,3 ,4 ,1 ,2 ,3 ,4 ,1 ] // farebne
                   : [0 ,1 ,1 ,1 ,1 ,1 ,1 ,1 ,1 ,1 ] // sive
                   ; // pridelenie extruderov jedotlivym farebnym idexom

// O com je taky zlozity model farieb ?
// aby jednemu extruderu mohlo byt pridelenych viacero farieb

/* [Dimensions] */
uniBox=object(
  width=44.0,    // standartna sirka 19" v mierke 1:10
  depth=26.5,    // hlbka bezneho 1RU switcha
  hight=5.0,     // 1RU ... by malo byt 44.5mm 1:10 bude 5mm
  tick=0.6,      // 0.4 hrubka jednej pevnej dosky objektu
  faceTick=1.0,  // hrubka prednej listy
  portWidth=1.2, // sirka diery portu
  portSpace=1.6, // rozostup medzi portami (zahrnajuci aj sirku portu)
  portHight=0.8, // vyska portu (USB sa pocita ako polovica tejto vysky)
  portDepth=2.0, // hlbha gumenej casti portu za celom routra

  cubes=[
    // [index_farby,xx,yy,ww,dd,hh],
    [PLATE,2,8,2,1.0,2],    // stabilizator napatia lavy
    [PLATE,5,8,2,1.0,2],    // stabilizator napatia pravy
    [METAL,2,5,0.6,1.6,1],  // lava poistka
    [METAL,5,5,0.6,1.6,1],  // prava poistka
    [RUBER,2,0,6,4,3],      // oddelovacia bezpecnostna cast PSU
    [PLATE,8,4,0.4,17,3.5], // bezpecnosta oddelovacia mriezka medzi PSU a DATA
    // ---
    [METAL,15,10,7,7,1.6],  // Hlavny SoC
    [PLATE,10,4,3,3,1],     // Mgmt SoC
    [PLATE,16,20,3,3,1],    // FLASH
    [RUBER,12,10,1,10,2],   // lavy  pamatovy modul DIMM-1
    [RUBER,10,10,1,10,2],   // pravy pamatovy modul DIMM-2
    [PLATX,16,4,4,4,1],     // FPGA 1 z lava
    [PLATX,22,4,4,4,1],     // FPGA 2
    [PLATX,28,4,4,4,1],     // FPGA 3
    [PLATX,34,4,4,4,1],     // FPGA 4
    [PLATE,24,16,2.5,2.5,1],    // RAM-1 zadny vlavo
    [PLATE,24,11,2.5,2.5,1],    // RAM-2 predny
    [PLATE,28,16,2.5,2.5,1],    // RAM-3
    [PLATE,28,11,2.5,2.5,1],    // RAM-4
    [PLATE,32,16,2.5,2.5,1],    // RAM-5
    [PLATE,32,11,2.5,2.5,1],    // RAM-6
    [PLATE,36,16,2.5,2.5,1],    // RAM-7
    [PLATE,36,11,2.5,2.5,1],    // RAM-8 predny vpravo
  ],             // komponenty/kvadrove - chipy, pamatove moduly a tak
  cyls=[
    // [index_farby,xx,yy,rr,hh],
    [PLATX,3,13,1.2,3], // lavy predny kondenzator maleho vystupneho napatia zdroja
    [PLATX,6,13,1.2,3], // pravy predny kondenzator
    [PLATX,3,16,1.2,3], // lavy zadny kondenzator
    [PLATX,6,16,1.2,3], // pravy predny kondenzator
  ],
  mdaWidth=16,   // sirka MDA modulu
  mdaHight=1.6,  // vyska MDA modulu
  mdaDepth=23,   // hlbka MDA modulu
  mdaAtx=24,     // odsadenie modula zlava (normalne cca 15)
  mdaAtz=2.4,    // odsadenie modulu MDA od vyrobnej podlozky
  mda=true,      // ci MDA modul je/nieje obsiahnuty
  mdaScrewR=0.6, // polomer uchytnej skrutky
  mdaScrewT=1.0, // hrubka hlavy (odstup od celneho plechu) uchytnej skrutky
  mdaPorts=[0,1,1,1,1,1,1,1,1,0],  // porty v MDA module
  //ports=[0,0,0,0,0,0,3,0,2,1,1,1,0,1,1,1,1,1,1,0,1,1,1,1,1,1,0,0], // vyrezy v cele routra, i zadne casti ... podla portov
  ports=[0,4,4,4,4,3,0,2,1,5,5,4,5,5,1,1,1,1,0,1,1,1,1,1,1,0,0], // vyrezy v cele routra, i zadne casti ... podla portov
  psu="dc48v-orion", //typ zdroja napajania
  //ports=[],
  spo=0.2,       // spo pre objekt, specialne pre spodne uchytky
  spi=0.2,       // spi pre objekt, speciane pre roztiahnutie gumy vzadu na portoch
);
// ports:
// 0-plech 1-1xPort 2-2xPort 3-2xPort+USB 4-plechSVyrezmi 5-portSVyrezmi
// Cat-6 RJ-45 connector with=11.7mm depth=21.5mm hight=8.1mm
// cube([1.2,2.2,0.8]); - diera pre rj45
box1=object(uniBox);
mda1=object(uniBox,
   type="cover",      // typ MDA ...napriklad iba krytka
);
module F(e,c) {
// e = extruder, c = color
// 0.299·R + 0.587·G + 0.114 = vzorec transformacie RGB na GREY
  if((FF[e]==true) && (e==FE[c])) { color(FC[c]) children(); }
  else {}
}

module putCubes(f,cubes) {
// poklada na plochu s ref. [0,0,0]
// rozne "cubes"/kvadre
// pole cubes ma nasledujuci format
// [farba,xx,yy,ww,dd,hh] 
// ... cize farba/filament podla COLOR_INDEX, 
// xx a yy su suradnice, 
// ww,dd,hh su rozmery kvadra
    for(i=[0:1:len(cubes)-1]) {
        c=cubes[i];
        F(f,c[0]) {
            translate([c[1],c[2],0]) 
            cube([c[3],c[4],c[5]]);
        } //kvader
    } //cyklus
} // modul


module putCyls(f,cyls) {
// poklada na plochu s ref. [0,0,0]
// rozne "cubes"/kvadre
// pole cubes ma nasledujuci format
// [farba,xx,yy,rr,hh] 
// ... cize farba/filament podla COLOR_INDEX, 
// xx a yy su suradnice, 
// rr a hh su polomer a vyska valca
    for(i=[0:1:len(cyls)-1]) {
        c=cyls[i];
        F(f,c[0]) {
            translate([c[1],c[2],0]) 
            cylinder(h=c[4],r=c[3]);
        } //kvader
    } //cyklus
} // modul



module uniBoxBase(f,p=box1,t="orion") {
// spodna cast pizzaBox-u s prednym celom
// referencny bod je vredu vlavo dole v rohu celneho plechu
    union() {
    F(f,PLATE) union() {
        translate([0,0,0]) cube([p.width,p.depth,p.tick]); // zakladny plech
        difference() {
        translate([p.tick,0,0]) cube([p.width-2*p.tick,p.faceTick,p.hight-p.tick]); // celo chassis
            for (i=[0:1:len(p.ports)-1]) {
                //x=p.width-i*p.portSpace;
                x=2*p.tick+i*p.portSpace;
                if(p.ports[i]==0) {} // plech
                if(p.ports[i]==1) { // bezny jednoradovy port
                    translate([x,-1,p.tick*2])    // SFP Port
                    cube([p.portWidth,2+p.faceTick,p.portHight]); // jedna diera
                }
                if(p.ports[i]==2) { // dva porty nad sebou
                    translate([x,-1,p.tick*2+head*3])    // vrchna diera
                    cube([p.portWidth,2+p.faceTick,p.portHight]); 

                    translate([x,-1,p.tick*2])    // spodna diera
                    cube([p.portWidth,2+p.faceTick,p.portHight]); 
                }
                if(p.ports[i]==3) { // dva porty nad sebou a medzi nimi jeden tenky-USB
                    translate([x,-1,p.tick*2+head*5])    // vrchna diera
                    cube([p.portWidth,2+p.faceTick,p.portHight]); 

                    translate([x,-1,p.tick*2+head*3])    // stredna diera pre USB porta
                    cube([p.portWidth,2+p.faceTick,p.portHight/2]); 

                    translate([x,-1,p.tick*2])    // spodna diera 
                    cube([p.portWidth,2+p.faceTick,p.portHight]); 
                }
                if(p.ports[i]==4) { // plech s chladiacimi vyrezmi
                    translate([x,-1,p.tick*2+head*3]) //lavy horny chladiaci vyrez
                    cube([head,1+head,p.hight/3]);
                    translate([x+p.portSpace/2,-1,p.tick*2+head*3]) //pravy horny chladiaci vyrez
                    cube([head,1+head,p.hight/3]);
                }
                if(p.ports[i]==5) { // bezny jednoradovy port a nad nim plech s chladiacimi vyrezmi
                    translate([x,-1,p.tick*2+head*3]) //lavy horny chladiaci vyrez
                    cube([head,1+head,p.hight/3]);
                    translate([x+p.portSpace/2,-1,p.tick*2+head*3]) //pravy horny chladiaci vyrez
                    cube([head,1+head,p.hight/3]);

                    translate([x,-1,p.tick*2])    // SFP Port
                    cube([p.portWidth,2+p.faceTick,p.portHight]); // jedna diera
                }
            }
            if(p.mda==true) {  // vyrez pre MDA modul
                translate([p.mdaAtx,-1,p.mdaAtz])
                cube([p.mdaWidth,p.faceTick+2,p.mdaHight]); //vyrez pre modul
            }
        } //diff
        if(p.mda==true) {  // zarazky vo vyreze pre MDA modul
            translate([p.mdaAtx,p.faceTick,p.mdaAtz]) rotate([90,0,0])
            linear_extrude(p.tick) 
            polygon([[0,p.tick+slice],[p.mdaHight,p.mdaHight],[0,p.mdaHight], // body lavej trojuholnikovej zarazka
                     [p.mdaWidth,p.tick+slice],[p.mdaWidth,p.mdaHight],[p.mdaWidth-p.mdaHight,p.mdaHight]],  //body pravej trojuholnikovej zarazky
                     [[0,1,2],[3,4,5]] // cesty lavej a pravej trojuholnikovej zarazky
            ); // zarazky, zabranujuce prepadu MDA do vnutra chassis v pripade zleho zalozenia (ak vnutorna strana modulu nezapadne do zbernice)

        }
        difference() { // lavy predny zachyt
            translate([p.tick+p.spo,p.faceTick,p.tick])
                cube([p.tick*3,p.depth/10,p.hight/2]);
            translate([p.tick+p.spo,p.faceTick,p.hight/3+p.spo])  
                rotate([-90,0,0])
                cylinder(h=p.depth, d=p.hight/4);
        }
        difference() { // pravy predny zachyt
            translate([p.width-p.tick-p.tick*3-p.spo,p.faceTick,p.tick])
                cube([p.tick*3,p.depth/10,p.hight/2]);
            translate([p.width-p.tick-p.spo,p.faceTick,p.hight/3+p.spo])  
                rotate([-90,0,0])
                cylinder(h=p.depth, d=p.hight/4);
        }
        difference() { // lavy zadny zachyt
            translate([p.tick+p.spo,p.depth-p.depth/10-p.tick,p.tick])
                cube([p.tick*3,p.depth/10,p.hight/2]);
            translate([p.tick+p.spo,p.depth-p.depth/10-p.tick-0.001,p.hight/3+p.spo])  
                rotate([-90,0,0])
                cylinder(h=p.depth+0.002, d=p.hight/4);
        }
        difference() { // pravy zadny zachyt
            translate([p.width-p.tick-p.tick*3-p.spo,p.depth-p.depth/10-p.tick,p.tick])
                cube([p.tick*3,p.depth/10,p.hight/2]);
            translate([p.width-p.tick-p.spo,p.depth-p.depth/10-p.tick-0.001,p.hight/3+p.spo])  
                rotate([-90,0,0])
                cylinder(h=p.depth+0.002, d=p.hight/4);
        }
        if(p.psu=="dc48v-orion") {
            translate([2*p.portSpace,-1,2*p.tick]) cube([p.portSpace,1,p.portHight]);  
            translate([4*p.portSpace,-1,2*p.tick]) cube([p.portSpace,1,p.portHight]);  
        }
    } //uni PLATE
    F(f,BOARD) difference() {
        translate([p.tick,p.faceTick,p.tick]) 
            cube([p.width-2*p.tick,p.depth-p.tick-p.faceTick,p.tick]);  // zakladna doska plosnych spojov - PCB - BOARD

            //odrezky z PCB aby to nepreblikovalo
            translate([p.tick-0.001,p.faceTick-0.001,p.tick-0.001])                   // lavy predny zachyt
                cube([p.tick*3+0.001,p.depth/10+0.001,p.hight/2+0.002]);

            translate([p.width-p.tick-p.tick*3,p.faceTick-0.001,p.tick-0.001]) // pravy predny zachyt
                cube([p.tick*3+0.001,p.depth/10+0.001,p.hight/2+0.002]);

            translate([p.tick-0.001,p.depth-p.depth/10-p.tick,p.tick-0.001])   // lavy zadny zachyt
                cube([p.tick*3+0.001,p.depth/10+0.001,p.hight/2+0.002]);

            translate([p.width-p.tick-p.tick*3,p.depth-p.depth/10-p.tick,p.tick-0.001]) // pravy zadny zachyt
                cube([p.tick*3+0.001,p.depth/10+0.001,p.hight/2+0.002]);
    } //diff BOARD
    F(f,PLATE) union() {
        if(p.mda==true) { // opora a zmernica, privedena ku koncu MDA
            xx=p.mdaAtx-p.tick-p.spo;
            wx=p.mdaWidth+2*(p.tick+p.spo);

            translate([xx,p.mdaDepth-p.faceTick,p.tick*2])
            cube([wx,p.faceTick*2,p.mdaAtz-p.tick*2]);  // podlozka zbernice MDA

            translate([xx,p.mdaDepth,p.tick*2])
            cube([wx,p.faceTick,p.mdaAtz]);     // zadna stena zbernice MDA 

            translate([xx,p.mdaDepth-p.tick,p.tick*2+p.mdaAtz])
            cube([wx,p.faceTick+p.tick,p.tick]);  // horna zarazka zbernice MDA 

            translate([xx,p.mdaDepth-p.faceTick,p.tick*2])
            cube([p.tick,p.faceTick*2,p.mdaAtz+p.tick]);  // lava opora hornej zarazky zbernice MDA

            translate([xx+p.mdaWidth+p.tick+2*p.spo,p.mdaDepth-p.faceTick,p.tick*2])
            cube([p.tick,p.faceTick*2,p.mdaAtz+p.tick]);  // prava opora hornej zarazky zbernice MDA
        }
    }
    F(f,RUBER) union() {
            for (i=[0:1:len(p.ports)-1]) {
                //x=p.width-i*p.portSpace;
                x=2*p.tick+i*p.portSpace;
                if(p.ports[i]==0) {} // plech
                if(p.ports[i]==1) { // bezny jednoradovy port
                    translate([x,p.faceTick,p.tick*2]) union() {
                    //cube([p.portWidth,2+p.faceTick,p.portHight]);
                    cube([p.portWidth,p.portDepth,p.portHight+p.spi]);
                    cube([p.portSpace,p.portDepth/2,p.portHight+p.spi]);
                    }
                }
                if(p.ports[i]==2) { // dva porty nad sebou
                    translate([x,p.faceTick,p.tick*2]) union() {
                    //cube([p.portWidth,2+p.faceTick,head*3+p.portHight]); 
                    cube([p.portWidth,p.portDepth,head*3+p.portHight+p.spi]); 
                    cube([p.portSpace,p.portDepth/2,head*3+p.portHight+p.spi]); 
                    }
                }
                if(p.ports[i]==3) { // dva porty nad sebou a medzi nimi jeden tenky-USB
                    translate([x,p.faceTick,p.tick*2]) union() {
                    //cube([p.portWidth,2+p.faceTick,head*5+p.portHight]); 
                    cube([p.portWidth,p.portDepth,head*5+p.portHight+p.spi]); 
                    cube([p.portSpace,p.portDepth/2,head*5+p.portHight+p.spi]); 
                    }
                }
                if(p.ports[i]==4) {} // plech s chladiacimi vyrezmi ...tu nerobime nic
                if(p.ports[i]==5) {  // bezny jednoradovy port s chladiacimi vyrezmi
                    translate([x,p.faceTick,p.tick*2]) union() {
                    //cube([p.portWidth,2+p.faceTick,p.portHight]);
                    cube([p.portWidth,p.portDepth,p.portHight+p.spi]);
                    cube([p.portSpace,p.portDepth/2,p.portHight+p.spi]);
                    }
                }
            }
    } // uni RUBER
    //F(f,METAL) union() {
    //    p2=p.tick*2;
    //    w2=p.width/10;
    //    d2=p.depth/10;
    //    translate([p.width/2-w2,p.depth/2-d2,p2])  // SoC - hlavny chip routra
    //        cube([2*d2,2*d2,p2]);
    //} //uni METAL
    translate([p.tick,p.faceTick,p.tick])  {
        putCubes(f,p.cubes); // polozenie vsetkych chipov na doske
        putCyls(f,p.cyls);   // polozenie vsetkych valcov
    } // kocky a valce
    } // uni module
}

module uniBoxCover(f,p=box1) {
// horna cast pizzaBox-u, prikryvajuca vsetko
// tu vo vyrobnej polohe.
// referencny bod je vpredu vlavo dole pred rohom plechu
    F(f,PLATX) union() {
        translate([0,0,0]) cube([p.width,p.depth,p.tick]); // vrchny plech
        translate([0,0,0]) cube([p.tick,p.depth,p.hight-p.tick]); // pravy plech
        translate([p.width-p.tick,0,0]) cube([p.tick,p.depth,p.hight-p.tick]); //lavy plech
        translate([0,p.depth-p.tick,0]) cube([p.width,p.tick,p.hight-p.tick]); //zadny plech

        d1=p.hight/4;  // priemer valca zachytneho body dekla
        r1=d1/2;       // polomer valca zachytneho body
        h1=p.depth/10; // dlzka zachytu smerom do hlbky

        translate([p.tick-spi,p.faceTick,p.hight*2/3])  //lavy predny zachyt
            rotate([-90,0,0])
            intersection() {
                cylinder(h=h1,d=d1);
                translate([0,-r1,0])
                cube([d1,d1,h1]);
            }

        translate([p.width-p.tick+spi,p.faceTick,p.hight*2/3])  //pravy predny zachyt
            rotate([-90,0,0])
            intersection() {
                cylinder(h=h1,d=d1);
                translate([-d1,-r1,0])
                cube([d1,d1,h1]);
            }

        translate([p.tick-spi,p.depth-h1-p.tick,p.hight*2/3])  //lavy zadny zachyt
            rotate([-90,0,0])
            intersection() {
                cylinder(h=h1,d=d1);
                translate([0,-r1,0])
                cube([d1,d1,h1]);
            }

        translate([p.width-p.tick+spi,p.depth-h1-p.tick,p.hight*2/3])  //pravy predny zachyt
            rotate([-90,0,0])
            intersection() {
                cylinder(h=h1,d=d1);
                translate([-d1,-r1,0])
                cube([d1,d1,h1]);
            }

    }
}

module uniBoxMDA(f,p=box1) {  // Media Dependent Adapter ...pouziva ten isty objekt ako krabica, do ktorej sa strka
    F(f,PLATX) union() {
        translate([0,0,0]) cube([p.mdaWidth,p.mdaDepth,p.tick]); // zakladna doska modulu
        translate([0,0,0]) cube([p.mdaWidth,p.tick,p.mdaHight]); // celny plech modulu
        translate([p.mdaScrewR,-p.mdaScrewT,p.mdaScrewR]) rotate([-90,0,0]) cylinder(h=p.mdaScrewT,r=p.mdaScrewR);            // lava skrutka
        translate([p.mdaWidth-p.mdaScrewR,-p.mdaScrewT,p.mdaScrewR]) rotate([-90,0,0]) cylinder(h=p.mdaScrewT,r=p.mdaScrewR); // prava skrutka
    } //PLATE union
    F(f,BOARD) union() {
        translate([p.tick,p.tick,p.tick]) cube([p.mdaWidth-2*p.tick,p.mdaDepth-p.faceTick,slice]);  // (modra) doska plosnych spojov modulu
    }
}
module basicUniBox(f,p=box1) {
    translate([0,0,0]) uniBoxBase(f,p);   // zakladna doska
    translate([p.width,shift1,p.hight]) rotate([0,-180,0]) uniBoxCover(f,p); //vrchnak
    if(p.mda==true) {
        translate([p.mdaAtx,-shift2,p.mdaAtz]) uniBoxMDA(f,mda1); //zasuvny modul
    }
}

module plateUniBox(f,p=box1) {
    translate([0,0,0]) uniBoxBase(f,p);                      // zakladna doska
    translate([p.width+spp,0,0]) uniBoxCover(f,p);           // vrchnak
    if(p.mda==true) {
        translate([2*(p.width+spp),0,0]) uniBoxMDA(f,p); //MDA modul
    }
}

module preview(f,preview=preview) {
    if(preview=="basic") basicUniBox(f,box1);
    if(preview=="plate") plateUniBox(f,box1);
}

preview(EXTRUDER_1); // zobrazenie vsetkych styroch materialov
preview(EXTRUDER_2);
preview(EXTRUDER_3);
preview(EXTRUDER_4);

