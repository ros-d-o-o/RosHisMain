unit FormInternaReal;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, ComCtrls, StdCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid,
  Mask, ExtCtrls, Wwdatsrc, wwdbdatetimepicker, MipsComp, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmInternaReal = class(TForm)
    pnlGlava: TPanel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    wwDBGrid1: TwwDBGrid;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    StatusBar1: TStatusBar;
    dsIntR: TwwDataSource;
    sqlIntR: TFDQuery;
    sqlOsnova: TFDQuery;
    cbObrat: TComboBox;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    cbVsiObrati: TCheckBox;
    sqlIntRDOKUMENT_ID: TStringField;
    sqlIntRSTROSKOVNO_MESTO: TStringField;
    sqlIntRVRSTA_STROSKA: TStringField;
    sqlIntRLIKVIDATOR: TStringField;
    sqlIntRSTATISTICNI_NALOG: TStringField;
    sqlIntRSTORITEV: TStringField;
    sqlIntRZNESEK: TFloatField;
    sqlIntRPOPUST: TFloatField;
    Label3: TLabel;
    cb_R: TCheckBox;
    cb_SM: TCheckBox;
    cb_L: TCheckBox;
    cb_SN: TCheckBox;
    cb_VS: TCheckBox;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    SkupniZnesek: TMaskEdit;
    SkupniPopust: TMaskEdit;
    SkupniZnesek_F: TMaskEdit;
    sqlIntRZnesek_faktor: TFloatField;
    Label6: TLabel;
    edFaktor: TEdit;
    sqlIntRSTR_MESTO_ID: TFloatField;
    sqlIntRVS_ID: TFloatField;
    sqlIntRLIK_ID: TFloatField;
    sqlIntRSN_ID: TFloatField;
    edSM: TEdit;
    NazivSM: TEdit;
    edVS: TEdit;
    NazivVS: TEdit;
    edL: TEdit;
    NazivL: TEdit;
    edSN: TEdit;
    NazivSN: TEdit;
    edR: TEdit;
    NazivR: TEdit;
    sqlIntRKRITERIJ_NAZIV: TStringField;
    sqlIntRKONTO_ID: TStringField;
    sqlIntRSTR_MESTO: TFloatField;
    sqlOsn_PS: TFDQuery;
    Label9: TLabel;
    rgOblika: TRadioGroup;
    sqlOsnova_Bally: TFDQuery;
    Panel4: TPanel;
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure wwDBGrid1Enter(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure sqlIntRCalcFields(DataSet: TDataSet);
    procedure btnTiskajClick(Sender: TObject);
    procedure edSMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edVSKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edLKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edSNKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cb_SMClick(Sender: TObject);
    procedure cb_VSClick(Sender: TObject);
    procedure cb_LClick(Sender: TObject);
    procedure cb_SNClick(Sender: TObject);
    procedure edRKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cb_RClick(Sender: TObject);
  private
    { Private declarations }
    SifSM,SifVS,SifL,SifSN,SifR,ZapR : LongInt;
    procedure PostaviPregled;
  public
    { Public declarations }
    IzbraniObrat : Integer;
    OdObrata,DoObrata : LongInt;
    procedure ObdelajPregledIntReal;
  end;

var
  frmInternaReal: TfrmInternaReal;

implementation

uses
  DataObracun, Global_params, UnitKonvertSQL, StrFunc, FormQR_InternaReal, 
  DataSQL, AppGlob, UnitListeREC;

{$R *.DFM}

procedure TfrmInternaReal.ObdelajPregledIntReal;
var
  D : TDateTime;
begin
  with dmObracun do begin

    with cbObrat do begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
      IzbraniObrat := TekociObrat;
    end;

    cbObrat.Enabled := VecObratov_prm;
    if not cbObrat.Enabled then
      cbObrat.Style := csSimple;

    cbVsiObrati.Visible := VecObratov_prm;

    D := Date;
    DatumOd := Int(D);
    DatumDo := Int(D);
    edDatumOd.date := DatumOd;
    edDatumDo.date := DatumDo;

    ActiveControl := edDatumOd;

    edFaktor.Text := '0';
    SkupniZnesek.Text := FormatFloat('###,###,##0.00',0);
    SkupniZnesek_F.Text := FormatFloat('###,###,##0.00',0);
    SkupniPopust.Text := FormatFloat('###,###,##0.00',0);

    SifSM := 0;
    edSM.Text := '';
    NazivSM.Text := '';

    SifVS := 0;
    edVS.Text := '';
    NazivVS.Text := '';

    SifL := 0;
    edL.Text := '';
    NazivL.Text := '';

    SifSN := 0;
    edSN.Text := '';
    NazivSN.Text := '';

    SifR := 0;
    ZapR := 0;
    edR.Text := '';
    NazivR.Text := '';

    PostaviPregled;

    ShowModal;

    sqlIntR.Close;

  end;
end;

procedure TfrmInternaReal.PostaviPregled;
var
  Stavek : string;
  DatUraOd, DatUraDo : TDateTime;

  procedure DolociZnesekSkupaj;
  var
    Z, ZF, P : Double;
  begin
    with dmObracun do begin
      Z := 0;
      ZF := 0;
      P := 0;
      sqlIntR.First;
      sqlIntR.DisableControls;

      while not sqlIntR.Eof do begin

        Z  := Z  + sqlIntRZNESEK.AsFloat;
        ZF := ZF + sqlIntRZnesek_faktor.AsFloat;
        P  := P  + sqlIntRPOPUST.AsFloat;

        sqlIntR.Next;
      end;

      SkupniZnesek.Text := FormatFloat('###,###,##0.00',Z);
      SkupniZnesek_F.Text := FormatFloat('###,###,##0.00',ZF);
      SkupniPopust.Text := FormatFloat('###,###,##0.00',P);

      sqlIntR.First;
      sqlIntR.EnableControls;
    end;
  end;

  function DolociDatumUroObracuna(ID : byte; Datum : TDateTime; var DanUra : TDateTime) : boolean;
  begin
    Result := false;
    with dmObracun do begin
      dmSQL.Query('select DATUM_URA_OD, DATUM_URA_DO, DATUM from OBRACUN'+
                  ' where OBRAT_ID='+IntToStr(IzbraniObrat)+
                    ' and DATUM='+FormatSQLDate(Datum), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('DATUM').AsDateTime=Datum) then begin
        Result := true;
        if ID=1 then
          DanUra := dmSQL.SQL.FieldByName('DATUM_URA_OD').AsDateTime
        else
          DanUra := dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime;
      end;
    end;
  end;


begin
  with dmObracun do begin
    sqlIntR.Close;

    if cbVsiObrati.Checked then begin
      OdObrata := Integer(SeznamObratov.Objects[0]);
      DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
    end
    else begin
      OdObrata := IzbraniObrat;
      DoObrata := IzbraniObrat;
    end;

    if Bally_prm OR (rgOblika.ItemIndex = 1) then begin
      DatUraOd := DatumOd;
      DatUraDo := DatumDo;
    end
    else begin
      if not DolociDatumUroObracuna(1, DatumOd, DatUraOd) then
        DatUraOd := DatumOd + EncodeTime(5, 0, 0, 0);

      if not DolociDatumUroObracuna(2, DatumDo, DatUraDo) then
        DatUraDo := DatumDo + EncodeTime(5, 0, 0, 0);
    end;

{    Stavek := 'select STROSKOVNO_MESTO, VRSTA_STROSKA, STORITEV, sum(ZNESEK) AS ZNESEK, sum(POPUST) as POPUST '+
              'from ( '+
              sqlOsnova.SQL.Text +
              ') '+
              'group by STR_MESTO,STROSKOVNO_MESTO, VRSTA_STROSKA, VRSTA_STORITVE, STORITEV_ID, STORITEV '+
              'order by STR_MESTO, VRSTA_STROSKA, VRSTA_STORITVE, STORITEV_ID';
 }

    Stavek := 'select ';

    if cb_SM.Checked then
      Stavek := Stavek + 'STR_MESTO_ID, STROSKOVNO_MESTO, '
    else
      Stavek := Stavek + '0.0 STR_MESTO_ID, ' +''''+ RPad('SM',30)+''''+ ' as STROSKOVNO_MESTO, ';

    if cb_VS.Checked then
      Stavek := Stavek + 'VS_ID, VRSTA_STROSKA, '
    else
      Stavek := Stavek + '0.0 VS_ID, ' +''''+ RPad('VS',30)+''''+ ' as VRSTA_STROSKA, ';

    if cb_L.Checked then
      Stavek := Stavek + 'LIK_ID, LIKVIDATOR, '
    else
      Stavek := Stavek + '0.0 LIK_ID, ' +''''+ RPad('L',50)+''''+ ' as LIKVIDATOR, ';

    if cb_SN.Checked then
      Stavek := Stavek + 'SN_ID, STATISTICNI_NALOG, '
    else
      Stavek := Stavek + '0.0 SN_ID, ' +''''+ RPad('SN',50)+''''+ ' as STATISTICNI_NALOG, ';

    if cb_R.Checked then
      Stavek := Stavek + 'DOKUMENT_ID, '
    else
      Stavek := Stavek + ''''+ RPad('R',20)+''''+ ' as DOKUMENT_ID, ';

    if rgOblika.ItemIndex = 0 then
      Stavek := Stavek + 'STORITEV, '
    else
      Stavek := Stavek + ''''+ RPad('S',30)+''''+ ' as STORITEV, ';

    Stavek := Stavek +
              ' KRITERIJ_NAZIV, STR_MESTO, KONTO_ID, Round(sum(ZNESEK),2) AS ZNESEK, Round(sum(POPUST),2) as POPUST '+
              'from ( ';
              {sqlOsnova.SQL.Text;}

    if Bally_prm then begin
      Stavek := Stavek + sqlOsnova_Bally.SQL.Text;
      Stavek := Stavek + ' and PLACILO.METODA in (8,11,12)';
    end
    else if rgOblika.ItemIndex = 1 then begin
      Stavek := Stavek + sqlOsn_PS.SQL.Text;
      Stavek := Stavek + ' and PLACILO.METODA in (8,11,12)';
//      Stavek := Stavek + ' and PLACANE_STOR.GOT_NEGOT in ('+IntToStr(PlaciloIntV_prm)+',80)';
    end
    else begin
      Stavek := Stavek + sqlOsnova.SQL.Text;
      Stavek := Stavek + ' and PLACILO.METODA in (8,11,12)';
//      Stavek := Stavek + ' and RACUNI_PLACILA.TIP_PLACILO_ID in ('+IntToStr(PlaciloIntV_prm)+',80)';
    end;

    if Bally_prm then begin
      if cb_SM.Checked and (SifSM<>0) then
        Stavek := Stavek + ' AND PLACANE_STOR.STR_MESTO = '+IntToStr(SifSM);

      if cb_VS.Checked and (SifVS<>0) then
        Stavek := Stavek + ' AND PLACANE_STOR.VRSTA_REKLAME = '+IntToStr(SifVS);

      if cb_L.Checked and (SifL<>0) then
        Stavek := Stavek + ' AND PLACANE_STOR.LIKVIDATOR = '+IntToStr(SifL);

      if cb_SN.Checked and (SifSN<>0) then
        Stavek := Stavek + ' AND PLACANE_STOR.STAT_NALOG = '+IntToStr(SifSN);

      if cb_R.Checked and (SifR<>0) then
        Stavek := Stavek + ' AND PLACANE_STOR.RACUN_ID = '+IntToStr(SifR) +
                           ' AND PLACANE_STOR.RACUN_ZAP = '+IntToStr(ZapR);
    end
    else begin
      if cb_SM.Checked and (SifSM<>0) then
        Stavek := Stavek + ' AND RACUNI_PLACILA.STR_MESTO = '+IntToStr(SifSM);

      if cb_VS.Checked and (SifVS<>0) then
        Stavek := Stavek + ' AND RACUNI_PLACILA.VRSTA_REKLAME = '+IntToStr(SifVS);

      if cb_L.Checked and (SifL<>0) then
        Stavek := Stavek + ' AND RACUNI_PLACILA.LIKVIDATOR = '+IntToStr(SifL);

      if cb_SN.Checked and (SifSN<>0) then
        Stavek := Stavek + ' AND RACUNI_PLACILA.STAT_NALOG = '+IntToStr(SifSN);

      if cb_R.Checked and (SifR<>0) then
        Stavek := Stavek + ' AND RACUNI_PLACILA.RACUN_ID = '+IntToStr(SifR) +
                           ' AND RACUNI_PLACILA.RACUN_ZAP = '+IntToStr(ZapR);
    end;



    Stavek := Stavek + ') group by ';

    if cb_SM.Checked then
      Stavek := Stavek + 'STR_MESTO_ID, STROSKOVNO_MESTO, ';

    if cb_VS.Checked then
      Stavek := Stavek + 'VS_ID, VRSTA_STROSKA, ';

    if cb_L.Checked then
      Stavek := Stavek + 'LIK_ID, LIKVIDATOR, ';

    if cb_SN.Checked then
      Stavek := Stavek + 'SN_ID, STATISTICNI_NALOG, ';

    if cb_R.Checked then
      Stavek := Stavek + 'DOKUMENT_ID, ';

    if rgOblika.ItemIndex = 0 then
      Stavek := Stavek + 'VRSTA_STORITVE, STORITEV_ID, STORITEV, ';

    Stavek := Stavek +  'KRITERIJ_ID, KRITERIJ_NAZIV, STR_MESTO, KONTO_ID ';


    Stavek := Stavek +  'order by ';

    if cb_SM.Checked then
      Stavek := Stavek + 'STR_MESTO_ID, ';

    if cb_VS.Checked then
      Stavek := Stavek + 'VS_ID, ';

    if cb_L.Checked then
      Stavek := Stavek + 'LIK_ID, ';

    if cb_SN.Checked then
      Stavek := Stavek + 'SN_ID, ';

    if cb_R.Checked then
      Stavek := Stavek + 'DOKUMENT_ID, ';

    if rgOblika.ItemIndex = 0 then
      Stavek := Stavek +  'VRSTA_STORITVE, STORITEV_ID'
    else
      Stavek := Stavek +  'KRITERIJ_ID';


{    Stavek := 'select DOKUMENT_ID, STROSKOVNO_MESTO, VRSTA_STROSKA, LIKVIDATOR, STATISTICNI_NALOG, STORITEV, sum(ZNESEK) AS ZNESEK, sum(POPUST) as POPUST '+
              'from ( '+
              sqlOsnova.SQL.Text +
              ') '+
              'group by DOKUMENT_ID, STR_MESTO, STROSKOVNO_MESTO, VRSTA_STROSKA, LIK_ID, LIKVIDATOR, '+
                       'SN_ID, STATISTICNI_NALOG, VRSTA_STORITVE, STORITEV_ID, STORITEV '+
              'order by DOKUMENT_ID, STR_MESTO, VRSTA_STROSKA, LIK_ID, SN_ID, VRSTA_STORITVE, STORITEV_ID';
 }

    sqlIntR.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);

