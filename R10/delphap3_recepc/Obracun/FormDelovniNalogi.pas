unit FormDelovniNalogi;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, ComCtrls, StdCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid,
  Mask, ExtCtrls, Wwdatsrc, wwdbdatetimepicker, MipsComp, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmDelovniNalogi = class(TForm)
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
    sqlIntRSTORITEV: TStringField;
    sqlIntRZNESEK: TFloatField;
    sqlIntRPOPUST: TFloatField;
    Label3: TLabel;
    cb_R: TCheckBox;
    cb_L: TCheckBox;
    cb_SN: TCheckBox;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    SkupniZnesek: TMaskEdit;
    SkupniZnesekN: TMaskEdit;
    SkupniPopust: TMaskEdit;
    edL: TEdit;
    NazivL: TEdit;
    edSN: TEdit;
    NazivSN: TEdit;
    edR: TEdit;
    NazivR: TEdit;
    sqlIntRPART_ID: TFloatField;
    sqlIntRPARTNER: TStringField;
    sqlIntRDN_ID: TStringField;
    sqlIntRDELOVNI_NALOG: TStringField;
    sqlIntRZNESEK_N: TFloatField;
    sqlIntRKOLICINA: TFloatField;
    sqlIntRCena: TFloatField;
    cb_R_D: TCheckBox;
    sqlIntRTIP_PLACILO_ID: TFloatField;
    sqlIntRRac_dob: TStringField;
    BitBtn1: TBitBtn;
    sqlIntRPOPUST_N: TFloatField;
    sqlIntRZNESEK_NN: TFloatField;
    Panel4: TPanel;
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure wwDBGrid1Enter(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure edLKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edSNKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cb_LClick(Sender: TObject);
    procedure cb_SNClick(Sender: TObject);
    procedure edRKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cb_RClick(Sender: TObject);
    procedure sqlIntRCalcFields(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    SifL,SifSN,SifR,ZapR : LongInt;
    procedure PostaviPregled;
  public
    { Public declarations }
    IzbraniObrat : Integer;
    OdObrata,DoObrata : LongInt;
    procedure ObdelajPregledDN;
  end;

var
  frmDelovniNalogi: TfrmDelovniNalogi;

implementation

uses
  DataObracun, Global_params, UnitKonvertSQL, StrFunc, FormQR_DelovniNalog, 
  DataSQL, AppGlob, UnitListeREC, AsciiStandard, OdjavaGlob;

{$R *.DFM}

procedure TfrmDelovniNalogi.ObdelajPregledDN;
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


    SkupniZnesek.Text := FormatFloat('###,###,##0.00',0);
    SkupniPopust.Text := FormatFloat('###,###,##0.00',0);
    SkupniZnesekN.Text := FormatFloat('###,###,##0.00',0);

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

procedure TfrmDelovniNalogi.PostaviPregled;
var
  Stavek : string;
  DatUraOd, DatUraDo : TDateTime;

  procedure DolociZnesekSkupaj;
  var
    Z, P, ZN : Double;
  begin
    with dmObracun do begin
      Z := 0;
      P := 0;
      ZN := 0;
      sqlIntR.First;
      sqlIntR.DisableControls;

      while not sqlIntR.Eof do begin

        Z  := Z  + sqlIntRZNESEK.AsFloat;
        P  := P  + sqlIntRPOPUST.AsFloat;
        ZN := ZN + sqlIntRZNESEK_N.AsFloat;

        sqlIntR.Next;
      end;

      SkupniZnesek.Text := FormatFloat('###,###,##0.00',Z);
      SkupniPopust.Text := FormatFloat('###,###,##0.00',P);
      SkupniZnesekN.Text := FormatFloat('###,###,##0.00',ZN);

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

    if not DolociDatumUroObracuna(1, DatumOd, DatUraOd) then
      DatUraOd := DatumOd + EncodeTime(5, 0, 0, 0);

    if not DolociDatumUroObracuna(2, DatumDo, DatUraDo) then
      DatUraDo := DatumDo + EncodeTime(5, 0, 0, 0);


    Stavek := 'select ';

    if cb_L.Checked then
      Stavek := Stavek + 'PART_ID, PARTNER, '
    else
      Stavek := Stavek + '0.0 PART_ID, ' +''''+ RPad('P',80)+''''+ ' as PARTNER, ';

    if cb_SN.Checked then
      Stavek := Stavek + 'DN_ID, DELOVNI_NALOG, '
    else
      Stavek := Stavek + ''''+ RPad('DN',15)+''''+ ' as  DN_ID, ' +''''+ RPad('DN',50)+''''+ ' as DELOVNI_NALOG, ';

    if cb_R_D.Checked then
      Stavek := Stavek + 'TIP_PLACILO_ID, '
    else
      Stavek := Stavek + '-1.0 TIP_PLACILO_ID, ';

    if cb_R.Checked then begin
      if MsSql then
        Stavek := Stavek + 'SubStr(DOKUMENT_ID+''-''+CONVERT(VARCHAR(40),RACUN_ID),1,20) as DOKUMENT_ID, '
      else
        Stavek := Stavek + 'SubStr(DOKUMENT_ID||''-''||RACUN_ID,1,20) as DOKUMENT_ID, '
    end
    else
      Stavek := Stavek + ''''+ RPad('R',20)+''''+ ' as DOKUMENT_ID, ';


    Stavek := Stavek +
              ' STORITEV, sum(KOLICINA) AS KOLICINA, sum(ZNESEK) AS ZNESEK, sum(POPUST) as POPUST, sum(ZNESEK) - sum(POPUST) AS ZNESEK_N, '+
              ' sum(POPUST_N) as POPUST_N, sum(ZNESEK_N) - sum(POPUST_N) as ZNESEK_NN '+
              'from ( '+
              sqlOsnova.SQL.Text;

    if cb_L.Checked and (SifL<>0) then
      Stavek := Stavek + ' AND RACUNI_PLACILA.PARTNER_ID = '+IntToStr(SifL);

    if cb_SN.Checked and (SifSN<>0) then
      Stavek := Stavek + ' AND RACUNI_PLACILA.STAT_NALOG = '+IntToStr(SifSN);

    if cb_R.Checked and (SifR<>0) then
      Stavek := Stavek + ' AND RACUNI_PLACILA.RACUN_ID = '+IntToStr(SifR) +
                         ' AND RACUNI_PLACILA.RACUN_ZAP = '+IntToStr(ZapR);



    Stavek := Stavek + ') DN group by ';

    if cb_L.Checked then
      Stavek := Stavek + 'PART_ID, PARTNER, ';

    if cb_SN.Checked then
      Stavek := Stavek + 'DN_ID, DELOVNI_NALOG, ';

    if cb_R_D.Checked then
      Stavek := Stavek + 'TIP_PLACILO_ID, ';

    if cb_R.Checked then
      Stavek := Stavek + 'DOKUMENT_ID,RACUN_ID, ';

    Stavek := Stavek +  'VRSTA_STORITVE, STORITEV_ID, STORITEV ';


    Stavek := Stavek +  'order by ';

    if cb_R_D.Checked then
      Stavek := Stavek + 'TIP_PLACILO_ID, ';

    if cb_L.Checked then
      Stavek := Stavek + 'PART_ID, ';

    if cb_SN.Checked then
      Stavek := Stavek + 'DN_ID, ';

    if cb_R.Checked then
      Stavek := Stavek + 'DOKUMENT_ID, ';

    Stavek := Stavek +  'VRSTA_STORITVE, STORITEV_ID';


    sqlIntR.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);

    sqlIntR.ParamByName('ObratOd').AsInteger := OdObrata;
    sqlIntR.ParamByName('ObratDo').AsInteger := DoObrata;
    sqlIntR.ParamByName('DatOd').AsDateTime := DatUraOd;
    sqlIntR.ParamByName('DatDo').AsDateTime:= DatUraDo;
    sqlIntR.ParamByName('VsaPlac').AsInteger := Ord(DelovniNalogVsaPlacila_prm);
    sqlIntR.Prepare;
    sqlIntR.Open;

    sqlIntRRac_dob.Visible := cb_R_D.Checked;
    sqlIntRDOKUMENT_ID.Visible := cb_R.Checked;
    sqlIntRPART_ID.Visible := cb_L.Checked;
    sqlIntRPARTNER.Visible := cb_L.Checked;
    sqlIntRDN_ID.Visible := cb_SN.Checked;
    sqlIntRDELOVNI_NALOG.Visible := cb_SN.Checked;

    DolociZnesekSkupaj;;
  end;
end;


procedure TfrmDelovniNalogi.edDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := edDatumOd.Date;

    if DatumDo < DatumOd then begin
      DatumDo := DatumOd;
      edDatumDo.date := DatumDo;
    end;

  end;
end;

procedure TfrmDelovniNalogi.edDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := edDatumDo.Date;
  end;
end;

procedure TfrmDelovniNalogi.wwDBGrid1Enter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmDelovniNalogi.cbObratChange(Sender: TObject);
begin
  try
    with dmObracun do begin
      IzbraniObrat := dmObracun.SifraObrataIzPozicije(cbObrat.ItemIndex);

      PostaviPregled;

    end;
  except
  end;
end;

procedure TfrmDelovniNalogi.cbVsiObratiClick(Sender: TObject);
begin
  ActiveControl := wwDBGrid1;
end;

procedure TfrmDelovniNalogi.btnTiskajClick(Sender: TObject);
begin
  try
    if frmQR_DerlovniNalog = nil then begin
      frmQR_DerlovniNalog:=TfrmQR_DerlovniNalog.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQR_DerlovniNalog');
      Prevedi_formo(19, frmQR_DerlovniNalog);
    end;

    frmQR_DerlovniNalog.TiskajDelovniNalog;

  finally
    frmQR_DerlovniNalog.Free;
    frmQR_DerlovniNalog:=Nil;
  end;
end;

procedure TfrmDelovniNalogi.edLKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(Sif,Naz) then begin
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

procedure TfrmDelovniNalogi.edSNKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif, P_id1,P_id2 : LongInt;
  Naz : string;
begin
  if SifL<>0 then
    P_id1 := SifL
  else
    P_id1 := 0;

  case Key of
    VK_F2     : if ListaDelovniNalog(0,P_id1, 0,0, Sif,P_id2,Naz) then begin
                  SifSN := Sif;
                  edSN.Text := IntToStr(Sif);
                  NazivSN.Text := Naz;

                  if (SifL<>0) AND (SifL<>P_id2) then
                    SifL := P_id2;
                end;
    VK_BACK   : begin
                  SifSN := 0;
                  edSN.Text := '';
                  NazivSN.Text := '';
                end;
  end;
end;

procedure TfrmDelovniNalogi.edRKeyDown(Sender: TObject; var Key: Word;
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
    VK_F2     : if Lista_Racunov(Obrat, 2, Date, Sif,Zap, H_P) then begin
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

procedure TfrmDelovniNalogi.cb_LClick(Sender: TObject);
begin
  edL.Visible := cb_L.Checked;
  NazivL.Visible := cb_L.Checked;
end;

procedure TfrmDelovniNalogi.cb_SNClick(Sender: TObject);
begin
  edSN.Visible := cb_SN.Checked;
  NazivSN.Visible := cb_SN.Checked;
end;

procedure TfrmDelovniNalogi.cb_RClick(Sender: TObject);
begin
  edR.Visible := cb_R.Checked;
  NazivR.Visible := cb_R.Checked;
end;

procedure TfrmDelovniNalogi.sqlIntRCalcFields(DataSet: TDataSet);
begin
  if sqlIntRKOLICINA.AsFloat <> 0 then
    sqlIntRCena.AsFloat := sqlIntRZNESEK.AsFloat / sqlIntRKOLICINA.AsFloat
  else
    sqlIntRCena.AsFloat := 0;

  if sqlIntRTIP_PLACILO_ID.AsInteger = 0 then
    sqlIntR['Rac_dob'] := AnsiLowerCase(Racun_str)
  else if sqlIntRTIP_PLACILO_ID.AsInteger = 1 then
    sqlIntR['Rac_dob'] := AnsiLowerCase(Dobavnica_str);
end;

procedure TfrmDelovniNalogi.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try
    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'OBRACUN_DELOVNI_NALOG', ImeDat) then begin
        SaveToAscii(sqlIntR,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlIntR,PotGosti_prm+'OBRACUN_DELOVNI_NALOG.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
