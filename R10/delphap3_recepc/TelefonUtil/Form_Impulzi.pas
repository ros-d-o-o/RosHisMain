unit Form_Impulzi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Mask, StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  Tfrm_Impulzi = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    pnlGumbi: TPanel;
    BitBtn2: TBitBtn;
    Label2: TLabel;
    EditTelefonOd: TEdit;
    Label3: TLabel;
    EditDatumOd: TMaskEdit;
    EditUraOd: TMaskEdit;
    Label4: TLabel;
    EditDatumDo: TMaskEdit;
    EditUraDo: TMaskEdit;
    sqlImpulzi: TFDQuery;
    dmImpulzi: TDataSource;
    grdImpulzi: TDBGrid;
    sqlImpulziIMPULZI_AI: TFloatField;
    sqlImpulziSOBA_ID: TFloatField;
    sqlImpulziTELEFON_ID: TFloatField;
    sqlImpulziKLICNA_ID: TStringField;
    sqlImpulziDATUM_KLICA: TDateTimeField;
    sqlImpulziIMPULZI: TFloatField;
    sqlImpulziURA_TRAJANJE: TDateTimeField;
    sqlImpulziURA_KONEC: TDateTimeField;
    sqlImpulziCENA: TFloatField;
    sqlImpulziSTATUS: TFloatField;
    sqlImpulziDATUM_ZAPISA: TDateTimeField;
    sqlImpulziPRIJAVA_ID: TFloatField;
    sqlImpulziRACUN_ID: TFloatField;
    sqlImpulziRACUN_ZAP: TFloatField;
    sqlImpulziOznakaStatus: TStringField;
    Label1: TLabel;
    EditKol: TEdit;
    Label5: TLabel;
    EditVred: TEdit;
    Label6: TLabel;
    EditTelefonDo: TEdit;
    Label7: TLabel;
    sqlImpulziVrednost: TFloatField;
    btnTiskaj: TBitBtn;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    EditKol_OK: TEdit;
    Label12: TLabel;
    EditVred_OK: TEdit;
    Label13: TLabel;
    EditKol_O: TEdit;
    Label14: TLabel;
    EditVred_O: TEdit;
    procedure EditDatumOdExit(Sender: TObject);
    procedure PostaviPregled(Sender: TObject);
    procedure EditTelefonOdExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure sqlImpulziCalcFields(DataSet: TDataSet);
    procedure EditTelefonDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
  private
    { Private declarations }
    TelefonOd,TelefonDo : LongInt;
    DatumOd,DatumDo : TDateTime;
    KolikoPTT,VredPTT : Double;
    KolikoPTT_OK,VredPTT_OK : Double;
    procedure PostaviVrednosti;
  public
    { Public declarations }
    procedure ObdelajImpulze;
  end;

var
  frm_Impulzi: Tfrm_Impulzi;

implementation

uses
  DataSQL, OdjavaGlob, Global_params, FormQR_Impulzi, AppGlob, RecpGlob, 
  UnitKonvertSQL;

{$R *.DFM}

procedure Tfrm_Impulzi.ObdelajImpulze;
begin
  TelefonOd := 0;
  TelefonDo := 0;
  EditTelefonOd.Text := IntToStr(TelefonOd);
  EditTelefonDo.Text := IntToStr(TelefonOd);

  DatumOd := Date;
  DatumDo := Date+EncodeTime(23,59,59,999);
  {DatumDo := Now;}

  EditDatumOd.Text := DateToStr(DatumOd);
  EditUraOd.Text := TimeToStr(DatumOd);
  EditDatumDo.Text := DateToStr(DatumDo);
  EditUraDo.Text := TimeToStr(DatumDo);

  ActiveControl := EditTelefonOd;

  PostaviPregled(Self);

  ShowModal;
end;

procedure Tfrm_Impulzi.EditDatumOdExit(Sender: TObject);
begin
  DatumOd := Int(StrToDate(EditDatumOd.Text)) +
             Frac(StrToTime(EditUraOd.Text));
  DatumDo := Int(StrToDate(EditDatumDo.Text)) +
             Frac(StrToTime(EditUraDo.Text));

  PostaviPregled(Self);
end;

procedure Tfrm_Impulzi.PostaviPregled(Sender: TObject);
var
  TOd,TDo : LongInt;
  Kabine_str, Stavek : string;