//    sqlIntR.ParamByName('TipPlac').AsIneger := PlaciloIntV_prm;
    sqlIntR.ParamByName('ObratOd').AsInteger := OdObrata;
    sqlIntR.ParamByName('ObratDo').AsInteger := DoObrata;
    sqlIntR.ParamByName('DatOd').AsDateTime := DatUraOd;
    sqlIntR.ParamByName('DatDo').AsDateTime:= DatUraDo;
    sqlIntR.Prepare;
    sqlIntR.Open;

    sqlIntRDOKUMENT_ID.Visible := cb_R.Checked;
    sqlIntRSTR_MESTO_ID.Visible := cb_SM.Checked;
    sqlIntRSTROSKOVNO_MESTO.Visible := cb_SM.Checked;
    sqlIntRVS_ID.Visible := cb_VS.Checked;
    sqlIntRVRSTA_STROSKA.Visible := cb_VS.Checked;
    sqlIntRLIK_ID.Visible := cb_L.Checked;
    sqlIntRLIKVIDATOR.Visible := cb_L.Checked;
    sqlIntRSN_ID.Visible := cb_SN.Checked;
    sqlIntRSTATISTICNI_NALOG.Visible := cb_SN.Checked;
    sqlIntRSTORITEV.Visible := rgOblika.ItemIndex = 0;

    DolociZnesekSkupaj;
  end;
