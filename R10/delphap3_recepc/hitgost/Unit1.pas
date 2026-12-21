unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  ExtCtrls, DBCtrls, Grids, DBGrids, StdCtrls, Printers, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TForm1 = class(TForm)
    Button1: TButton;
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    DataSource1: TDataSource;
    Query1: TFDQuery;
    Button2: TButton;
    Button3: TButton;
    PrinterSetupDialog1: TPrinterSetupDialog;
    Button4: TButton;
    PrintDialog1: TPrintDialog;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    { Private declarations }
    stari : string;
  public
    { Public declarations }
  function SetDefaultPrinter(PrinterName: String): string;
  Function ListaPrijavljenihGostov(obrat:integer;var st_gosta:integer;var naziv,naslov,kraj,rojen,opomba:string;var prijava:integer;var datum_od,datum_do: tdatetime):Boolean;
  end;

var
  Form1: TForm1;

implementation

uses
  Unit2, FormSQL;

{$R *.DFM}

procedure TForm1.Button2Click(Sender: TObject);
begin
Query1.close;
Query1.open;

end;

procedure TForm1.Button1Click(Sender: TObject);
begin
try
    stari:=Form1.SetDefaultPrinter('Datamax Allegro');
except
end;
 try
  qrNalepka:=TqrNalepka.create(self);
  qrNalepka.Query1.close;
  qrNalepka.Query1.parambyname('Id').value:=form1.Query1.fieldbyname('GOST_ID').value;
  qrNalepka.Query1.open;
  qrNalepka.preview;
  finally
  qrNalepka.free;
  qrNalepka:=nil;
  end;
try
    stari:=Form1.SetDefaultPrinter(stari);
except
end;

end;

procedure TForm1.Button3Click(Sender: TObject);
begin
try
    stari:=Form1.SetDefaultPrinter('Datamax Allegro');
except
end;
 try
  qrNalepka:=TqrNalepka.create(self);
  qrNalepka.Query1.close;
  qrNalepka.Query1.parambyname('Id').value:=form1.Query1.fieldbyname('GOST_ID').value;
  qrNalepka.Query1.open;
  qrNalepka.print;
  finally
  qrNalepka.free;
  qrNalepka:=nil;
  end;
try
    stari:=Form1.SetDefaultPrinter(stari);
except
end;
end;

function TForm1.SetDefaultPrinter(PrinterName: String): string;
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

procedure TForm1.Button4Click(Sender: TObject);
begin
  if PrinterSetupDialog1.Execute then Begin
    stari:=Form1.SetDefaultPrinter('Datamax Allegro');
    showmessage('Prej je bil default '+stari);
  end;
end;

Function ListaPrijavljenihGostov(obrat:integer;var st_gosta:integer;var naziv,naslov,kraj,rojen,opomba:string;var prijava:integer;var datum_od,datum_do: tdatetime):Boolean;
var Rezultat:Variant;
begin
  if izbira('Gostje','Gost;Naziv;Naslov;Kraj;Rojen;Opomba;Prijava;DAT_PRI;DAT_ODH',Database_ime,
           ['Naziv=SELECT SUBSTR(GOST.NAZIV,1,35) Naziv,  SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ) Kraj, '+
                         'SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,35) Rojen, '+'GOST.OPOMBA Opomba, GOST.GOST_ID Gost, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH '+
                         ' FROM GOST,STATUS_GOSTA,PRIJAVA WHERE GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID AND PRIJAVA.GOST_ID=GOST.GOST_ID AND PRIJAVA.OBRAT_ID='+IntToStr(Obrat)+' AND PRIJAVA.PRIJAVLJEN=''D'';ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY GOST.NAZIV',
            'Tekst=SELECT SUBSTR(GOST.NAZIV,1,35) Naziv,  SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ) Kraj, '+
                         'SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,35) Rojen, '+'GOST.OPOMBA Opomba, GOST.GOST_ID Gost, PRIJAVA.PRIJAVA_ID Prijava,PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH '+
                         ' FROM GOST,STATUS_GOSTA,PRIJAVA WHERE GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID AND PRIJAVA.GOST_ID=GOST.GOST_ID AND PRIJAVA.OBRAT_ID='+IntToStr(Obrat)+' AND PRIJAVA.PRIJAVLJEN=''D'';ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''%$%'' ORDER BY GOST.NAZIV',
            'Gost=SELECT GOST.GOST_ID Gost, SUBSTR(GOST.NAZIV,1,35) Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ) Kraj, '+
                        'SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,35) Rojen, '+'GOST.OPOMBA Opomba, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH  '+
                        ' FROM GOST,STATUS_GOSTA,PRIJAVA WHERE GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID AND PRIJAVA.GOST_ID=GOST.GOST_ID AND PRIJAVA.OBRAT_ID='+IntToStr(Obrat)+' AND PRIJAVA.PRIJAVLJEN=''D'';ORDER BY GOST.GOST_ID;AND GOST.GOST_ID>=$ ORDER BY GOST.GOST_ID'],
            Rezultat) then begin
     st_gosta:=Rezultat[0];
     naziv   :=Rezultat[1];
     naslov  :=Rezultat[2];
     kraj    :=Rezultat[3];
     rojen   :=Rezultat[4];
     Opomba  :=Rezultat[5];
     Prijava :=Rezultat[6];
     datum_od:=Rezultat[7];
     datum_do:=Rezultat[8];
     result  :=True;
  end else begin
     st_gosta:=0;
     naziv   :='';
     naslov  :='';
     kraj    :='';
     rojen   :='';
     Opomba  :='';
     result  :=False;
  end;
end;

end.