begin
  if TelefonOd <> 0 then
    TOd := TelefonOd
  else
    TOd := 0;

  if TelefonDo <> 0 then
    TDo := TelefonDo
  else
    TDo := 999999999;


  sqlImpulzi.Close;

  if VsiTelefoni_prm then begin
    Stavek := 'select * from IMPULZI '+
              'where TELEFON_ID>='+IntToStr(TOd)+
               ' and TELEFON_ID<='+IntToStr(TDo)+
               ' and DATUM_KLICA>='+FormatSQLDateTime(DatumOd)+
               ' and DATUM_KLICA<='+FormatSQLDateTime(DatumDo);

    if RecpGlob.KontrolaFirma_prm then
      Stavek := Stavek + ' and nvl(FIRMA,'+IntToStr(RecpGlob.FirmaObrat)+') = '+ IntToStr(RecpGlob.FirmaObrat);

    Stavek := Stavek + ' order by IMPULZI_AI';
  end
  else begin
    Kabine_str := '0';
    if Kabina_1_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_1_prm);
    if Kabina_2_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_2_prm);
    if Kabina_3_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_3_prm);
    if Kabina_4_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_4_prm);
    if Kabina_5_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_5_prm);
    if Kabina_6_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_6_prm);
    if Kabina_7_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_7_prm);
    if Kabina_8_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_8_prm);

    Stavek := 'select * from IMPULZI '+
              'where TELEFON_ID>='+IntToStr(TOd)+
               ' and TELEFON_ID<='+IntToStr(TDo)+
               ' and (SOBA_ID<>0 OR TELEFON_ID in ('+Kabine_str+'))'+
               ' and DATUM_KLICA>='+FormatSQLDateTime(DatumOd)+
               ' and DATUM_KLICA<='+FormatSQLDateTime(DatumDo);

    if RecpGlob.KontrolaFirma_prm then
      Stavek := Stavek + ' and nvl(FIRMA,'+IntToStr(RecpGlob.FirmaObrat)+') = '+ IntToStr(RecpGlob.FirmaObrat);

    Stavek := Stavek + ' order by IMPULZI_AI';
  end;

  sqlImpulzi.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);
  sqlImpulzi.Open;

(*  sqlImpulzi.Close;
  sqlImpulzi.ParamByName('TelOd').AsInteger := TOd;
  sqlImpulzi.ParamByName('TelDo').AsInteger := TDo;
  if VsiTelefoni_prm then
    sqlImpulzi.ParamByName('Soba').AsInteger := 999999999  { vsi }
  else
    sqlImpulzi.ParamByName('Soba').AsInteger := 0;          { samo sobe }
  sqlImpulzi.ParamByName('OdDat').AsDateTime := DatumOd;
  sqlImpulzi.ParamByName('DoDat').AsDateTime := DatumDo;

  sqlImpulzi.Open; *)

  PostaviVrednosti;
end;

procedure Tfrm_Impulzi.PostaviVrednosti;
begin
  KolikoPTT := 0;
  VredPTT := 0;
  KolikoPTT_OK := 0;
  VredPTT_OK := 0;

  sqlImpulzi.DisableControls;
  sqlImpulzi.First;
  while not sqlImpulzi.Eof do begin

    KolikoPTT := KolikoPTT +  sqlImpulziIMPULZI.AsFloat;
    VredPTT   := VredPTT   +  sqlImpulziIMPULZI.AsFloat * sqlImpulziCENA.AsFloat;

    if sqlImpulziSTATUS.AsInteger=1 then begin
      KolikoPTT_OK := KolikoPTT_OK +  sqlImpulziIMPULZI.AsFloat;
      VredPTT_OK   := VredPTT_OK   +  sqlImpulziIMPULZI.AsFloat * sqlImpulziCENA.AsFloat;
    end;

    sqlImpulzi.Next;
  end;
  sqlImpulzi.EnableControls;

  EditKol.Text := FloatToStr(KolikoPTT);
  EditVred.Text := FormatFloat('###,###,##0.00',VredPTT);
  EditKol_OK.Text := FloatToStr(KolikoPTT_OK);
  EditVred_OK.Text := FormatFloat('###,###,##0.00',VredPTT_OK);
  EditKol_O.Text := FloatToStr(KolikoPTT-KolikoPTT_OK);
  EditVred_O.Text := FormatFloat('###,###,##0.00',VredPTT-VredPTT_OK);
end;

procedure Tfrm_Impulzi.EditTelefonOdExit(Sender: TObject);
begin
  try
    TelefonOd := StrToInt(EditTelefonOd.Text);

    PostaviPregled(Self);
  except
    ActiveControl := EditTelefonOd;
  end;
end;

procedure Tfrm_Impulzi.EditTelefonDoExit(Sender: TObject);
begin
  try
    TelefonDo := StrToInt(EditTelefonDo.Text);

    PostaviPregled(Self);
  except
    ActiveControl := EditTelefonDo;
  end;
end;

procedure Tfrm_Impulzi.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ActiveControl = grdImpulzi then
    Exit;

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure Tfrm_Impulzi.sqlImpulziCalcFields(DataSet: TDataSet);
begin
  if sqlImpulziSTATUS.AsInteger=1 then
    sqlImpulzi['OznakaStatus'] := 'OK'
  else
    sqlImpulzi['OznakaStatus'] := '';

  sqlImpulzi['Vrednost'] := sqlImpulziIMPULZI.AsFloat * sqlImpulziCENA.AsFloat;
end;

procedure Tfrm_Impulzi.btnTiskajClick(Sender: TObject);
begin
  TiskajImpulze;
end;

end.