end;


procedure TfrmInternaReal.edDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := edDatumOd.Date;

    if DatumDo < DatumOd then begin
      DatumDo := DatumOd;
      edDatumDo.date := DatumDo;
    end;

  end;
end;

procedure TfrmInternaReal.edDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := edDatumDo.Date;
  end;
end;

procedure TfrmInternaReal.wwDBGrid1Enter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmInternaReal.cbObratChange(Sender: TObject);
begin
  try
    with dmObracun do begin
      IzbraniObrat := dmObracun.SifraObrataIzPozicije(cbObrat.ItemIndex);

      PostaviPregled;

    end;
  except
  end;
end;

procedure TfrmInternaReal.cbVsiObratiClick(Sender: TObject);
begin
  ActiveControl := wwDBGrid1;
end;

procedure TfrmInternaReal.sqlIntRCalcFields(DataSet: TDataSet);
var
  Faktor : Double;
begin
  Faktor := 0;
  try
    Faktor := StrToFloat(edFaktor.Text);
  except
  end;

  sqlIntRZnesek_faktor.AsFloat := sqlIntRZNESEK.AsFloat * Faktor / 100;
end;

procedure TfrmInternaReal.btnTiskajClick(Sender: TObject);
begin
  try
    if frmQR_InternaReal = nil then begin
      frmQR_InternaReal:=TfrmQR_InternaReal.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQR_InternaReal');
      Prevedi_formo(19, frmQR_InternaReal);
    end;

    frmQR_InternaReal.TiskajInternaReal;

  finally
    frmQR_InternaReal.Free;
    frmQR_InternaReal:=Nil;
  end;
