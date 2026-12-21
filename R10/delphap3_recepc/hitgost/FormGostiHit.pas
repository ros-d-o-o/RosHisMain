unit FormGostiHit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  ExtCtrls, DBCtrls, Grids, DBGrids, StdCtrls, Printers;

type
  TfrmGostiHit = class(TForm)
    PrinterSetupDialog1: TPrinterSetupDialog;
    PrintDialog1: TPrintDialog;
    GroupBox1: TGroupBox;
    Button2: TButton;
    btnPreview: TButton;
    btnPrint: TButton;
    GroupBox2: TGroupBox;
    edObrat: TEdit;
    Label1: TLabel;
    Button4: TButton;
    edprinter: TEdit;
    Label2: TLabel;
    btnPrint1: TButton;
    procedure Button2Click(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPrint1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    bkoda,stari : string;
    obrat,st_gosta,soba : Integer;
    naziv,naslov,kraj,rojen,storitev,opomba:string;
    prijava:integer;
    datum_od,datum_do: tdatetime;
  public
    { Public declarations }
  function SetDefaultPrinter(PrinterName: String): string;
  Function ListaPGostov(obrat:integer;var st_gosta,soba:integer;var naziv,naslov,kraj,rojen,storitev,opomba:string;var prijava:integer;var datum_od,datum_do: tdatetime):Boolean;
  end;

var
  frmGostiHit: TfrmGostiHit;

implementation

uses
  FormSQL, qrGostHitNalepka, Global_params;

const database_ime='DBRECEPC';

{$R *.DFM}

procedure TfrmGostiHit.Button2Click(Sender: TObject);
begin
  obrat:=StrToInt(edObrat.text);
  frmGostiHit.ListaPGostov(obrat,st_gosta,soba,naziv,naslov,kraj,rojen,storitev,opomba,prijava,datum_od,datum_do);
end;

procedure TfrmGostiHit.btnPreviewClick(Sender: TObject);
begin
try
    stari:=frmGostiHit.SetDefaultPrinter('Datamax Allegro');
except
end;
 try
  qrNalepka:=TqrNalepka.create(self);
  qrNalepka.Lnaziv.caption:=naziv;
  bkoda:=FormatFloat('00000000000000',st_gosta);
  IF qrNalepka.Barkoda.CheckBarCode(bkoda) then
    qrNalepka.Barkoda.BarCode:=bkoda
  else Begin
    ShowMessage(qrNalepka.Barkoda.LastPaintErrorText);
     qrNalepka.Barkoda.BarCode:='11111111111111'
 end;
  qrNalepka.lSoba.caption:=inttostr(soba);
  qrNalepka.lStoritev.caption:=storitev;
  qrNalepka.lVeljavnost.caption:=DateToStr(datum_od)+' - '+DateToStr(datum_do);

//  qrNalepka.Query1.close;
//  qrNalepka.Query1.parambyname('Id').value:=form1.Query1.fieldbyname('GOST_ID').value;
//  qrNalepka.Query1.open;
  qrNalepka.preview;
  finally
  qrNalepka.free;
  qrNalepka:=nil;
  end;
try
    stari:=frmGostiHit.SetDefaultPrinter(stari);
except
end;

end;

procedure TfrmGostiHit.btnPrintClick(Sender: TObject);
begin
try
    stari:=frmGostiHit.SetDefaultPrinter('Datamax Allegro');
except
end;
 try
//  frmGostiHit.ListaPGostov(obrat, st_gosta,naziv,naslov,kraj,rojen,opomba,prijava,datum_od,datum_do);
  qrNalepka:=TqrNalepka.create(self);
  qrNalepka.Lnaziv.caption:=naziv;
  bkoda:=FormatFloat('00000000000000',st_gosta);
  IF qrNalepka.Barkoda.CheckBarCode(bkoda) then
    qrNalepka.Barkoda.BarCode:=bkoda
  else Begin
    ShowMessage(qrNalepka.Barkoda.LastPaintErrorText);
     qrNalepka.Barkoda.BarCode:='11111111111111'
 end;
  qrNalepka.lSoba.caption:=inttostr(soba);
  qrNalepka.lStoritev.caption:=storitev;
  qrNalepka.lVeljavnost.caption:=DateToStr(datum_od)+' - '+DateToStr(datum_do);

  qrNalepka.print;
  finally
  qrNalepka.free;
  qrNalepka:=nil;
  end;
try
    stari:=frmGostiHit.SetDefaultPrinter(stari);
except
end;
end;

function TfrmGostiHit.SetDefaultPrinter(PrinterName: String): string;
// rezultat je styari default in hkrati se psotavi novi default
var
   I,old_def: Integer;
   Device : PChar;
   Driver : Pchar;
   Port   : Pchar;
   HdeviceMode: Thandle;
   aPrinter : TPrinter;
begin
  Printer.PrinterIndex := -1;
  getmem( device, 255);
  getmem( Driver, 255);
  getmem( Port, 255);
  aPrinter := TPrinter.create;
//deafult je bil  old_def:=printer.PrinterIndex
  old_def:=printer.PrinterIndex;
  for I := 0 to Printer.printers.Count-1 do
  begin
    if i=old_def then
       result:=Printer.printers[i];
    if Printer.printers[i] = PrinterName then
    begin
      aprinter.printerindex := i;
      aPrinter.getprinter( device, driver, port, HdeviceMode);
      StrCat(Device, ',');
      StrCat(Device, Driver );
      StrCat(Device, Port );
      WriteProfileString('windows', 'device', Device );
      StrCopy( Device, 'windows' );
      SendMessage(HWND_BROADCAST, WM_WININICHANGE, 0, Longint(@Device));
   end;
  end;
  freemem( device, 255);
  freemem( Driver, 255);
  freemem( Port, 255);
  aPrinter.free;
end;

procedure TfrmGostiHit.Button4Click(Sender: TObject);
begin
  if PrinterSetupDialog1.Execute then Begin
    stari:=frmGostiHit.SetDefaultPrinter(edprinter.Text);
    showmessage('Prej je bil default '+stari);
  end;
end;

Function TfrmGostiHit.ListaPGostov(obrat:integer;var st_gosta,soba:integer;var naziv,naslov,kraj,rojen,storitev,opomba:string;var prijava:integer;var datum_od,datum_do: tdatetime):Boolean;
var Rezultat:Variant;
begin
  if izbira('Gostje','Gost;Naziv;Naslov;Kraj;Rojen;Opomba;Prijava;Soba;Storitev;DAT_PRI;DAT_ODH',Database_ime,
           ['Naziv=SELECT SUBSTR(GOST.NAZIV,1,35) Naziv,  SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ) Kraj, '+
                         ' SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,35) Rojen, '+'GOST.OPOMBA Opomba, GOST.GOST_ID Gost, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH, '+
                         ' PREMESTITEV.PROSTOR_ID soba, STORITEV.NAZIV storitev FROM GOST,STATUS_GOSTA,PRIJAVA,PREMESTITEV,STORITEV WHERE GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID AND PRIJAVA.GOST_ID=GOST.GOST_ID AND PRIJAVA.OBRAT_ID='+IntToStr(Obrat)+' AND PRIJAVA.PRIJAVLJEN=''D'' '+
                         ' AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID AND PREMESTITEV.VRSTA_STORITVE=3 AND STORITEV.VRSTA_STORITVE=3 AND PREMESTITEV.STATUS=''A''; ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY GOST.NAZIV',
            'Tekst=SELECT SUBSTR(GOST.NAZIV,1,35) Naziv,  SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ) Kraj, '+
                         ' SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,35) Rojen, '+'GOST.OPOMBA Opomba, GOST.GOST_ID Gost, PRIJAVA.PRIJAVA_ID Prijava,PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH, '+
                         ' PREMESTITEV.PROSTOR_ID soba, STORITEV.NAZIV storitev FROM GOST,STATUS_GOSTA,PRIJAVA,PREMESTITEV,STORITEV WHERE GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID AND PRIJAVA.GOST_ID=GOST.GOST_ID AND PRIJAVA.OBRAT_ID='+IntToStr(Obrat)+' AND PRIJAVA.PRIJAVLJEN=''D'' '+
                         ' AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID AND PREMESTITEV.VRSTA_STORITVE=3 AND STORITEV.VRSTA_STORITVE=3 AND PREMESTITEV.STATUS=''A'';ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''%$%'' ORDER BY GOST.NAZIV',
            'Gost=SELECT GOST.GOST_ID Gost, SUBSTR(GOST.NAZIV,1,35) Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ) Kraj, '+
                         ' SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,35) Rojen, '+'GOST.OPOMBA Opomba, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH, '+
                         ' PREMESTITEV.PROSTOR_ID soba, STORITEV.NAZIV storitev FROM GOST,STATUS_GOSTA,PRIJAVA,PREMESTITEV,STORITEV WHERE GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID AND PRIJAVA.GOST_ID=GOST.GOST_ID AND PRIJAVA.OBRAT_ID='+IntToStr(Obrat)+' AND PRIJAVA.PRIJAVLJEN=''D'' '+
                         ' AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID AND PREMESTITEV.VRSTA_STORITVE=3 AND STORITEV.VRSTA_STORITVE=3 AND PREMESTITEV.STATUS=''A''; ORDER BY GOST.GOST_ID;AND GOST.GOST_ID>=$ ORDER BY GOST.GOST_ID'],

            Rezultat) then begin
     st_gosta:=Rezultat[0];
     naziv   :=Rezultat[1];
     naslov  :=Rezultat[2];
     kraj    :=Rezultat[3];
     rojen   :=Rezultat[4];
     Opomba  :=Rezultat[5];
     Prijava :=Rezultat[6];
     Soba    :=Rezultat[7];
     Storitev:=Rezultat[8];
     datum_od:=Rezultat[9];
     datum_do:=Rezultat[10];
     result  :=True;
  end else begin
     st_gosta:=0;
     naziv   :='';
     naslov  :='';
     kraj    :='';
     rojen   :='';
     Opomba  :='';
     soba    :=0;
     storitev:='';
     result  :=False;
  end;

end;

procedure TfrmGostiHit.FormShow(Sender: TObject);
begin
  InicializirajGlobalneParametre;
 edObrat.Text:=IntToStr(TekociObratPtt);
end;

procedure TfrmGostiHit.btnPrint1Click(Sender: TObject);
begin
try
    stari:=frmGostiHit.SetDefaultPrinter('Datamax Allegro');
except
end;
 try
  if qrNalepka= Nil then
     qrNalepka:=TqrNalepka.create(self);
  qrNalepka.Lnaziv.caption:=naziv;
  bkoda:=FormatFloat('00000000000000',st_gosta);
  IF qrNalepka.Barkoda.CheckBarCode(bkoda) then
    qrNalepka.Barkoda.BarCode:=bkoda
  else Begin
    ShowMessage(qrNalepka.Barkoda.LastPaintErrorText);
     qrNalepka.Barkoda.BarCode:='11111111111111'
 end;
  qrNalepka.lSoba.caption:='101';
  qrNalepka.lStoritev.caption:='Storitev';
  qrNalepka.lVeljavnost.caption:='Veljavnost od: '+DateToStr(datum_od)+'  do: '+DateToStr(datum_do);
  qrNalepka.print;
  finally
  end;
try
    stari:=frmGostiHit.SetDefaultPrinter(stari);
except
end;

end;

procedure TfrmGostiHit.Button1Click(Sender: TObject);
var test : textfile;
begin
  assignprn(test);
  rewrite(test);
  writeln(test,'<$02> T <CR>');
  system.closefile(test);
end;

end.
