unit FormDodajTP_Stor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Buttons, ExtCtrls, ComCtrls;

type
  TfrmDodajTP_Stor = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlGlava: TPanel;
    Panel1: TPanel;
    Label3: TLabel;
    DBEdit4: TDBEdit;
    Label4: TLabel;
    DBEdit5: TDBEdit;
    Panel2: TPanel;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    DBEdit6: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Panel3: TPanel;
    Panel4: TPanel;
    Label5: TLabel;
    DBEdit7: TDBEdit;
    Label6: TLabel;
    DBEdit8: TDBEdit;
    Label7: TLabel;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    Label8: TLabel;
    DBEdit11: TDBEdit;
    DBEdit12: TDBEdit;
    Label9: TLabel;
    DBEdit13: TDBEdit;
    DBEdit14: TDBEdit;
    Label10: TLabel;
    DBEdit15: TDBEdit;
    DBEdit16: TDBEdit;
    Label11: TLabel;
    DBEdit17: TDBEdit;
    DBEdit18: TDBEdit;
    Label12: TLabel;
    DBEdit19: TDBEdit;
    DBEdit20: TDBEdit;
    Label13: TLabel;
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit1Exit(Sender: TObject);
    procedure DBEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit2Exit(Sender: TObject);
    procedure DBEdit9KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit9Exit(Sender: TObject);
    procedure DBEdit11Exit(Sender: TObject);
    procedure DBEdit11KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit13KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit15KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit15Exit(Sender: TObject);
    procedure DBEdit17Exit(Sender: TObject);
    procedure DBEdit17KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit19KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit19Exit(Sender: TObject);
    procedure DBEdit13Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Operacija : byte;
  end;

var
  frmDodajTP_Stor: TfrmDodajTP_Stor;

implementation

uses UnitListeREC, FormTP_Stor, FormStoritveZaIzbiro, UnitPrevod;

{$R *.DFM}

procedure TfrmDodajTP_Stor.FormShow(Sender: TObject);
begin
  BitBtn1.Enabled := true;

  if frmTP_Stor.rgSoba.ItemIndex = 1 then
    ActiveControl := DBEdit2
  else
    ActiveControl := DBEdit4;

  if Operacija = 0 then begin
    pnlGlava.Caption := PrevedenTekst('Dodajanje podatkov');
  end
  else if Operacija = 1 then begin
    pnlGlava.Caption := PrevedenTekst('Spreminjanje podatkov');
  end;
end;

procedure TfrmDodajTP_Stor.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajTP_Stor.DBEdit1Exit(Sender: TObject);
begin
  if (ActiveControl=BitBtn2) then Exit;

  if NazivTipaSobe(frmTP_Stor.sqlTP_StorTIP_PROSTOR_ID.AsInteger)='' then
    ActiveControl := DBEdit1;
end;

procedure TfrmDodajTP_Stor.DBEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
begin
  with frmTP_Stor do
    case key of
      VK_F2 : if ListaTipovSob(0,0, sifra,naziv) then
                sqlTP_StorTIP_PROSTOR_ID.AsInteger := sifra;
    end;
end;

procedure TfrmDodajTP_Stor.DBEdit2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Vrsta, Sifra : Integer;
begin
  with frmTP_Stor do
    case key of
      VK_F2 : if frmStoritveZaIzbiro.IzbiraStoritve([3],3,Vrsta,Sifra) then
                sqlTP_StorSTORITEV_ID.AsInteger := Sifra;
    end;
end;

procedure TfrmDodajTP_Stor.DBEdit2Exit(Sender: TObject);
begin
  if (ActiveControl=BitBtn2) then Exit;

  if NazivStoritve(3,frmTP_Stor.sqlTP_StorSTORITEV_ID.AsInteger)='' then
    ActiveControl := DBEdit2;
end;

procedure TfrmDodajTP_Stor.DBEdit9KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
  proc : double;
begin
  with frmTP_Stor do
    case key of
      VK_F2 : if ListaPopustov(0,'R', sifra,naziv, proc) then
                sqlTP_StorLAST_MINUTE.AsInteger := sifra;
    end;
end;

procedure TfrmDodajTP_Stor.DBEdit9Exit(Sender: TObject);
var
  proc : double;