end;

procedure TfrmInternaReal.edSMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaSTR_MEST_all(Sif,Naz) then begin
                  SifSM := Sif;
                  edSM.Text := IntToStr(Sif);
                  NazivSM.Text := Naz;
                end;
    VK_BACK   : begin
                  SifSM := 0;
                  edSM.Text := '';
                  NazivSM.Text := '';
                end;
  end;
end;

procedure TfrmInternaReal.edVSKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaVrstaReklame(Sif,Naz) then begin
                  SifVS := Sif;
                  edVS.Text := IntToStr(Sif);
                  NazivVS.Text := Naz;
                end;
    VK_BACK   : begin
                  SifVS := 0;
                  edVS.Text := '';
                  NazivVS.Text := '';
                end;
  end;
end;

procedure TfrmInternaReal.edLKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaOsebja(ID_Nosilec_prm, Sif,Naz) then begin
                  SifL := Sif;
                  edL.Text := IntToStr(Sif);
                  NazivL.Text := Naz;
                end;
    VK_BACK   : begin
                  SifL := 0;
                  edL.Text := '';
                  NazivL.Text := '';
                end;
  end;
end;

procedure TfrmInternaReal.edSNKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaStatisticniNalog(Sif,Naz) then begin
                  SifSN := Sif;
                  edSN.Text := IntToStr(Sif);
                  NazivSN.Text := Naz;
                end;
    VK_BACK   : begin
                  SifSN := 0;
                  edSN.Text := '';
                  NazivSN.Text := '';
                end;
  end;
