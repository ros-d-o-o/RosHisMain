unit DialogNivo4;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls,
  wwdbedit, Wwdotdot, Wwdbcomb;

type
  TdlgNivo4 = class(TdlgOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    cbEM: TDBLookupComboBox;
    Label6: TLabel;
    DBEdit5: TDBEdit;
    Label7: TLabel;
    cbTarifa: TDBLookupComboBox;
    Label8: TLabel;
    DBEdit6: TDBEdit;
    Label9: TLabel;
    DBEdit7: TDBEdit;
    Label10: TLabel;
    cbNivo1: TDBLookupComboBox;
    Label11: TLabel;
    DBEdit8: TDBEdit;
    Label12: TLabel;
    cbNivo2: TDBLookupComboBox;
    Label13: TLabel;
    DBEdit9: TDBEdit;
    Label14: TLabel;
    cbNivo3: TDBLookupComboBox;
    Label15: TLabel;
    DBEdit10: TDBEdit;
    Label16: TLabel;
    DBEdit11: TDBEdit;
    Label17: TLabel;
    DBEdit12: TDBEdit;
    Label18: TLabel;
    DBEdit13: TDBEdit;
    Label19: TLabel;
    DBEdit14: TDBEdit;
    Label20: TLabel;
    DBEdit15: TDBEdit;
    Label21: TLabel;
    DBEdit16: TDBEdit;
    Label22: TLabel;
    DBEdit17: TDBEdit;
    Label23: TLabel;
    DBEdit18: TDBEdit;
    Label24: TLabel;
    Label25: TLabel;
    DBEdit20: TDBEdit;
    Label26: TLabel;
    DBEdit21: TDBEdit;
    Label27: TLabel;
    DBEdit22: TDBEdit;
    cbIntPlacilo: TwwDBComboBox;
    cbPenzion: TwwDBComboBox;
    cbIzpisNarocila: TwwDBComboBox;
    CbNacinProdaje: TwwDBComboBox;
    dbteza: TDBEdit;
    edRecept: TEdit;
    cbVuporabi: TwwDBComboBox;
    dbvuporabi: TDBEdit;
    Label28: TLabel;
    DBEdit19: TDBEdit;
    Label30: TLabel;
    cbSifraURS: TDBLookupComboBox;
    DBEdit23: TDBEdit;
    Label29: TLabel;
    procedure DBEdit11KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit10Exit(Sender: TObject);
    procedure DBEdit4KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit5KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit7KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit8KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit9KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit13KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit18KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit12KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbtezaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbvuporabiKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit19KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit2Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgNivo4: TdlgNivo4;

implementation

uses DataNivo4, FormSQL;

{$R *.DFM}

procedure TdlgNivo4.DBEdit11KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Rezultat : Variant;
begin
  inherited;
   if Key = VK_F2 then
    begin
      Key := 0;
      if Izbira('Receptura ','Receptura;Naziv','GASTRO',
            ['Naziv=SELECT RECEPTURA_ID as "Receptura",NAZIV as "Naziv" FROM GRECEPT;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
             'Receptura=SELECT RECEPTURA_ID as "Receptura",NAZIV as "Naziv" FROM GRECEPT;ORDER BY RECEPTURA_ID;WHERE RECEPTURA_ID>=$ ORDER BY RECEPTURA_ID'],Rezultat) then Begin
          edRecept.Text:=Rezultat[1];
          dmNivo4.tblnivo4SIFRA_RECEPTURE.AsInteger:=Rezultat[0];
      end;
    end;
end;

procedure TdlgNivo4.DBEdit10Exit(Sender: TObject);
begin
  inherited;
  if dmNivo4.tblNivo4.FieldByName('PLU_CODE').AsInteger > 0 then
//     dmNivo4.KontrolaPlu(dmNivo4.tblNivo4.FieldByName('PLU_CODE').AsInteger,1); // kontrola ki pokaže sporoèilo

end;

procedure TdlgNivo4.DBEdit4KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F2 then Begin
     key:=0;
     cbEM.DropDown;
     ActiveControl:=cbEM;
  end;
end;

procedure TdlgNivo4.DBEdit5KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F2 then Begin
     key:=0;
     cbtarifa.DropDown;
     ActiveControl:=cbtarifa;
  end;
end;

procedure TdlgNivo4.DBEdit7KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F2 then Begin
     key:=0;
     cbnivo1.DropDown;
     ActiveControl:=cbnivo1;
  end;
end;

procedure TdlgNivo4.DBEdit8KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F2 then Begin
     key:=0;
     cbnivo2.DropDown;
     ActiveControl:=cbnivo2;
  end;
end;

procedure TdlgNivo4.DBEdit9KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F2 then Begin
     key:=0;
     cbnivo3.DropDown;
     ActiveControl:=cbnivo3;
  end;
end;

procedure TdlgNivo4.DBEdit13KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F2 then Begin
     key:=0;
     cbpenzion.DropDown;
     ActiveControl:=cbpenzion;
  end;
end;

procedure TdlgNivo4.DBEdit18KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F2 then Begin
     key:=0;
     cbizpisnarocila.DropDown;
     ActiveControl:=cbizpisnarocila;
  end;
end;

procedure TdlgNivo4.DBEdit12KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F2 then Begin
     key:=0;
     cbnacinprodaje.DropDown;
     ActiveControl:=cbnacinprodaje;
  end;
end;

procedure TdlgNivo4.dbtezaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F2 then Begin
     key:=0;
     cbintplacilo.DropDown;
     ActiveControl:=cbintplacilo;
  end;
end;

procedure TdlgNivo4.dbvuporabiKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F2 then Begin
     key:=0;
     cbvuporabi.DropDown;
     ActiveControl:=cbvuporabi;
  end;
end;

procedure TdlgNivo4.DBEdit19KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F2 then Begin
     key:=0;
     cbSifraurs.DropDown;
     ActiveControl:=cbsifraurs;
  end;
end;

procedure TdlgNivo4.DBEdit2Exit(Sender: TObject);
begin
  inherited;
  dmNivo4.tblNivo4NAZIV_ZA_RAC.AsString:=dmNivo4.tblNivo4NAZIV.AsString;
end;

end.
