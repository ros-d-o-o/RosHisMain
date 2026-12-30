# Delphi FMX quick buttons panels

## Overview
Source code is in 'FormHitreTipke.pas'
* PointOfSale software where user can choose items from quick buttons, which are linked to item codes.
* Quick Buttons are organized in a table which has three primary functionallity. One is button are used for choosing group and second is item with code. Third is going one level back.
Group 1
button back
Item 1
Item 2
...

Group 2
button back
Item 3
Item 4
Item 5
Sub Group 1
button back
Item 6
item 7

### Functionallity
1. We draw all buttons/items to the panel 
2. if we choose sub panel then we draw all buttons/items
3. if we choose "NAZAJ" then we draw all buttons/items to the panel from group up
4. for choosen item from price list (dmGisOrder.tblCenik) we assign NIVO4_ID to specific TIPKA_ID
5. groups are created "virtual" 

If button is group (NEGATIVE VALUE FOR NIVO4_ID) then we search and fill all items ofr this group(SKUPINA_ID) 
iF button is item (POSITIVE VALUE FOR NIVO4_ID) we exit with that value and oteher data (ENOTA_PRODAJE)

All retrival data and insert/update/delete are via Web services

CREATE TABLE HITRETIPKE
(
  STRM_ID        NUMBER                         NOT NULL, -- code for set of keys 
  TIPKA_ID       NUMBER(6)                      NOT NULL, -- code for key(button)
  NIVO4_ID       NUMBER(13), -- code for item
  ENOTA_PRODAJE  NUMBER(6,3), -- 1 or 0,3 or 0,5 or ...
  KOLICINA       NUMBER(6), -- not in use
  SKUPINA_ID     NUMBER, -- group id (in which group belongs "TIPKA_ID"
  BARVA          NUMBER, -- id for button colour
  NAZIV          VARCHAR2(20 BYTE), -- name 
  FONT_BARVA     NUMBER(12), -- not in use
  PLACILO        NUMBER(1)                      DEFAULT 0,-- not in use
  HITRO_PLACILO  NUMBER(1)                      DEFAULT 0, -- not in use
  MOBILE         NUMBER(2)                      DEFAULT 1, -- not in use
  DODATEK_ID     NUMBER(9), -- automatic add comment if value is not null
  SLIKA          BLOB -- not in use
)

Unique key : strm_id + tipka_id

#### existing functions 
    procedure HTUpSert(const ptipkadelete:integer); // main method for inser/update/delete

    procedure DlgDelTipkaOK(sender : TObject); // confirmation
    procedure DlgDelTipkaCancel(sender : TObject); // cancel

    procedure NapolniFunkcPanel(const korak:Integer); // controls function panel
    Procedure NapolniEditPanel; // fill data for edit for 1 item 
    procedure GorDolDol(const pLV:TListView); // Down the tlistview
    procedure GorDolGor(const pLV:TListView);// Up the tlistview
    procedure LVNapolniDodatke; // file the list with "dodatki"
    Function BarvaZaTipko(const ptipka:integer):Integer; // colour for button
    procedure Napolnilv_cenik; // fiIl the price list
    Function MaxTipka:Integer; // last(MAX) TIPKA_ID from current set
    Function MaxSkupina:Integer; // last(MAX) SKUPINA_ID from current set
    Function NajdiNazaj(const pskupina):Boolean; // should found button "NAZAJ" in group for parameter "SKUPINA_ID"
    Function NarediSkupino(const poceskupina:integer):Boolean;// crucial function to make a group(skupina_id)
    Function NarediTipko(const pskupina,pnivo4id:integer;pnaziv:string):Boolean; // crucial function for making button fro input paramters
    procedure NapolniHitreTipkeGumbe(const Pskupina:Integer); // create buttons for select group(SKUPINA_ID)
    procedure NapolniHitreTipkePanelo; // draw buttons into the panel
    procedure AddCene(AItems: TAppearanceListViewItems; // showing price list
      const naziv: string;
      const cena: Double;
      const nivo4id : integer);
    procedure NapolniListe; // init and fill price list and "NapolniPomTabelo"
    procedure NapolniPomTabelo; fill temporary table with data from server
    procedure LVNapolniBarve;
    procedure InfoTipke(vo:Integer);
    Procedure ZamenjajTipkeTBL(const pizvor,pcilj:Integer); // change button from one position to another
    procedure PostaviLvCenik; // activate/show price list
    procedure InsertPomRecord; // file another temp table with data for one record from original table

##### Goals 
Revisit, ANALYSE and refactor existing editor.
Insert/update/delete selected button in panel from table "HITRETIPKE"
How to implement empty button on the group level and empty button on items level ?
If we dont' have any data (empty dataset) we cannot create buttons (we should insert first group into table).


