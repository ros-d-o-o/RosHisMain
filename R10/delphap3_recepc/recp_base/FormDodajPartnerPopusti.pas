unit FormDodajPartnerPopusti;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, DBCtrls, Mask, Buttons, ExtCtrls, ComCtrls, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmDodajPartner_P = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlGlava: TPanel;
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    Label3: TLabel;
    DBEdit8: TDBEdit;
    Label6: TLabel;
    Label8: TLabel;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    sqlPartner_Popust: TFDQuery;
    sqlPartner_PopustPARTNER_ID: TFloatField;
    sqlPartner_PopustNazivPartner: TStringField;
    sqlPartner_PopustPOPUST_ID: TFloatField;
    StringField1: TStringField;
    FloatField3: TFloatField;
    StringField3: TStringField;
    sqlPartner_PopustODSTOTEK: TFloatField;
    StringField6: TStringField;
    sqlPartner_PopustOBRAT_ID: TFloatField;
    sqlPartner_PopustPART_GOST: TStringField;
    dsPartner_popust: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit1Exit(Sender: TObject);
    procedure DBEdit2Exit(Sender: TObject);
    procedure DBEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit9Exit(Sender: TObject);
    procedure DBEdit9KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure sqlPartner_PopustNewRecord(DataSet: TDataSet);
    procedure sqlPartner_PopustCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    Operacija : byte;
    ID_oper, CRM_oper : Integer;
  end;

var
  frmDodajPartner_P: TfrmDodajPartner_P;

implementation

uses
  UnitListeREC, FormPartnerPopusti, UnitPrevod, DataSQL;

{$R *.DFM}

procedure TfrmDodajPartner_P.FormShow(Sender: TObject);
begin
  ScrollBox1.Enabled := true;
  BitBtn1.Enabled := true;

  if ID_oper=0 then begin
    Label1.Caption := PrevedenTekst('Partner');
  end
  else begin
    Label1.Caption := PrevedenTekst('Gost');
  end;

  if frmPartnerPopusti.rgTipGosta.ItemIndex = 1 then
    ActiveControl := DBEdit2
  else
    ActiveControl := DBEdit1;

  if Operacija = 0 then begin
    pnlGlava.Caption := PrevedenTekst('Dodajanje podatkov');
  end
  else if Operacija = 1 then begin
    pnlGlava.Caption := PrevedenTekst('Spreminjanje podatkov');
  end;
end;

procedure TfrmDodajPartner_P.FormKeyPress(Sender: TObject; var Key: Char);
begin
 {if ActiveControl = DBMemo1 then Exit;}

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajPartner_P.DBEdit1Exit(Sender: TObject);
begin
  if (ActiveControl=BitBtn2) then Exit;

  if ID_oper=0 then begin
    if NazivPartnerja(sqlPartner_PopustPARTNER_ID.AsInteger) = '' then begin
      ActiveControl := DBEdit1;
    end;
  end
  else begin
    if NazivGostaIzSifranta(sqlPartner_PopustPARTNER_ID.Value) = '' then begin
      ActiveControl := DBEdit1;
    end;
  end;
end;

procedure TfrmDodajPartner_P.DBEdit2Exit(Sender: TObject);
var
  procent:double;
begin
  if (ActiveControl=DBEdit1) OR (ActiveControl=BitBtn2) then Exit;

  if NazivPopusta(0,sqlPartner_PopustPOPUST_ID.AsInteger, procent) = '' then begin
    ActiveControl := DBEdit2;
  end;
end;

procedure TfrmDodajPartner_P.DBEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifraG : double;
  Sifra,drz_id : integer;
  Naziv, naslov,kraj,rojen,opomba,spo : string;
  OK : boolean;
begin
  case key of
    VK_F2 : if ID_oper = 0 then begin
              if ListaPartnerjev(sifra, naziv) then
                sqlPartner_PopustPARTNER_ID.AsInteger := sifra;
            end
            else begin
              if CRM_oper=1 then
                OK := ListaCRM_Gostov(sifraG, Naziv,naslov,kraj,rojen,opomba,drz_id,spo)
              else
                OK := ListaVsehGostov(sifraG, Naziv,naslov,kraj,rojen,opomba,drz_id,spo);

              if OK then
                sqlPartner_PopustPARTNER_ID.Value := sifraG;
            end;
  end;
end;

procedure TfrmDodajPartner_P.DBEdit2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
  odstotek : double;
begin
  case key of
    VK_F2 : if ListaVsehPopustov(0,sifra, naziv,odstotek) then
              sqlPartner_PopustPOPUST_ID.AsInteger := sifra;
  end;
end;

procedure TfrmDodajPartner_P.DBEdit9Exit(Sender: TObject);
begin
  if (ActiveControl=BitBtn2) OR (sqlPartner_PopustOBRAT_ID.AsInteger = 0) then Exit;

  if NazivSTR_MEST(sqlPartner_PopustOBRAT_ID.AsInteger) = '' then begin
    ActiveControl := DBEdit9;
  end;
end;

procedure TfrmDodajPartner_P.DBEdit9KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
begin
  case key of
    VK_F2 : if ListaSTR_MEST(sifra, naziv) then
              sqlPartner_PopustOBRAT_ID.AsInteger := sifra;
  end;
end;

procedure TfrmDodajPartner_P.sqlPartner_PopustNewRecord(DataSet: TDataSet);
begin
  sqlPartner_Popust['PARTNER_ID'] := 0;
  sqlPartner_Popust['POPUST_ID'] := 0;
end;

procedure TfrmDodajPartner_P.sqlPartner_PopustCalcFields(
  DataSet: TDataSet);
begin
  if ID_oper = 0 then
    sqlPartner_Popust['NazivPartner'] := NazivPartnerja(sqlPartner_PopustPARTNER_ID.AsInteger)
  else
    sqlPartner_Popust['NazivPartner'] := NazivGostaIzSifranta(sqlPartner_PopustPARTNER_ID.Value);

  sqlPartner_Popust['NazivObrata'] := NazivSTR_MEST(sqlPartner_PopustOBRAT_ID.AsInteger);

  dmSQL.Query('select POPUST.POPUST_ID, POPUST.NAZIV, POPUST.ODSTOTEK, VRSTA_STORITVE.NAZIV as VRSTA '+
              'from POPUST, VRSTA_STORITVE '+
              'where POPUST.STATUS = VRSTA_STORITVE.VRSTA_STORITVE '+
               ' and POPUST.POPUST_ID ='+ IntToStr(sqlPartner_PopustPOPUST_ID.AsInteger), 'dbRecepc');

  if not dmSQL.Prazno then begin
    sqlPartner_Popust['NazivPopusta'] := dmSQL.SQL.FieldByName('NAZIV').AsString;
    sqlPartner_Popust['Procent'] := dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat;
    sqlPartner_Popust['Stratus'] := dmSQL.SQL.FieldByName('VRSTA').AsString;
  end;
end;

end.
