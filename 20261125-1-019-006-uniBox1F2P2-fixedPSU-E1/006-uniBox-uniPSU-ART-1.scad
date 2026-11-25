// uniBox, uniMDA - for now pizzaBox Chasiss only
// 20260917, Ondrej DURAS NOKIA Public OpenWare GNU/GPLv2
/* [To Do] */
/*
 ... to "To Do" vyssie musi byt ako samostatna poznamka kvoli folding-syntaxu.

 Trebalo by nasledovne:
 1. prehladat retazec mda ...avsak asi modulu uniBoxMDA bude treba pridat
    parentny objekt triedy uniBox, lebo odtial si berie mraky parametrov

 2. v module uniBoxBase treba p.mda=true/false zmenit na p.mda=[mda0,mda1,...]
    teda dat boxu sancu, aby mohol mat viacero MDA
    ... a toto nasledne prerobit na cyklus vo vsetkych materialovych/filamentovych selciach

 3. dorobit port typu prazdny CPAK (siroky prazdny port)

 4. dorobit modularne PSU (AC aj DC)

*/

/* [PREVIEW] */
preview="basic"; // [basic,plate,basic_all,plate_all,fan,psu,mda_all,plate_big,triada,ART_1,ART_K2,ART_F,ART_F2,ART_P,ART_P2]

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

/* [Template uniMDA] */
uniMDA=object(
  tick=0.6,      // 0.4 hrubka jednej pevnej dosky objektu ...zdedene z uniBox-u

  mda=true,      // ci MDA modul je/nieje obsiahnuty
  mdaWidth=16,   // sirka MDA modulu
  mdaHight=1.6,  // vyska MDA modulu
  mdaDepth=23,   // hlbka MDA modulu
  mdaAtx=24,     // odsadenie modula zlava (normalne cca 15)
  mdaAtz=2.4,    // odsadenie modulu MDA od vyrobnej podlozky
  mdaScrewR=0.6, // polomer uchytnej skrutky
  mdaScrewT=1.0, // hrubka hlavy (odstup od celneho plechu) uchytnej skrutky
  mdaPorts=[0,1,0,2,2,2,0,3,3,0],  // porty v MDA module (10x ale na krajoch musia byt 0)
  mdaCubes=[ // chipy MDA modulu
     // [color_index,xx,yy,ww,dd,hh],
     [METAL,1,14,2,4,0.6], // stabilizator napatia
     [METAL,4,8,5,5,0.6], // hlavny FPGA, max1.0!!
     //[PLATX,11,8,4,2,0.6], // predny pamatovy chip
     [PLATX,11,17,2,2,0.6], // zadny pamatovy chip
     [PLATX,11,14,2,2,0.6], // treti pamatovy chip
     [PLATX,11,11,2,2,0.6], // druhy pamatovy chip
     [PLATX,11, 8,2,2,0.6], // predny pamatovy chip
     [PLATE,2,20,5,1,0.6], // lavy zbernicovy oddelovac
     [PLATE,8,20,5,1,0.6], // lavy zbernicovy oddelovac
  ], // chipy MDA modulu
);

/* [Template uniFan fan1 fan2] */
uniFan=object(
    fan=true, // je,alebo nieje v boxe ventilator
    fanX=2,   // umiestnenie ventilatora
    fanY=19, 
    fanWidth=15, // rozmery ventilatora 20max
    fanDepth=7,
    fanHightL=3.0,  // zakladna vyska ventilatora (boxu difuzora a lopatiek)
    fanHightH=3.2,  // vyska vystupkov ventilatora (rotora)
    fanCylIn=2,     // polomer vnutorneho valca - rotora
    fanCylOut=5,    // polomer vonkajsieho valcoveho vyrezu
    fanBlades=7,    // pocet lopatiek ventilatora
    fanTick=0.6,    // 0.4 hrubka lopatky ventilatora
);

fan1=object(uniFan);  // pre ART_K2

fan2=object(uniFan,   // pre ART_F
  fanWidth=11, // rozmery ventilatora
);

/* [Template uniPSU psu1 psu2] */
uniPSU=object(
    psu=true, // je, alebo nieje v boxe zdroj napajania
    psuX=3.0, // umiestnenie stvrca vsunutia zdroja napajania v cele routra
    psuZ=0.0, //
    psuType="DC48V", //typy DC48V AC230V (EU) AC110V (US)  
    psuWidth=4.0,
    psuHight=3.0,
    psuDepth=15.0, // hlbka tela zdroja
    psuDepthH=2,   // hlbha rucky/uchytu ..smerom od X-ovej osi k pozorovatelovi do -minus hodnot
    psuTick=0.6,
    psuConDep=3.0, // hlbka klinoveho vyrazu konektora (vyska trojuholnika voci zadnej stene zdroja)

);
psu1=object(uniPSU,
    psuX=3.0, // umiestnenie stvrca vsunutia zdroja napajania v cele routra
    psuZ=0.0, //
);

psu2=object(uniPSU,
    psuX=8.4, // umiestnenie stvrca vsunutia zdroja napajania v cele routra
    psuZ=0.0, //
);

