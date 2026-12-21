unit FormSintImpulzi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Mask, StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmSintImpulzi = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    pnlGumbi: TPanel;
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
    EditKol: TEdit;
    EditVred: TEdit;
    Label6: TLabel;
    EditTelefonDo: TEdit;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    EditKol_OK: TEdit;
    EditVred_OK: TEdit;
    EditKol_O: TEdit;
    EditVred_O: TEdit;
    sqlImpulziTELEFON_ID: TFloatField;
    sqlImpulziSOBA_ID: TFloatField;
    sqlImpulziKOL_PLACANO: TFloatField;
    sqlImpulziVRED_PLACANO: TFloatField;
    sqlImpulziKOL_ODPRTO: TFloatField;
    sqlImpulziVRED_ODPRTO: TFloatField;
    sqlImpulziCena: TFloatField;
    sqlImpulziKOL_SKUP: TFloatField;
    sqlImpulziVRED_SKUP: TFloatField;
    Panel1: TPanel;
    btnTiskaj: TBitBtn;
    BitBtn2: TBitBtn;
    procedure EditDatumOdExit(Sender: TObject);
    procedure PostaviPregled(Sender: TObject);
    procedure EditTelefonOdExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure sqlImpulziCalcFields(DataSet: TDataSet);
    procedure EditTelefonDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdImpulziEnter(Sender: TObject);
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
  frmSintImpulzi: TfrmSintImpulzi;

implementation

uses
  DataSQL, OdjavaGlob, Global_params, AppGlob, FormQR_SintImpulzi, 
  UnitKonvertSQL, RecpGlob;

{$R *.DFM}

procedure TfrmSintImpulzi.ObdelajImpulze;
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

procedure TfrmSintImpulzi.EditDatumOdExit(Sender: TObject);
begin
  DatumOd := Int(StrToDate(EditDatumOd.Text)) +
             Frac(StrToTime(EditUraOd.Text));
  DatumDo := Int(StrToDate(EditDatumDo.Text)) +
             Frac(StrToTime(EditUraDo.Text));

  {PostaviPregled(Self);}
end;

procedure TfrmSintImpulzi.PostaviPregled(Sender: TObject);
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
    Stavek := 'select TELEFON_ID,SOBA_ID, '+
                     'sum(decode(STATUS,1,IMPULZI,0)) as KOL_PLACANO, '+
                     'sum(decode(STATUS,1,IMPULZI*CENA,0)) as VRED_PLACANO, '+
                     'sum(decode(STATUS,1,0,IMPULZI)) as KOL_ODPRTO, '+
                     'sum(decode(STATUS,1,0,IMPULZI*CENA)) as VRED_ODPRTO '+
              'from IMPULZI '+
              'where TELEFON_ID>='+IntToStr(TOd)+
               ' and TELEFON_ID<='+IntToStr(TDo)+
               ' and DATUM_KLICA>='+FormatSQLDateTime(DatumOd)+
               ' and DATUM_KLICA<='+FormatSQLDateTime(DatumDo);

    if RecpGlob.KontrolaFirma_prm then
      Stavek := Stavek + ' and nvl(FIRMA,'+IntToStr(RecpGlob.FirmaObrat)+') = '+ IntToStr(RecpGlob.FirmaObrat);

    Stavek := Stavek + ' group by TELEFON_ID,SOBA_ID '+
                       ' order by TELEFON_ID,SOBA_ID ';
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

    Stavek := 'select TELEFON_ID,SOBA_ID, '+
                     'sum(decode(STATUS,1,IMPULZI,0)) as KOL_PLACANO, '+
                     'sum(decode(STATUS,1,IMPULZI*CENA,0)) as VRED_PLACANO, '+
                     'sum(decode(STATUS,1,0,IMPULZI)) as KOL_ODPRTO, '+
                     'sum(decode(STATUS,1,0,IMPULZI*CENA)) as VRED_ODPRTO '+
              'from IMPULZI '+
              'where TELEFON_ID>='+IntToStr(TOd)+
               ' and TELEFON_ID<='+IntToStr(TDo)+
               ' and (SOBA_ID<>0 OR TELEFON_ID in ('+Kabine_str+'))'+
               ' and DATUM_KLICA>='+FormatSQLDateTime(DatumOd)+
               ' and DATUM_KLICA<='+FormatSQLDateTime(DatumDo);

    if RecpGlob.KontrolaFirma_prm then
      Stavek := Stavek + ' and nvl(FIRMA,'+IntToStr(RecpGlob.FirmaObrat)+') = '+ IntToStr(RecpGlob.FirmaObrat);

    Stavek := Stavek + ' group by TELEFON_ID,SOBA_ID '+
                       ' order by TELEFON_ID,SOBA_ID ';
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

procedure TfrmSintImpulzi.PostaviVrednosti;
begin
  KolikoPTT := 0;
  VredPTT := 0;
  KolikoPTT_OK := 0;
  VredPTT_OK := 0;

  sqlImpulzi.DisableControls;
  sqlImpulzi.First;
  while not sqlImpulzi.Eof do begin

    KolikoPTT := KolikoPTT +  sqlImpulziKOL_PLACANO.AsFloat + sqlImpulziKOL_ODPRTO.AsFloat;
    VredPTT   := VredPTT   +  sqlImpulziVRED_PLACANO.AsFloat + sqlImpulziVRED_ODPRTO.AsFloat;

    KolikoPTT_OK := KolikoPTT_OK +  sqlImpulziKOL_PLACANO.AsFloat;
    VredPTT_OK   := VredPTT_OK   +  sqlImpulziVRED_PLACANO.AsFloat;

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

procedure TfrmSintImpulzi.EditTelefonOdExit(Sender: TObject);
begin
  try
    TelefonOd := StrToInt(EditTelefonOd.Text);

    {PostaviPregled(Self);}
  except
    ActiveControl := EditTelefonOd;
  end;
end;

procedure TfrmSintImpulzi.EditTelefonDoExit(Sender: TObject);
begin
  try
    TelefonDo := StrToInt(EditTelefonDo.Text);

    {PostaviPregled(Self);}
  except
    ActiveControl := EditTelefonDo;
  end;
end;

procedure TfrmSintImpulzi.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ActiveControl = grdImpulzi then
    Exit;

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmSintImpulzi.sqlImpulziCalcFields(DataSet: TDataSet);
begin
  if sqlImpulziKOL_PLACANO.AsFloat + sqlImpulziKOL_ODPRTO.AsFloat <> 0 then
    sqlImpulzi['Cena'] := (sqlImpulziVRED_PLACANO.AsFloat + sqlImpulziVRED_ODPRTO.AsFloat) /
                          (sqlImpulziKOL_PLACANO.AsFloat + sqlImpulziKOL_ODPRTO.AsFloat)
  else
    sqlImpulzi['Cena'] := 0;

  sqlImpulziKOL_SKUP.AsFloat := sqlImpulziKOL_PLACANO.AsFloat + sqlImpulziKOL_ODPRTO.AsFloat;
  sqlImpulziVRED_SKUP.AsFloat := sqlImpulziVRED_PLACANO.AsFloat + sqlImpulziVRED_ODPRTO.AsFloat;
end;

procedure TfrmSintImpulzi.btnTiskajClick(Sender: TObject);
begin
  TiskajSintImpulze;
end;

procedure TfrmSintImpulzi.grdImpulziEnter(Sender: TObject);
begin
  PostaviPregled(Self);
end;

end.