end;

procedure TfrmInternaReal.edRKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Obrat,Sif,Zap,H_P : LongInt;
  Naz : string;
begin
  if cbVsiObrati.Checked then
    Obrat := 0
  else
    Obrat := IzbraniObrat;
    
  case Key of
    VK_F2     : if Lista_RacunovPlacilo(Obrat,PlaciloIntV_prm, Sif,Zap, Naz) then begin
                  SifR := Sif;
                  ZapR := Zap;
                  edR.Text := IntToStr(Sif);
                  NazivR.Text := Naz;
                end;
    VK_BACK   : begin
                  SifR := 0;
                  ZapR := 0;
                  edR.Text := '';
                  NazivR.Text := '';
                end;
  end;
end;

procedure TfrmInternaReal.cb_SMClick(Sender: TObject);
begin
  edSM.Visible := cb_SM.Checked;
  NazivSM.Visible := cb_SM.Checked;
end;

procedure TfrmInternaReal.cb_VSClick(Sender: TObject);
begin
  edVS.Visible := cb_VS.Checked;
  NazivVS.Visible := cb_VS.Checked;
end;

procedure TfrmInternaReal.cb_LClick(Sender: TObject);
begin
  edL.Visible := cb_L.Checked;
  NazivL.Visible := cb_L.Checked;
end;

procedure TfrmInternaReal.cb_SNClick(Sender: TObject);
begin
  edSN.Visible := cb_SN.Checked;
  NazivSN.Visible := cb_SN.Checked;
end;

procedure TfrmInternaReal.cb_RClick(Sender: TObject);
begin
  edR.Visible := cb_R.Checked;
  NazivR.Visible := cb_R.Checked;
end;

end.