/* [Template uniBox] */
uniBox=object(uniMDA,
  width=44.0,      // standartna sirka 19" v mierke 1:10
  depth=26.5,      // hlbka bezneho 1RU switcha
  hight=5.4,       // 5.0 1RU ... by malo byt 44.5mm 1:10 bude 5mm
  tick=0.6,        // 0.4 hrubka jednej pevnej dosky objektu
  holderLength=2.0,// nasobitel dlzky holdera 1=1/10*depth
  faceTick=1.0,    // hrubka prednej listy

  portWidth=1.2, // sirka diery portu
  portSpace=1.6, // rozostup medzi portami (zahrnajuci aj sirku portu)
  portHight=0.8, // vyska portu (USB sa pocita ako polovica tejto vysky)
  portDepth=2.0, // hlbha gumenej casti portu za celom routra

  mda=[uniMDA],  // defaultny MDA modul z templatu
  fan=[uniFan],
  psu=[],        //typy zdrojov napajani, ak niesu definovane, tak sa uvazuje nemodularny interny 2x DC48V

  cubes=[
    // [index_farby,xx,yy,ww,dd,hh],
    [PLATE,2,8,2,3.0,2],    // stabilizator napatia lavy
    [PLATE,5,8,2,3.0,2],    // stabilizator napatia pravy
    [METAL,2,5,0.6,1.6,1],  // lava poistka
    [METAL,5,5,0.6,1.6,1],  // prava poistka
    [RUBER,2,0,6,4,3],      // oddelovacia bezpecnostna cast PSU
    //[PLATE,8,4,0.4,17,3.5], // bezpecnosta oddelovacia mriezka medzi PSU a DATA - dlha
    [PLATE,8,4,0.4,13,3.5], // bezpecnosta oddelovacia mriezka medzi PSU a DATA - kratka
    //[RUBER,2,17.5,20,7,3.2], // umiestnenie a rozmery ventilatora - experimentale
    // ---
    [METAL,15,10,7,7,1.6],  // Hlavny SoC
    [PLATE,10,3,3,3,1],     // Mgmt SoC
    [PLATE,18,19,3,3,1],    // FLASH
    [RUBER,12,7,1,10,2],   // lavy  pamatovy modul DIMM-1
    [RUBER,10,7,1,10,2],   // pravy pamatovy modul DIMM-2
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
  
  //ports=[0,0,0,0,0,0,3,0,2,1,1,1,0,1,1,1,1,1,1,0,1,1,1,1,1,1,0,0], // vyrezy v cele routra, i zadne casti ... podla portov
  ports=[0,4,4,4,4,3,0,2,1,5,5,4,5,5,1,1,1,1,0,1,1,1,1,1,1,0,0], // vyrezy v cele routra, i zadne casti ... podla portov
  // 0 - plech
  // 1 - jednoduchy port
  // 2 - dva ethernety nad sebou
  // 3 - dva ethernety a medzi nimi USB
  // 4 - plech s vetracimi vyrezmi
  // 5 - plech vetracimi vyrezmi a ethernetovy portom

  //ports=[],
  spo=0.2,       // spo pre objekt, specialne pre spodne uchytky
  spi=0.2,       // spi pre objekt, speciane pre roztiahnutie gumy vzadu na portoch
);
// ports:
// 0-plech 1-1xPort 2-2xPort 3-2xPort+USB 4-plechSVyrezmi 5-portSVyrezmi
// Cat-6 RJ-45 connector with=11.7mm depth=21.5mm hight=8.1mm
// cube([1.2,2.2,0.8]); - diera pre rj45
box1=object(uniBox);

/* [MDA_modules] */
mda0=object(uniBox,
  type="mdaCover",      // typ MDA ...napriklad iba krytka
  mdaCubes=[],
  mdaPorts=[0,0,0,0,0,0,0,0,0,0],  // porty v MDA module (10x ale na krajoch musia byt 0)
);

mda1=object(uniBox,
  type="mda8xRJ",
  mdaPorts=[0,1,1,1,1,1,1,1,1,0],  // porty v MDA module (10x ale na krajoch musia byt 0)
);

mda2=object(uniBox,
  mdaAtx=14.4,     // odsadenie modula zlava (normalne cca 15)
  mdaAtz=2.4,    // odsadenie modulu MDA od vyrobnej podlozky
  type="mda2xSfp",
  mdaPorts=[0,0,0,1,0,0,1,0,0,0],  // porty v MDA module (10x ale na krajoch musia byt 0)
);

mda3=object(uniBox,
  type="mda1xPack",
  mdaPorts=[0,0,0,0,3,3,0,0,0,0],  // porty v MDA module (10x ale na krajoch musia byt 0)
);

mda4=object(uniBox,
  type="mda2xPack",
  mdaPorts=[0,0,3,3,0,0,3,3,0,0],  // porty v MDA module (10x ale na krajoch musia byt 0)
);

mda5=object(uniBox,
  type="mda4xSFP",
  mdaPorts=[0,2,0,2,0,0,2,0,2,0],  // porty v MDA module (10x ale na krajoch musia byt 0)
);



/* [Access RouTers ART_1] */

ART_1=object(uniBox,
  ports=[0,0,0,0,0,3,0,1,1,1,1,0,1,1,1,1,1,1,0,1,1,1,1,1,1,0,0], // vyrezy v cele routra, i zadne casti ... podla portov
  mda=[],
  fan=[],


  cubes=[
    // [index_farby,xx,yy,ww,dd,hh],
    [PLATE,2,8,2,3.0,2],    // stabilizator napatia lavy
    [PLATE,5,8,2,3.0,2],    // stabilizator napatia pravy
    [METAL,2,5,0.6,1.6,1],  // lava poistka
    [METAL,5,5,0.6,1.6,1],  // prava poistka
    [RUBER,2,0,6,4,3],      // oddelovacia bezpecnostna cast PSU
    [PLATE,8,4,0.4,17,3.5], // bezpecnosta oddelovacia mriezka medzi PSU a DATA - dlha
    //[PLATE,8,4,0.4,13,3.5], // bezpecnosta oddelovacia mriezka medzi PSU a DATA - kratka
    //[RUBER,2,17.5,20,7,3.2], // umiestnenie a rozmery ventilatora - experimentale
    // ---
    [METAL,13,10,7,7,1.6],  // Hlavny SoC
    [PLATE,10,3,3,3,1],     // Mgmt SoC
    [RUBER,16,20,3,3,1],    // FLASH
    //[RUBER,12,7,1,10,2],   // lavy  pamatovy modul DIMM-1
    //[RUBER,10,7,1,10,2],   // pravy pamatovy modul DIMM-2
    [PLATX,16,4,4,4,1],     // FPGA 1 z lava
    [PLATX,22,4,4,4,1],     // FPGA 2
    [PLATX,28,4,4,4,1],     // FPGA 3
    [PLATX,34,4,4,4,1],     // FPGA 4
    [PLATE,24,18,2.5,2.5,1],    // RAM-1 zadny vlavo
    [PLATE,24,12,2.5,2.5,1],    // RAM-2 predny
    [PLATE,28,18,2.5,2.5,1],    // RAM-3
    [PLATE,28,12,2.5,2.5,1],    // RAM-4
    [PLATE,32,18,2.5,2.5,1],    // RAM-5
    [PLATE,32,12,2.5,2.5,1],    // RAM-6
    [PLATE,36,18,2.5,2.5,1],    // RAM-7
    [PLATE,36,12,2.5,2.5,1],    // RAM-8 predny vpravo
  ],             // komponenty/kvadrove - chipy, pamatove moduly a tak
);

/* [Access RouTers ART_K2] */

ART_K2=object(uniBox,
  ports=[0,0,0,0,0,3,0,1,1,1,1,0,1,1,1,1,1,1,0,1,1,1,1,1,1,0,0], // vyrezy v cele routra, i zadne casti ... podla portov
  fan=[fan1],
  mda=[mda1],

  cubes=[
    // [index_farby,xx,yy,ww,dd,hh],
    [PLATE,2,8,2,3.0,2],    // stabilizator napatia lavy
    [PLATE,5,8,2,3.0,2],    // stabilizator napatia pravy
    [METAL,2,5,0.6,1.6,1],  // lava poistka
    [METAL,5,5,0.6,1.6,1],  // prava poistka
    [RUBER,2,0,6,4,3],      // oddelovacia bezpecnostna cast PSU
    //[PLATE,8,4,0.4,17,3.5], // bezpecnosta oddelovacia mriezka medzi PSU a DATA - dlha
    [PLATE,8,4,0.4,13,3.5], // bezpecnosta oddelovacia mriezka medzi PSU a DATA - kratka
    //[RUBER,2,17.5,20,7,3.2], // umiestnenie a rozmery ventilatora - experimentale
    // ---
    [METAL,15,10,7,7,1.6],  // Hlavny SoC
    [PLATE,10,3,3,3,1],     // Mgmt SoC
    [RUBER,18,19,3,3,1],    // FLASH
    [RUBER,12,7,1,10,2],   // lavy  pamatovy modul DIMM-1
    [RUBER,10,7,1,10,2],   // pravy pamatovy modul DIMM-2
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

);


/* [Access RouTers ART_F] */

ART_F=object(uniBox,
  ports=[0,0,0,0,0,0,0,0,0,0,0,1,1,1,0,0,1,1,0,3,1,1,1,1,1,1,0], // vyrezy v cele routra, i zadne casti ... podla portov
  fan=[fan2],
  mda=[mda2],

  cubes=[
    // [index_farby,xx,yy,ww,dd,hh],
    [PLATE,2,8,2,3.0,2],    // stabilizator napatia lavy
    [PLATE,5,8,2,3.0,2],    // stabilizator napatia pravy
    [METAL,2,5,0.6,1.6,1],  // lava poistka
    [METAL,5,5,0.6,1.6,1],  // prava poistka
    [RUBER,2,0,6,4,3],      // oddelovacia bezpecnostna cast PSU

    [PLATE,13,1,0.4,16,3.5], // bezpecnosta oddelovacia mriezka medzi PSU a DATA - dlha
    [METAL,32,11,7,7,1.6],   // Hlavny SoC
    [RUBER,14.4,4,2.6,2.6,1],  // Mgmt SoC
    [RUBER,36,20,3.0,3.0,1], // FLASH
    //[RUBER,12,7,1,10,2],   // lavy  pamatovy modul DIMM-1
    //[RUBER,10,7,1,10,2],   // pravy pamatovy modul DIMM-2
    [PLATX,18,4,4,4,1],       // FPGA 1 z lava
    [PLATX,24,4,4,4,1],       // FPGA 2
    [PLATX,30,4,4,4,1],       // FPGA 3
    [PLATX,36,4,4,4,1],       // FPGA 4
    [PLATE,15,16,2.5,2.5,1],    // RAM-1 zadny vlavo  -12
    [PLATE,15,11,2.5,2.5,1],    // RAM-2 predny
    [PLATE,19,16,2.5,2.5,1],    // RAM-3
    [PLATE,19,11,2.5,2.5,1],    // RAM-4
    [PLATE,23,16,2.5,2.5,1],    // RAM-5
    [PLATE,23,11,2.5,2.5,1],    // RAM-6
    [PLATE,27,16,2.5,2.5,1],    // RAM-7
    [PLATE,27,11,2.5,2.5,1],    // RAM-8 predny vpravo
  ],             // komponenty/kvadrove - chipy, pamatove moduly a tak
);


/* [Access RouTers ART_F2] */

ART_F2=object(uniBox,
  //ports=[0,0,0,0,0,0,0,0,0,0,0,1,1,1,0,0,1,1,0,3,1,1,1,1,1,1,0], // vyrezy v cele routra, i zadne casti ... podla portov
  ports=[0,0,0,0,0,0,0,0,0,0,0,1,1,1,0,0,1,1,0,2,0,2,2,0,2,2,0], // vyrezy v cele routra, i zadne casti ... podla portov
  fan=[fan2],
  mda=[mda2],
  psu=[psu1,psu2],

  cubes=[
    // [index_farby,xx,yy,ww,dd,hh],
    //[PLATE,2,8,2,3.0,2],    // stabilizator napatia lavy
    //[PLATE,5,8,2,3.0,2],    // stabilizator napatia pravy
    //[METAL,2,5,0.6,1.6,1],  // lava poistka
    //[METAL,5,5,0.6,1.6,1],  // prava poistka
    //[RUBER,2,0,6,4,3],      // oddelovacia bezpecnostna cast PSU

    [PLATE,1.4,0,0.6,17,4.0],  // prepazka vlavo od laveho zdroja
    [PLATE,6.8,0,0.6,15,4.0],  // prepazka medzi zdrojmi
    [PLATE,5.5,14.2,3.0,0.8,4.0],// prepazka zadrziavajuca zdroje pred ventilatorom
    //[PLATE,12.2,14.2,1.3,0.8,4.0],// prepazka smerujuca MDA do slotu

    [PLATE,1.4,0,3.5,11.2,3,0.5], // prekrytie (7-parametrova)

    [PLATE,12.2,0,0.6,17,4.0], // 0.4 bezpecnosta oddelovacia mriezka medzi PSU a DATA - dlha
    //[PLATE,13,1,0.6,16,3.5], // 0.4 bezpecnosta oddelovacia mriezka medzi PSU a DATA - dlha
    [METAL,32,11,7,7,1.6],   // Hlavny SoC
    [RUBER,14.4,4,2.6,2.6,1],  // Mgmt SoC
    [RUBER,36,20,3.0,3.0,1], // FLASH
    //[RUBER,12,7,1,10,2],   // lavy  pamatovy modul DIMM-1
    //[RUBER,10,7,1,10,2],   // pravy pamatovy modul DIMM-2
    [PLATX,18,4,4,4,1],       // FPGA 1 z lava
    [PLATX,24,4,4,4,1],       // FPGA 2
    [PLATX,30,4,4,4,1],       // FPGA 3
    [PLATX,36,4,4,4,1],       // FPGA 4
    [PLATE,15,16,2.5,2.5,1],    // RAM-1 zadny vlavo  -12
    [PLATE,15,11,2.5,2.5,1],    // RAM-2 predny
    [PLATE,19,16,2.5,2.5,1],    // RAM-3
    [PLATE,19,11,2.5,2.5,1],    // RAM-4
    [PLATE,23,16,2.5,2.5,1],    // RAM-5
    [PLATE,23,11,2.5,2.5,1],    // RAM-6
    [PLATE,27,16,2.5,2.5,1],    // RAM-7
    [PLATE,27,11,2.5,2.5,1],    // RAM-8 predny vpravo
  ],             // komponenty/kvadrove - chipy, pamatove moduly a tak
  cyls=[
    // [index_farby,xx,yy,rr,hh],
    //[PLATX,3,13,1.2,3], // lavy predny kondenzator maleho vystupneho napatia zdroja
    //[PLATX,6,13,1.2,3], // pravy predny kondenzator
    //[PLATX,3,16,1.2,3], // lavy zadny kondenzator
    //[PLATX,6,16,1.2,3], // pravy predny kondenzator
  ],
  
);


/* [Access RouTers ART_P] */

ART_P=object(uniBox,
  depth=36.5,
  ports=[0,0,0,0,0,0,0,0,0,0,0,1,1,1,0,0,1,1,0,3,1,1,1,1,1,1,0], // vyrezy v cele routra, i zadne casti ... podla portov
  fan=[],
  mda=[mda2],

  cubes=[
    // [index_farby,xx,yy,ww,dd,hh],
    [PLATE,2,8,2,3.0,2],    // stabilizator napatia lavy
    [PLATE,5,8,2,3.0,2],    // stabilizator napatia pravy
    [METAL,2,5,0.6,1.6,1],  // lava poistka
    [METAL,5,5,0.6,1.6,1],  // prava poistka
    [RUBER,2,0,6,4,3],      // oddelovacia bezpecnostna cast PSU

    [PLATE,13,1,0.4,16,3.5], // bezpecnosta oddelovacia mriezka medzi PSU a DATA - dlha
    [METAL,32,11,7,7,1.6],   // Hlavny SoC
    [RUBER,14.4,4,2.6,2.6,1],  // Mgmt SoC
    [RUBER,36,20,3.0,3.0,1], // FLASH
    //[RUBER,12,7,1,10,2],   // lavy  pamatovy modul DIMM-1
    //[RUBER,10,7,1,10,2],   // pravy pamatovy modul DIMM-2
    [PLATX,18,4,4,4,1],       // FPGA 1 z lava
    [PLATX,24,4,4,4,1],       // FPGA 2
    [PLATX,30,4,4,4,1],       // FPGA 3
    [PLATX,36,4,4,4,1],       // FPGA 4
    [PLATE,15,16,2.5,2.5,1],    // RAM-1 zadny vlavo  -12
    [PLATE,15,11,2.5,2.5,1],    // RAM-2 predny
    [PLATE,19,16,2.5,2.5,1],    // RAM-3
    [PLATE,19,11,2.5,2.5,1],    // RAM-4
    [PLATE,23,16,2.5,2.5,1],    // RAM-5
    [PLATE,23,11,2.5,2.5,1],    // RAM-6
    [PLATE,27,16,2.5,2.5,1],    // RAM-7
    [PLATE,27,11,2.5,2.5,1],    // RAM-8 predny vpravo
  ],             // komponenty/kvadrove - chipy, pamatove moduly a tak
);


/* [Access RouTers ART_P2] */

ART_P2=object(uniBox,
  depth=36.5,
  ports=[0,0,0,0,0,0,0,0,0,0,0,1,1,1,0,0,1,1,0,3,1,1,1,1,1,1,0], // vyrezy v cele routra, i zadne casti ... podla portov
  fan=[],
  mda=[mda2],
  psu=[psu1,psu2],

  cubes=[
    // [index_farby,xx,yy,ww,dd,hh],
    //[PLATE,2,8,2,3.0,2],    // stabilizator napatia lavy
    //[PLATE,5,8,2,3.0,2],    // stabilizator napatia pravy
    //[METAL,2,5,0.6,1.6,1],  // lava poistka
    //[METAL,5,5,0.6,1.6,1],  // prava poistka
    //[RUBER,2,0,6,4,3],      // oddelovacia bezpecnostna cast PSU

    [PLATE,1.4,0,0.6,17,4.0],  // prepazka vlavo od laveho zdroja
    [PLATE,6.8,0,0.6,15,4.0],  // prepazka medzi zdrojmi
    [PLATE,5.5,14.2,3.0,0.8,4.0],// prepazka zadrziavajuca zdroje pred ventilatorom
    //[PLATE,12.2,14.2,1.3,0.8,4.0],// prepazka smerujuca MDA do slotu

    [PLATE,1.4,0,3.5,11.2,3,0.5], // prekrytie (7-parametrova)

    [PLATE,12.2,0,0.6,17,4.0], // 0.4 bezpecnosta oddelovacia mriezka medzi PSU a DATA - dlha
    //[PLATE,13,1,0.6,16,3.5], // 0.4 bezpecnosta oddelovacia mriezka medzi PSU a DATA - dlha
    //[PLATE,13,1,0.4,16,3.5], // bezpecnosta oddelovacia mriezka medzi PSU a DATA - dlha

    [METAL,32,11,7,7,1.6],   // Hlavny SoC
    [RUBER,14.4,4,2.6,2.6,1],  // Mgmt SoC
    [RUBER,36,20,3.0,3.0,1], // FLASH
    //[RUBER,12,7,1,10,2],   // lavy  pamatovy modul DIMM-1
    //[RUBER,10,7,1,10,2],   // pravy pamatovy modul DIMM-2
    [PLATX,18,4,4,4,1],       // FPGA 1 z lava
    [PLATX,24,4,4,4,1],       // FPGA 2
    [PLATX,30,4,4,4,1],       // FPGA 3
    [PLATX,36,4,4,4,1],       // FPGA 4
    [PLATE,15,16,2.5,2.5,1],    // RAM-1 zadny vlavo  -12
    [PLATE,15,11,2.5,2.5,1],    // RAM-2 predny
    [PLATE,19,16,2.5,2.5,1],    // RAM-3
    [PLATE,19,11,2.5,2.5,1],    // RAM-4
    [PLATE,23,16,2.5,2.5,1],    // RAM-5
    [PLATE,23,11,2.5,2.5,1],    // RAM-6
    [PLATE,27,16,2.5,2.5,1],    // RAM-7
    [PLATE,27,11,2.5,2.5,1],    // RAM-8 predny vpravo
  ],             // komponenty/kvadrove - chipy, pamatove moduly a tak
  cyls=[
    // [index_farby,xx,yy,rr,hh],
    [PLATX, 5,25,1.5,3], // lavy predny kondenzator maleho vystupneho napatia zdroja
    [PLATX,10,25,1.5,3], // pravy predny kondenzator
    [PLATX, 5,31,1.5,3], // lavy zadny kondenzator
    [PLATX,10,31,1.5,3], // pravy predny kondenzator
  ],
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
        if(len(c)==6) {
            F(f,c[0]) {  // definicia ma 6 prfkov umiestnenie [x,y]
                translate([c[1],c[2],0]) 
                cube([c[3],c[4],c[5]]);
            } //kvader
        }
        if(len(c)==7) {
            F(f,c[0]) {  // definicia ma 6 prfkov umiestnenie [x,y]
                translate([c[1],c[2],c[3]]) 
                cube([c[4],c[5],c[6]]);
            } //kvader
        }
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



module uniBoxFan(f,p=uniFan) {
// ventilator boxu
//  fanX=2,   // umiestnenie ventilatora
//  fanY=17, 
//  fanWidth=20, // rozmery ventilatora
//  fanDepth=7,
//  fanHightL=3.0,  // zakladna vyska ventilatora (boxu difuzora a lopatiek)
//  fanHightH=3.2,  // vyska vystupkov ventilatora (rotora)
//  fanCylIn=2,     // priemer vnutorneho valca - rotora
//  fanCylOut=5,    // priemer vonkajsieho valcoveho vyrezu
//  fanBlades=4,    // pocet lopatiek ventilatora
//  fanTick=0.4,    // hrubka lopatky ventilatora
    union() {
        F(f,PLATX) difference() {
            cube([p.fanWidth,p.fanDepth,p.fanHightL]);  // zakladny kvader - difuzor ventilatora
            translate([p.fanWidth/2,p.fanDepth/2,-1])
                cylinder(h=p.fanHightL+2,d=p.fanCylOut); // valcovy vyrez - komora pre rotor a lopatky ventilatora
        }
        F(f,PLATE) translate([p.fanWidth/2,p.fanDepth/2,0]) union() {
            cylinder(h=p.fanHightH,d=p.fanCylIn);       // rotor ventilatora
            for(i=[0:360/p.fanBlades:360]) {            // lopatky ventilatora
                rotate([0,0,i])
                cube([p.fanTick,p.fanCylOut/2,p.fanHightL]);
            }
        }
    }
}
module uniBoxBase(f,p=uniBox) {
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
            if(len(p.mda) > 0) {  // vyrez pre MDA modul
                for(i=[0:1:len(p.mda)-1]) {
                    n=p.mda[i];
                    translate([n.mdaAtx,-1,n.mdaAtz])
                    cube([n.mdaWidth,p.faceTick+2,n.mdaHight]); //vyrez pre modul
                }
            }
            if(len(p.psu) > 0) {  // vyrezy pre modularne zdroje, ak su nejake definovane
                for(i=[0:1:len(p.psu)-1]) {
                    n=p.psu[i];
                    translate([n.psuX-spo,-1,p.tick])
                        cube([n.psuWidth+2*spo,p.faceTick+2,n.psuHight+2*spo]);
                } // for else psu
            } // psu
        } //diff
        if(len(p.mda) > 0) {  // zarazky vo vyreze pre MDA modul
            for(i=[0:1:len(p.mda)-1]) {
                n=p.mda[i];
                translate([n.mdaAtx,p.faceTick,n.mdaAtz]) rotate([90,0,0])
                linear_extrude(p.tick) 
                polygon([[0,p.tick+slice],[n.mdaHight,n.mdaHight],[0,n.mdaHight], // body lavej trojuholnikovej zarazka
                         [n.mdaWidth,p.tick+slice],[n.mdaWidth,n.mdaHight],[n.mdaWidth-n.mdaHight,n.mdaHight]],  //body pravej trojuholnikovej zarazky
                         [[0,1,2],[3,4,5]] // cesty lavej a pravej trojuholnikovej zarazky
                ); // zarazky, zabranujuce prepadu MDA do vnutra chassis v pripade zleho zalozenia (ak vnutorna strana modulu nezapadne do zbernice)
            }

        }
        difference() { // lavy predny zachyt
            translate([p.tick+p.spo,p.faceTick,p.tick])
                cube([p.tick*3,p.depth/10*p.holderLength,p.hight/2]);
            translate([p.tick+p.spo,p.faceTick,p.hight/3+p.spo])  
                rotate([-90,0,0])
                cylinder(h=p.depth, d=p.hight/4);
        }
        difference() { // pravy predny zachyt
            translate([p.width-p.tick-p.tick*3-p.spo,p.faceTick,p.tick])
                cube([p.tick*3,p.depth/10*p.holderLength,p.hight/2]);
            translate([p.width-p.tick-p.spo,p.faceTick,p.hight/3+p.spo])  
                rotate([-90,0,0])
                cylinder(h=p.depth, d=p.hight/4);
        }
        difference() { // lavy zadny zachyt
            translate([p.tick+p.spo,p.depth-p.depth/10*p.holderLength-p.tick,p.tick])
                cube([p.tick*3,p.depth/10*p.holderLength,p.hight/2]);
            translate([p.tick+p.spo,p.depth-p.depth/10*p.holderLength-p.tick-0.001,p.hight/3+p.spo])  
                rotate([-90,0,0])
                cylinder(h=p.depth+0.002, d=p.hight/4);
        }
        difference() { // pravy zadny zachyt
            translate([p.width-p.tick-p.tick*3-p.spo,p.depth-p.depth/10*p.holderLength-p.tick,p.tick])
                cube([p.tick*3,p.depth/10*p.holderLength,p.hight/2]);
            translate([p.width-p.tick-p.spo,p.depth-p.depth/10*p.holderLength-p.tick-0.001,p.hight/3+p.spo])  
                rotate([-90,0,0])
                cylinder(h=p.depth+0.002, d=p.hight/4);
        }
        if(len(p.psu) == 0) {  // DC-konektor zdroja napajania, ak niesu definovane zdroje, tak 2xDC48V
            translate([2*p.portSpace,-1,2*p.tick]) cube([p.portSpace,1,p.portHight]);  
            translate([4*p.portSpace,-1,2*p.tick]) cube([p.portSpace,1,p.portHight]);  
        }
    } //uni PLATE
    F(f,BOARD) difference() {
        translate([p.tick,p.faceTick,p.tick]) 
            //cube([p.width-2*p.tick,p.depth-p.tick-p.faceTick,p.tick]);  // zakladna doska plosnych spojov - PCB - BOARD
            cube([p.width-2*p.tick,p.depth-p.tick-p.faceTick,slice]);     // zakladna doska plosnych spojov - PCB - BOARD

            //odrezky z PCB aby to nepreblikovalo
            translate([p.tick-0.001,p.faceTick-0.001,p.tick-0.001])                 // lavy predny zachyt
                cube([p.tick*3+0.001,p.depth/10*p.holderLength+0.001,p.hight/2+0.002]);

            translate([p.width-p.tick-p.tick*3,p.faceTick-0.001,p.tick-0.001]) // pravy predny zachyt
                cube([p.tick*3+0.001,p.depth/10*p.holderLength+0.001,p.hight/2+0.002]);

            translate([p.tick-0.001,p.depth-p.depth/10*p.holderLength-p.tick,p.tick-0.001])   // lavy zadny zachyt
                cube([p.tick*3+0.001,p.depth/10*p.holderLength+0.001,p.hight/2+0.002]);

            translate([p.width-p.tick-p.tick*3,p.depth-p.depth/10*p.holderLength-p.tick,p.tick-0.001]) // pravy zadny zachyt
                cube([p.tick*3+0.001,p.depth/10*p.holderLength+0.001,p.hight/2+0.002]);
    } //diff BOARD
    F(f,PLATE) union() {
        if(len(p.mda) > 0) { // opora a zmernica, privedena ku koncu MDA
            for(i=[0:1:len(p.mda)-1]) {
                n=p.mda[i];
                xx=n.mdaAtx-p.tick-p.spo;
                wx=n.mdaWidth+2*(p.tick+p.spo);
               
                translate([xx,n.mdaDepth-p.faceTick,p.tick*2])
                cube([wx,p.faceTick*2,n.mdaAtz-p.tick*2]);  // podlozka zbernice MDA
               
                translate([xx,n.mdaDepth,p.tick*2])
                cube([wx,p.faceTick,n.mdaAtz]);     // zadna stena zbernice MDA 
               
                translate([xx,n.mdaDepth-p.tick,p.tick*2+n.mdaAtz])
                cube([wx,p.faceTick+p.tick,p.tick]);  // horna zarazka zbernice MDA 
               
                translate([xx,n.mdaDepth-p.faceTick,p.tick*2])
                cube([p.tick,p.faceTick*2,n.mdaAtz+p.tick]);  // lava opora hornej zarazky zbernice MDA
               
                translate([xx+n.mdaWidth+p.tick+2*p.spo,n.mdaDepth-p.faceTick,p.tick*2])
                cube([p.tick,p.faceTick*2,n.mdaAtz+p.tick]);  // prava opora hornej zarazky zbernice MDA


                //translate([xx,n.mdaDepth-p.tick+p.faceTick,p.tick*2])
                //cube([wx,p.faceTick+p.tick,p.tick]);  // zadna opora zbernice MDA -na celu sirku

                //translate([xx,n.mdaDepth-p.tick+p.faceTick,p.tick*2])
                //cube([p.faceTick,p.faceTick+p.tick,p.tick]);  // zadna opora zbernice MDA -lava

                //translate([xx+wx-p.faceTick,n.mdaDepth-p.tick+p.faceTick,p.tick*2])
                //cube([p.faceTick,p.faceTick+p.tick,p.tick]);  // zadna opora zbernice MDA -prava

                brct=7; //pocet-1 zadnych opor zbernice MDA
                for(ii=[0:(wx-p.faceTick)/brct:wx]) {
                    translate([xx+ii,n.mdaDepth-p.tick+p.faceTick,p.tick*2])
                    cube([p.faceTick,p.faceTick+p.tick,p.tick]);  // zadna opora zbernice MDA -iterovana
                }
            }
        }
        if(len(p.psu) > 0) {  // PSU konektory modularnych zdrojov na doske  (tie dva male trojuholnicky)
            for(i=[0:1:len(p.psu)-1]) {
                n=p.psu[i];
                translate([n.psuX-spo,-1,p.tick])
                    linear_extrude(n.psuTick) {
                        polygon([[n.psuTick+spo,n.psuDepth+0.001],
                                 [n.psuWidth/2,n.psuDepth-n.psuConDep+spo],
                                 [n.psuWidth-n.psuTick-spo,n.psuDepth+0.001]],
                                [[0,1,2]]);
                    } //lin_ext
            } // psu
        }
    } // PLATE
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
    if(len(p.fan) > 0) {   // ak box obsahuje ventilator, tak tu sa zobrazi
        for(i=[0:1:len(p.fan)-1]) {
            n=p.fan[i];
            translate([n.fanX,n.fanY,p.tick])
                uniBoxFan(f,n);
        }
    }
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
        h1=p.depth/10*p.holderLength; // dlzka zachytu smerom do hlbky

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

module uniBoxMDA(f,m=mda1,p=uniBox) {  // Media Dependent Adapter ...pouziva ten isty objekt ako krabica, do ktorej sa strka
    F(f,PLATX) union() {
        translate([0,0,0]) cube([m.mdaWidth,m.mdaDepth,p.tick]); // zakladna doska modulu
        difference() {
            union() {  // celo MDA
                translate([p.portWidth+p.spo,0,0])
                    cube([m.mdaWidth-2*(p.portWidth+p.spo),p.faceTick,m.mdaHight-p.spo]); // spevnenie portov
                translate([0,-p.tick,0])
                    cube([m.mdaWidth,p.tick,m.mdaHight]); // celny plech modulu tenky
            }
            for(i=[0:1:len(m.mdaPorts)]) { // vyrezy portov
                xx=i*p.portSpace+(p.portSpace-p.portWidth)/2;
                zz=p.tick; //vyska na plechu a na doske plosnych spojov
                dd=p.tick+p.faceTick;
                item=m.mdaPorts[i];

                if(item==0) {} // plech
                if(item==1) {  // prazdny port / diera
                    translate([xx,-1,zz])
                        cube([p.portWidth,1+dd+1,p.portHight]);
                }
                if(item==2) {} // plny uzsky  port s krytkou
                if(item==3) {} // plny siroky port s krytkou
            }
        } //diff celneho plechu
        translate([m.mdaScrewR,-m.mdaScrewT,m.mdaScrewR])
            rotate([-90,0,0]) 
            cylinder(h=m.mdaScrewT,r=m.mdaScrewR); // lava skrutka
        translate([m.mdaWidth-m.mdaScrewR,-m.mdaScrewT,m.mdaScrewR]) 
            rotate([-90,0,0]) 
            cylinder(h=m.mdaScrewT,r=m.mdaScrewR); // prava skrutka

        for(i=[0:1:len(m.mdaPorts)]) { // konektory portov
            x1=i*p.portSpace; // okraj priestoru pre port
            xx=x1+(p.portSpace-p.portWidth)/2; // okraj diery portu
            zz=p.tick; //vyska na plechu a na doske plosnych spojov
            dd=p.tick+p.faceTick;
            item=m.mdaPorts[i];

            if(item==0) {} // plech
            if(item==1) {} // prazdny port / diera
            if(item==2) {  // plny uzsky  port s krytkou
                translate([xx,-3*p.tick,0])
                    cube([p.portWidth,p.faceTick+3*p.tick,zz+p.portHight]);
            }
            if(item==3) {  // plny siroky port s krytkou
                translate([x1,-3*p.tick,0])
                    cube([p.portSpace,p.faceTick+3*p.tick,zz+p.portHight]);
            }
        } // konektory portov
    } //PLATE union
    F(f,BOARD) union() {
        translate([p.tick,p.faceTick,p.tick])   // (modra) doska plosnych spojov modulu
            cube([m.mdaWidth-2*p.tick,m.mdaDepth-p.faceTick-p.tick,slice]);
    } // BOARD
    F(f,RUBER) union() {
        for(i=[0:1:len(m.mdaPorts)]) { // zadna cast portov
            x1=i*p.portSpace; // okraj priestoru pre port
            xx=x1+(p.portSpace-p.portWidth)/2; // okraj diery portu
            zz=p.tick+slice; //vyska na plechu a na doske plosnych spojov
            dd=p.tick+p.faceTick;
            item=m.mdaPorts[i];

            if(item==0) {} // plech
            if(item==1) {  // prazdny port / diera
                translate([x1,p.faceTick,zz])
                    cube([p.portSpace,p.faceTick+3*p.tick,p.portHight]);
            }
            if(item==2) {  // plny uzsky  port s krytkou
                translate([xx,p.faceTick,zz]) 
                    cube([p.portWidth,p.faceTick+3*p.tick,p.portHight]);
            }
            if(item==3) {  // plny siroky port s krytkou
                translate([x1,p.faceTick,zz])
                    cube([p.portSpace,p.faceTick+3*p.tick,p.portHight]);
            }
        } // zadna cast portov
    } // RUBER
    translate([p.tick,p.faceTick,p.tick+slice]) // polozenie chipov
        putCubes(f,m.mdaCubes);
}

module uniBoxPSU(f,p=uniPSU,b=uniBox) {
// zdroj napajania v basic polohe
// do vyrobnej polohy ho treba otocit
// referencny bod je vlavo dole vpredu na cele tela zdroja
// rucka zdroja ide v hlbke do nimusu od referencneho bodu
    F(f,METAL) union() {
        difference() { // telo zdroja napajania
            translate([0,0,0])
                cube([p.psuWidth,p.psuDepth,p.psuHight]);
            translate([0,0,-1])
            linear_extrude(p.psuTick+1) {
                polygon([[p.psuTick,p.psuDepth+0.001],[p.psuWidth/2,p.psuDepth-p.psuConDep],[p.psuWidth-p.psuTick,p.psuDepth+0.001]],
                        [[0,1,2]]);
            } // vyzer napajacieho konektore
        } //diff
        difference() { // rucka uchytu zdroja
            translate([0,-p.psuDepthH,p.psuHight-p.psuTick])
                cube([p.psuWidth,p.psuDepthH,p.psuTick]);
            translate([p.psuTick,-p.psuDepthH+p.psuTick,0])
                cube([p.psuWidth-2*p.psuTick,p.psuDepthH-p.psuTick,p.psuHight+1]);
        }
    } //METAL
}

module basicUniBox(f,p=uniBox) {
    if(is_object(p)) {
        translate([0,0,0]) uniBoxBase(f,p);   // zakladna doska
        translate([p.width,shift1,p.hight]) rotate([0,-180,0]) uniBoxCover(f,p); //vrchnak
        if(len(p.mda) > 0) {
            for(i=[0:1:len(p.mda)-1]) {
                m=p.mda[i];
                translate([m.mdaAtx,-shift2,m.mdaAtz]) uniBoxMDA(f,m,p); //zasuvny modul  Filament,MDA,Platform
        } }
        if(len(p.psu) > 0) {
            for(i=[0:1:len(p.psu)-1]) {
                m=p.psu[i];
                translate([m.psuX,-shift2,p.tick]) uniBoxPSU(f,m,p); //modularny zdroj napajania
        } }
    } // is_object
    if(is_list(p)) { for(i=[0:1:len(p)-1]) {
        n=p[i];
        xx=i*(p[0].width+spp);
        translate([xx,0,0]) uniBoxBase(f,n);
        translate([xx+n.width,shift1,n.hight]) rotate([0,-180,0]) uniBoxCover(f,n); //vrchnak
        if(len(n.mda) > 0) {
            for(i=[0:1:len(n.mda)-1]) {
                m=n.mda[i];
                translate([xx+m.mdaAtx,-shift2,m.mdaAtz]) 
                    uniBoxMDA(f,m,n); //zasuvny modul  filament,modul,platforma
        } }
        if(len(n.psu) > 0) {
            for(i=[0:1:len(n.psu)-1]) {
                m=n.psu[i];
                translate([xx+m.psuX,-shift2,n.tick]) uniBoxPSU(f,m,n); //modularny zdroj napajania
        } }
    }} // is_list
}

module plateMDA(f,m=uniMDA,p=uniBox) {
    if(is_object(m)) {
        uniBoxMDA(f,m,p);
    } // is_object
    if(is_list(m)) { for(i=[0:1:len(m)-1]) {
        n=m[i];
        xx=i*(m[0].mdaWidth+spp);
        translate([xx,0,0]) uniBoxMDA(f,n,p);
    }} //is_list
}

module platePSU(f,m=uniPSU,p=uniBox) {
    if(is_object(m)) {
        translate([m.psuWidth,0,m.psuHight])
            rotate([0,-180,0])
            uniBoxPSU(f,m,p);
    }
    if(is_list(m)) {
        for(i=[0:1:len(m)-1]) {
            n=m[i];
            xx=i*(m[0].psuWidth+spp);
            translate([xx+n.psuWidth,0,n.psuHight])
                rotate([0,-180,0])
                uniBoxPSU(f,n,p);
    }}
}

module plateUniBox(f,p=uniBox) {
    if(is_object(p)) {
        translate([0,0,0]) uniBoxBase(f,p);                      // zakladna doska
        translate([p.width+spp,0,0]) uniBoxCover(f,p);           // vrchnak
        if(len(p.mda) > 0) {
            for(i=[0:1:len(p.mda)-1]) {    
                m=p.mda[i];
                translate([2*(p.width+spp),0,0])
                    uniBoxMDA(f,m,p); //MDA modul
        } }
        xxm=2*(p.width+spp)+len(p.mda)*(mda0.mdaWidth+spp);  // poloha vedla MDA modulov ....pre zdroje
        if(len(p.psu) > 0) {
            for(i=[0:1:len(p.psu)-1]) {
                m=p.psu[i];
                translate([xxm+i*(m.psuWidth+spp),0,0])
                    platePSU(f,m,p);
        } }
    } // is_object
    if(is_list(p)) { for(i=[0:1:len(p)-1]) {
        n=p[i];
        yy=i*(p[0].depth+spp);
        translate([0,yy,0]) uniBoxBase(f,n);
        translate([n.width+spp,yy,0]) uniBoxCover(f,n);
        if(len(n.mda) > 0) {
            for(q=[0:1:len(n.mda)-1]) {
                m=n.mda[q];
                translate([2*(n.width+spp)+q*(mda0.mdaWidth+spp),yy,0]) 
                    uniBoxMDA(f,m,n); //MDA modul
        } }
        if(len(n.psu) > 0) { // modularne zdroje vedla MDA na plate
            xxm=2*(n.width+spp)+len(n.mda)*(mda0.mdaWidth+spp);  // poloha vedla MDA modulov ....pre zdroje
            for(q=[0:1:len(n.psu)-1]) {
                m=n.psu[q];
                translate([xxm+q*(m.psuWidth+spp),yy,0])
                    platePSU(f,m,p);
        } }
    }} // is_list
}

module preview(f,preview=preview) {
    if(preview=="basic") basicUniBox(f,box1);
    if(preview=="plate") plateUniBox(f,box1);
    if(preview=="basic_all") basicUniBox(f,[box1,ART_1,ART_K2,ART_F,ART_F2,ART_P,ART_P2]);
    if(preview=="plate_all") plateUniBox(f,[ART_K2,ART_1,ART_F,ART_F2,ART_P2]);
    if(preview=="mda_all") plateMDA(f,[mda0,mda1,mda2,mda3,mda4,mda5]);
    if(preview=="fan")   uniBoxFan(f,fan1);
    if(preview=="psu")   uniBoxPSU(f,psu1);

    if(preview=="plate_big") {
                yy0=0;
                translate([0,yy0,0])
                plateUniBox(f,[ART_1,ART_K2,ART_F2,ART_P2]);
                //plateUniBox(f,ART_F2);

                yy1=yy0-mda0.depth-spp;
                translate([0,yy1,0])
                    plateMDA(f,[mda0,mda1,mda2,mda3,mda4,mda5]); 

                yy2=yy1-psu1.psuDepth-spp;
                translate([0,yy2,0])
                    platePSU(f,[psu1,psu2,psu1,psu2]);
    }
    if(preview=="triada") {
                plateUniBox(f,[ART_1,ART_F2,ART_P2]);
    }
    if(preview=="ART_1")  { basicUniBox(f,ART_1);  }
    if(preview=="ART_K2") { basicUniBox(f,ART_K2); }
    if(preview=="ART_F")  { basicUniBox(f,ART_F);  }
    if(preview=="ART_F2") { basicUniBox(f,ART_F2); }
    if(preview=="ART_P")  { basicUniBox(f,ART_P);  }
    if(preview=="ART_P2") { basicUniBox(f,ART_P2); }
}

preview(EXTRUDER_1); // zobrazenie vsetkych styroch materialov
preview(EXTRUDER_2);
preview(EXTRUDER_3);
preview(EXTRUDER_4);