begin
  if (ActiveControl=BitBtn2) OR (frmTP_Stor.sqlTP_StorLAST_MINUTE.AsInteger=0) then Exit;

  if NazivPopusta(0,frmTP_Stor.sqlTP_StorLAST_MINUTE.AsInteger, proc)='' then
    ActiveControl := DBEdit9;
end;

procedure TfrmDodajTP_Stor.DBEdit11Exit(Sender: TObject);
var
  proc : double;
begin
  if (ActiveControl=BitBtn2) OR (frmTP_Stor.sqlTP_StorNA_ZASEDENOST.AsInteger=0) then Exit;

  if NazivPopusta(0,frmTP_Stor.sqlTP_StorNA_ZASEDENOST.AsInteger, proc)='' then
    ActiveControl := DBEdit11;
end;

procedure TfrmDodajTP_Stor.DBEdit11KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
  proc : double;
begin
  with frmTP_Stor do
    case key of
      VK_F2 : if ListaPopustov(0,'R', sifra,naziv, proc) then
                sqlTP_StorNA_ZASEDENOST.AsInteger := sifra;
    end;
end;

procedure TfrmDodajTP_Stor.DBEdit13KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
  proc : double;
begin
  with frmTP_Stor do
    case key of
      VK_F2 : if ListaPopustov(0,'R', sifra,naziv, proc) then
                sqlTP_StorNA_BIVANJE.AsInteger := sifra;
    end;
end;

procedure TfrmDodajTP_Stor.DBEdit13Exit(Sender: TObject);
var
  proc : double;
begin
  if (ActiveControl=BitBtn2) OR (frmTP_Stor.sqlTP_StorNA_BIVANJE.AsInteger=0) then Exit;

  if NazivPopusta(0,frmTP_Stor.sqlTP_StorNA_BIVANJE.AsInteger, proc)='' then
    ActiveControl := DBEdit13;
end;

procedure TfrmDodajTP_Stor.DBEdit15KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
  proc : double;
begin
  with frmTP_Stor do
    case key of
      VK_F2 : if ListaPopustov(0,'R', sifra,naziv, proc) then
                sqlTP_StorKRATKO_BIVANJE.AsInteger := sifra;
    end;
end;

procedure TfrmDodajTP_Stor.DBEdit15Exit(Sender: TObject);
var
  proc : double;
begin
  if (ActiveControl=BitBtn2) OR (frmTP_Stor.sqlTP_StorKRATKO_BIVANJE.AsInteger=0) then Exit;

  if NazivPopusta(0,frmTP_Stor.sqlTP_StorKRATKO_BIVANJE.AsInteger, proc)='' then
    ActiveControl := DBEdit15;
end;

procedure TfrmDodajTP_Stor.DBEdit17Exit(Sender: TObject);
var
  proc : double;
begin
  if (ActiveControl=BitBtn2) OR (frmTP_Stor.sqlTP_StorPOPUST1.AsInteger=0) then Exit;

  if NazivPopusta(0,frmTP_Stor.sqlTP_StorPOPUST1.AsInteger, proc)='' then
    ActiveControl := DBEdit17;
end;

procedure TfrmDodajTP_Stor.DBEdit17KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
  proc : double;
begin
  with frmTP_Stor do
    case key of
      VK_F2 : if ListaPopustov(0,'R', sifra,naziv, proc) then
                sqlTP_StorPOPUST1.AsInteger := sifra;
    end;
end;

procedure TfrmDodajTP_Stor.DBEdit19KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
  proc : double;
begin
  with frmTP_Stor do
    case key of
      VK_F2 : if ListaPopustov(0,'R', sifra,naziv, proc) then
                sqlTP_StorPOPUST2.AsInteger := sifra;
    end;
end;

procedure TfrmDodajTP_Stor.DBEdit19Exit(Sender: TObject);
var
  proc : double;
begin
  if (ActiveControl=BitBtn2) OR (frmTP_Stor.sqlTP_StorPOPUST2.AsInteger=0) then Exit;

  if NazivPopusta(0,frmTP_Stor.sqlTP_StorPOPUST2.AsInteger, proc)='' then
    ActiveControl := DBEdit19;
end;

end.
