unit FormPromet_gosti;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, MipsComp, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, 
  ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPrometGosti = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    grdPromet: TDBGrid;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    EditObrat: TEdit;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    dsPromGost: TDataSource;
    sqlPromGost: TFDQuery;
    pnlGlava: TPanel;
    sqlPromGostNAZIV_GOSTA: TStringField;
    sqlPromGostNAZIV_TIPA: TStringField;
    sqlPromGostNAZIV_PARTNER: TStringField;
    sqlPromGostZNESEK: TFloatField;
    sqlPromGostPOPUST: TFloatField;
    Panel1: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    sqlPromGostNOCITVE: TFloatField;
    SkupniNoci: TEdit;
    sqlPromGostPROMET_H: TFloatField;
    sqlPromGostPROMET_D: TFloatField;
    sqlPromGostPROMET_TT: TFloatField;
    sqlPromGostProcPop: TFloatField;
    sqlPromGostPovpProm: TFloatField;
    Label3: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label8: TLabel;
    sql_osn: TFDQuery;
    sqlPromGostNetoNocitve: TFloatField;
    SkupniZnesek: TMaskEdit;
    Label9: TLabel;
    rgOblika: TRadioGroup;
    cbVsiObrati: TCheckBox;
    sqlPromGostPRIJAVA_ID: TFloatField;
    sqlPromGostHotel: TStringField;
    sqlPromGostSoba: TIntegerField;
    sqlPromGostDatumOd: TDateField;
    sqlPromGostDatumDo: TDateField;
    sqlPromGostPROMET_Z: TFloatField;
    sql_osnMS: TFDQuery;
    Label10: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    Label11: TLabel;
    sqlPromGostN_PROM_H: TFloatField;
    BitBtn1: TBitBtn;
    sql_HIT: TFDQuery;
    sqlPromGostRACUN_ID: TFloatField;
    sqlPromGostOBRAT_ID: TFloatField;
    sqlPromGostREZ_ID: TFloatField;
    sqlPromGostDOL_ID: TFloatField;
    sqlPromGostPRIHOD: TDateTimeField;
    sqlPromGostODHOD: TDateTimeField;
    sqlPromGostPROSTOR_ID: TFloatField;
    sqlPromGostGOSTOV: TFloatField;
    sqlPromGostSOB: TFloatField;
    sqlPromGostOBRAT: TStringField;
    sqlPromGostNAZIV_PLACNIK: TStringField;
    sql_HIT_old: TFDQuery;
    sqlGosti_stor: TFDQuery;
    BitBtn2: TBitBtn;
    sqlPromGostHOTEL_PROST: TFloatField;
    sqlGosti_old: TFDQuery;
    Label6: TLabel;
    edPog: TEdit;
    Label12: TLabel;
    sqlPromGostDRZAVA: TStringField;
    sqlPromGostDATUM_RACUNA: TDateTimeField;
    Label13: TLabel;
    edPlac: TEdit;
    NazivPlac: TEdit;
    Label15: TLabel;
    cbPromRacuni: TCheckBox;
    rgPromRacuni: TRadioGroup;
    Label16: TLabel;
    sqlGosti_stor_osn: TFDQuery;
    Panel4: TPanel;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdPrometEnter(Sender: TObject);
    procedure grdPrometKeyPress(Sender: TObject; var Key: Char);
    procedure sqlPromGostCalcFields(DataSet: TDataSet);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure grdPrometTitleClick(Column: TColumn);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure edPogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPlacKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    OdGostID : double;
    PogID, OdKreditor, OdPlacnik : LongInt;
    Calc : boolean;
    Pogoj_skup,Pogoj_plac : string;
    procedure NapolniGrid;
    procedure NapolniStavek(Sort : integer);
    procedure PostaviPregled;
  public
    { Public declarations }
    OdObrat,DoObrat : LongInt;
    procedure ObdelajPrometGosti;
  end;

var
  frmPrometGosti: TfrmPrometGosti;

implementation

uses
  DataObracun, OdjavaGlob, UnitKonvertSQL, Global_params, FormQR_Promet_gosti, 
  UnitListeREC, DataSQL, AppGlob, AsciiStandard, StrFunc, FormStylesRcp;

{$R *.DFM}

procedure TfrmPrometGosti.ObdelajPrometGosti;
begin
  with dmObracun do begin
    edtSearch.Text := '';

    BitBtn2.Visible := Recepcija_prm = 'HIT';

    if VecObratov_prm then begin
      cbVsiObrati.Visible := true;
      {if Recepcija_prm = 'PALACE' then begin}
        cbVsiObrati.Checked := false;
        EditObrat.Text := NazivObrata(TekociObrat);
      {end
      else begin
        cbVsiObrati.Checked := true;
        EditObrat.Text := NazivObrata(OceObrat);
      end;}
    end
    else begin
      cbVsiObrati.Visible := false;
      cbVsiObrati.Checked := false;
      EditObrat.Text := NazivObrata(TekociObrat);
    end;

    DatumOd := Date;
    DatumDo := Date;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    OdGostID := 0;
    edOdKred.Text := '';
    NazivOdKred.Text := '';

    PogID := 0;
    edPog.Text := '';

    OdKreditor := 0;
    edDoKred.Text := '';
    NazivDoKred.Text := '';

    OdPlacnik := 0;
    edPlac.Text := '';
    NazivPlac.Text := '';

    if Recepcija_prm = 'HIT' then
     rgOblika.ItemIndex := 3;

    sqlPromGost.Close;

    SkupniNoci.Text := '0';
    SkupniZnesek.Text := FormatFloat('###,###,##0.00',0);

    ShowModal;

  end;
end;

procedure TfrmPrometGosti.NapolniGrid;
var
  I,K : integer;
begin
  sqlPromGostHotel.Visible := rgOblika.ItemIndex = 2;
  sqlPromGostSoba.Visible := rgOblika.ItemIndex = 2;
  sqlPromGostDatumOd.Visible := rgOblika.ItemIndex = 2;
  sqlPromGostDatumDo.Visible := rgOblika.ItemIndex = 2;

  sqlPromGostRACUN_ID.Visible := rgOblika.ItemIndex = 3;
  sqlPromGostDATUM_RACUNA.Visible := rgOblika.ItemIndex = 3;
  sqlPromGostREZ_ID.Visible := rgOblika.ItemIndex = 3;
  sqlPromGostDOL_ID.Visible := rgOblika.ItemIndex = 3;
  sqlPromGostPRIHOD.Visible := rgOblika.ItemIndex = 3;
  sqlPromGostODHOD.Visible := rgOblika.ItemIndex = 3;
  sqlPromGostPROSTOR_ID.Visible := rgOblika.ItemIndex = 3;
  sqlPromGostGOSTOV.Visible := rgOblika.ItemIndex = 3;
  sqlPromGostSOB.Visible := rgOblika.ItemIndex = 3;
  sqlPromGostOBRAT.Visible := rgOblika.ItemIndex = 3;
  sqlPromGostNAZIV_PLACNIK.Visible := rgOblika.ItemIndex = 3;

  sqlPromGostNAZIV_TIPA.Visible := true;
  if (Recepcija_prm = 'HIT') AND (rgOblika.ItemIndex = 3) then
    sqlPromGostNAZIV_TIPA.Visible := false;


  K := 0;
  grdPromet.Columns.Clear;
  for I:=0 to sqlPromGost.FieldCount-1 do
    if sqlPromGost.Fields[I].Visible then begin
      grdPromet.Columns.Add;
      grdPromet.Columns.Items[K].FieldName := sqlPromGost.Fields[I].FieldName;
      Inc(K);
    end;
end;

procedure TfrmPrometGosti.NapolniStavek(Sort : integer);
var
  Stavek : string;
begin
  with dmObracun do begin
    if rgOblika.ItemIndex = 3 then begin
      sqlPromGost.SQL.Text := sql_HIT.SQL.Text;

      if OdGostID<>0 then
        sqlPromGost.SQL.Text := 'select * from ('+sqlPromGost.SQL.Text +
                                ') where GOST_ID = '+FloatToStr(OdGostID);
//                                ') where NAZIV_GOSTA Like '''+NazivOdKred.Text+'%''';

      case Sort of
        1 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(NOCITVE,0) desc, NAZIV_GOSTA';
        2 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(ZNESEK,0) desc, NAZIV_GOSTA';
        3 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(POPUST,0) desc, NAZIV_GOSTA';
        4 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(PROMET_H,0) desc, NAZIV_GOSTA';
        5 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(PROMET_D,0) desc, NAZIV_GOSTA';
        6 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(PROMET_Z,0) desc, NAZIV_GOSTA';
        7 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by NAZIV_PARTNER,RACUN_ID,GOSTOV desc,NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER,PRIJAVA_ID';
        8 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by NAZIV_PLACNIK,RACUN_ID,GOSTOV desc,NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER,PRIJAVA_ID';
      else  sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by RACUN_ID,GOSTOV desc,NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER,PRIJAVA_ID';
      end;
    end
    else begin
      sqlPromGost.SQL.Text := sql_osn.SQL.Text;

      if rgOblika.ItemIndex = 2 then
        sqlPromGost.SQL.Text := 'select PRIJAVA_ID, '
      else
        sqlPromGost.SQL.Text := 'select 0.0 as PRIJAVA_ID, ';

      if MsSQL then
        sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + sql_osnMS.SQL.Text
      else
        sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + sql_osn.SQL.Text;

      if OdGostID<>0 then
        sqlPromGost.SQL.Text := sqlPromGost.SQL.Text +
                                  ' where GOST_ID = '+FloatToStr(OdGostID);
//                                  ' where NAZIV_GOSTA Like '''+NazivOdKred.Text+'%''';


      if rgOblika.ItemIndex = 2 then
        sqlPromGost.SQL.Text := sqlPromGost.SQL.Text +
                                  ' group by GOST_ID,NAZIV_GOSTA,DRZAVA,NAZIV_TIPA,NAZIV_PARTNER,PRIJAVA_ID '
      else
        sqlPromGost.SQL.Text := sqlPromGost.SQL.Text +
                                  ' group by GOST_ID,NAZIV_GOSTA,DRZAVA,NAZIV_TIPA,NAZIV_PARTNER ';

      if MsSQL then
        case Sort of
          1 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by NOCITVE desc, NAZIV_GOSTA';
          2 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by ZNESEK desc, NAZIV_GOSTA';
          3 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by POPUST desc, NAZIV_GOSTA';
          4 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by PROMET_H desc, NAZIV_GOSTA';
          5 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by PROMET_D desc, NAZIV_GOSTA';
          6 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by PROMET_Z desc, NAZIV_GOSTA';
          7 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by NAZIV_PARTNER,NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER,PRIJAVA_ID';
          8 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by NAZIV_PLACNIK,NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER,PRIJAVA_ID';
        else  sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER,PRIJAVA_ID';
        end
      else
        case Sort of
          1 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(NOCITVE,0) desc, NAZIV_GOSTA';
          2 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(ZNESEK,0) desc, NAZIV_GOSTA';
          3 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(POPUST,0) desc, NAZIV_GOSTA';
          4 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(PROMET_H,0) desc, NAZIV_GOSTA';
          5 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(PROMET_D,0) desc, NAZIV_GOSTA';
          6 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(PROMET_Z,0) desc, NAZIV_GOSTA';
          7 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by NAZIV_PARTNER,NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER,PRIJAVA_ID';
          8 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by NAZIV_PLACNIK,NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER,PRIJAVA_ID';
        else  sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER,PRIJAVA_ID';
        end;
    end;

    if not MsSQL then begin
      Stavek := sqlPromGost.SQL.Text;
      if PogID <> 0 then
        Pogoj_skup := ' and PRIJAVA.POGODBA_ID = '+ IntToStr(PogID)
        //Pogoj_skup := ' and REZERVACIJA.POGODBA_ID = '+ IntToStr(PogID)
      else if OdKreditor<>0 then
        Pogoj_skup := ' and RACUNI.SKUPINA_ID = '+ IntToStr(OdKreditor)
      else if OdPlacnik<>0 then
        Pogoj_skup := ' and RACUNI.PARTNER_ID = '+ IntToStr(OdPlacnik)
      else
        Pogoj_skup := '';

      Stavek := Replace(Stavek, '--Pogoj_POG_SKUP', Pogoj_skup, false);

      //if cbPromRacuni.Checked then
      if rgPromRacuni.ItemIndex = 1 then
        {Pogoj := ' and RACUNI.TIP_PLACILO_ID = 0 ';}
        Pogoj_plac := ' and (RACUNI.RACUN_ID,RACUNI.RACUN_ZAP) in (select RACUN_ID,RACUN_ZAP '+
                                                              ' from RACUNI_PLACILA,PLACILO '+
                                                             ' where RACUNI_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID '+
                                                               ' and PLACILO.ZAVEZANEC=0 '+
                                                               ' and PLACILO.F_PLACILO in (''G'',''K'') '+
                                                               ' and RACUNI_PLACILA.STATUS<>3) '
      else if rgPromRacuni.ItemIndex = 2 then
        Pogoj_plac := ' and RACUNI.TIP_PLACILO_ID = 1 '
      else
        Pogoj_plac := '';

      sqlPromGost.SQL.Text := Replace(Stavek, '--Pogoj_SAMO_RACUNI', Pogoj_plac, false);

    end;

  end;
end;

procedure TfrmPrometGosti.PostaviPregled;
var
  ZnesekSkup : Double;
  NociSkup : LongInt;

  procedure DolociZnesekSkupaj;
  begin
    with dmObracun do begin
      sqlPromGost.DisableControls;
      NociSkup := 0;
      ZnesekSkup := 0;
      sqlPromGost.First;
      while not sqlPromGost.Eof do begin

        NociSkup := NociSkup + sqlPromGostNOCITVE.AsInteger;
        ZnesekSkup := ZnesekSkup + sqlPromGostZNESEK.AsFloat;

        sqlPromGost.Next;
      end;
      SkupniNoci.Text := IntToStr(NociSkup);
      SkupniZnesek.Text := FormatFloat('###,###,##0.00',ZnesekSkup);
      Calc := true;
      sqlPromGost.First;
      sqlPromGost.EnableControls;
    end;
  end;

begin
  with dmObracun do begin

    if cbVsiObrati.Checked then begin
      try
        OdObrat := Integer(SeznamObratov.Objects[0]);
        DoObrat := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
      except
      end;
    end
    else begin
      OdObrat:=TekociObrat;
      DoObrat:=TekociObrat;
    end;


    Calc := false;

    sqlPromGost.Close;

    NapolniStavek(0);

    if MsSQL then
      sqlPromGost.paramByName('Skup').AsInteger:=OdKreditor;
    sqlPromGost.paramByName('OdObrat').AsInteger:=OdObrat;
    sqlPromGost.paramByName('DoObrat').AsInteger:=DoObrat;
    sqlPromGost.paramByName('Dat_od').AsDateTime:=DatumOd;
    sqlPromGost.paramByName('Dat_do').AsDateTime:=DatumDo+1;
    sqlPromGost.Open;

    NapolniGrid;
    grdPromet.Columns.Items[0].Title.Color := clHighlightText;

    DolociZnesekSkupaj;
  end;
end;

procedure TfrmPrometGosti.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
   { PostaviPregled(Self); }
  end;
end;

procedure TfrmPrometGosti.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
   { PostaviPregled(Self); }
  end;
end;

procedure TfrmPrometGosti.btnTiskajClick(Sender: TObject);
begin
  if SporociloPotrdi('Izpis poroèila na tiskalnik?') then
    try
      if QR_Promet_gosti = nil then begin
        QR_Promet_gosti:=TQR_Promet_gosti.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Promet_gosti');
        Prevedi_formo(19, QR_Promet_gosti);
      end;

      TiskajPrometGosti;
    finally
      QR_Promet_gosti.Free;
      QR_Promet_gosti:=Nil;
    end;
end;

procedure TfrmPrometGosti.grdPrometEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPrometGosti.grdPrometKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    Result := sqlPromGost.Locate('NAZIV_GOSTA',Niz,[loPartialKey]);

  end;

begin
//  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
  if Key <> #8 then begin
    edtSearch.Text := edtSearch.Text+Key;
    edtSearch.SelStart := Length(edtSearch.Text)+1;
    if not SearchSQL(edtSearch.Text) then
      edtSearch.Text := '';
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    if edtSearch.Text<>'' then begin
      edtSearch.Text := '';
      Key := #0;
    end;
  end;
end;

procedure TfrmPrometGosti.sqlPromGostCalcFields(DataSet: TDataSet);
begin
  if Recepcija_prm = 'HIT' then begin
    if sqlPromGostPROMET_H.AsFloat <> 0 then
      sqlPromGostProcPop.AsFloat := sqlPromGostPOPUST.AsFloat * 100 /
                                    (sqlPromGostPROMET_H.AsFloat)
    else
      sqlPromGostProcPop.AsFloat := 0;
  end
  else begin
    if sqlPromGostPROMET_H.AsFloat + sqlPromGostPROMET_D.AsFloat <> 0 then
      sqlPromGostProcPop.AsFloat := sqlPromGostPOPUST.AsFloat * 100 /
                                    (sqlPromGostPROMET_H.AsFloat + sqlPromGostPROMET_D.AsFloat)
    else
      sqlPromGostProcPop.AsFloat := 0;
  end;

  if sqlPromGostNOCITVE.AsInteger <> 0 then
    sqlPromGostPovpProm.AsFloat := (sqlPromGostPROMET_H.AsFloat + sqlPromGostPROMET_D.AsFloat - sqlPromGostPOPUST.AsFloat) /
                                   sqlPromGostNOCITVE.AsInteger
  else
    sqlPromGostPovpProm.AsFloat := 0;

  sqlPromGostNetoNocitve.AsFloat := sqlPromGostPROMET_H.AsFloat - sqlPromGostPOPUST.AsFloat;


  if (rgOblika.ItemIndex = 2) AND Calc then
    try
      dmSQL.Query('select STR_MESTO.NAZIV,PREMESTITEV.PROSTOR_ID,PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH '+
                  'from PRIJAVA,PREMESTITEV,STR_MESTO '+
                  'where PRIJAVA.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                   ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                   ' and PREMESTITEV.STATUS = ''A''' +
                   ' and PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID '+
                   ' and PRIJAVA.PRIJAVA_ID='+IntToStr(sqlPromGostPRIJAVA_ID.AsInteger), 'dbRecepc');
      if not dmSQL.Prazno then begin
        sqlPromGostHotel.AsString := dmSQL.SQL.FieldByName('NAZIV').AsString;
        sqlPromGostSoba.AsInteger := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
        sqlPromGostDatumOd.AsDateTime := dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime;
        sqlPromGostDatumDo.AsDateTime := dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime;
      end;
    except
    end;
end;

procedure TfrmPrometGosti.edOdKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  st_gosta : double;
  drzava:integer;
  naziv,naslov,kraj,rojen,opomba,spol:string;
begin
  case Key of
    VK_F2     : if ListaVsehGostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin
                  OdGostID := st_gosta;
                  edOdKred.Text := FloatToStr(st_gosta);
                  NazivOdKred.Text := naziv;
                end;
    VK_BACK   : begin
                  OdGostID := 0;
                  edOdKred.Text := '';
                  NazivOdKred.Text := '';
                end;
  end;
end;

// Igor 26.11.2013 >>
procedure TfrmPrometGosti.edPogKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Pogodba,Partner : LongInt;
  Naziv : string;
begin
  case Key of
    VK_F2     : if ListaPogodb(OdKreditor, Pogodba,Partner,Naziv) then begin
                  edPog.Text := IntToStr(Pogodba);
                  PogID := Pogodba;
                  OdKreditor := Partner;
                  edDoKred.Text := IntToStr(OdKreditor);
                  NazivDoKred.Text := NazivPartnerja(OdKreditor);
                end;
    VK_BACK   : begin
                  PogID := 0;
                  edPog.Text := '';
                end;
  end;
end;
// Igor 26.11.2013 <<

procedure TfrmPrometGosti.edDoKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  OdKreditor := SifK;
                  edDoKred.Text := IntToStr(SifK);
                  NazivDoKred.Text := NazK;
                end;
    VK_BACK   : begin
                  OdKreditor := 0;
                  edDoKred.Text := '';
                  NazivDoKred.Text := '';
                end;
  end;
end;

procedure TfrmPrometGosti.edPlacKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  OdPlacnik := SifK;
                  edPlac.Text := IntToStr(SifK);
                  NazivPlac.Text := NazK;
                end;
    VK_BACK   : begin
                  OdPlacnik := 0;
                  edPlac.Text := '';
                  NazivPlac.Text := '';
                end;
  end;
end;

procedure TfrmPrometGosti.cbVsiObratiClick(Sender: TObject);
begin
  with dmObracun do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
end;

procedure TfrmPrometGosti.grdPrometTitleClick(Column: TColumn);
var
  I,Sort : integer;
begin
  with dmObracun do begin
    if (Column.FieldName = 'NAZIV_GOSTA') then
      Sort := 0
    else if Column.FieldName = 'NOCITVE' then
      Sort := 1
    else if Column.FieldName = 'ZNESEK' then
      Sort := 2
    else if Column.FieldName = 'POPUST' then
      Sort := 3
    else if Column.FieldName = 'PROMET_H' then
      Sort := 4
    else if Column.FieldName = 'PROMET_D' then
      Sort := 5
    else if Column.FieldName = 'PROMET_Z' then
      Sort := 6
    else if Column.FieldName = 'NAZIV_PARTNER' then
      Sort := 7
    else if Column.FieldName = 'NAZIV_PLACNIK' then
      Sort := 8
    else
      Exit;

    for I:=0 to grdPromet.Columns.Count-1 do
      grdPromet.Columns.Items[I].Title.Color := clBtnFace;

    Column.Title.Color := clHighlightText;

    sqlPromGost.Close;

    NapolniStavek(Sort);

    if MsSQL then
      sqlPromGost.paramByName('Skup').AsInteger:=OdKreditor;
    sqlPromGost.paramByName('OdObrat').AsInteger:=OdObrat;
    sqlPromGost.paramByName('DoObrat').AsInteger:=DoObrat;
    sqlPromGost.paramByName('Dat_od').AsDateTime:=DatumOd;
    sqlPromGost.paramByName('Dat_do').AsDateTime:=DatumDo+1;
    sqlPromGost.Open;
  end;
end;

procedure TfrmPrometGosti.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try
    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'PROMET_GOSTI', ImeDat) then begin
        SaveToAscii(sqlPromGost,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlPromGost ,PotGosti_prm+'PROMET_GOSTI.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmPrometGosti.BitBtn2Click(Sender: TObject);
var
  ImeDat : string;

  procedure ObdelajPodatke;
  begin
    sqlGosti_stor.Close;

    sqlGosti_stor.paramByName('RACUN_ID').AsInteger:=sqlPromGostRACUN_ID.AsInteger;
    sqlGosti_stor.paramByName('NacObr').AsInteger:=sqlPromGostHOTEL_PROST.AsInteger;
    sqlGosti_stor.Open;
  end;


  procedure ObdelajVseRacune;
  var
    Prvi : boolean;
  begin
    with dmObracun do begin
      sqlPromGost.DisableControls;
      sqlPromGost.First;
      Prvi := true;
      while not sqlPromGost.Eof do begin

        if (sqlPromGostHOTEL_PROST.AsInteger = 0) AND (sqlPromGostPROMET_H.AsFloat <> 0) then begin
          ObdelajPodatke;
          SaveToAscii(sqlGosti_stor,ImeDat,Prvi,Prvi);
          Prvi := false;
        end;
        sqlPromGost.Next;
      end;
      sqlPromGost.First;
      sqlPromGost.EnableControls;
    end;
  end;


  procedure ObdelajPoGostih;
  var
    Stavek : string;
  begin
    with dmObracun do begin
      sqlGosti_stor.Close;

      Stavek := sqlGosti_stor_osn.SQL.Text;

      Stavek := Replace(Stavek, '--Pogoj_POG_SKUP', Pogoj_skup, false);
      sqlGosti_stor.SQL.Text := Replace(Stavek, '--Pogoj_SAMO_RACUNI', Pogoj_plac, false);

      sqlGosti_stor.paramByName('OdObrat').AsInteger:=OdObrat;
      sqlGosti_stor.paramByName('DoObrat').AsInteger:=DoObrat;
      sqlGosti_stor.paramByName('Dat_od').AsDateTime:=DatumOd;
      sqlGosti_stor.paramByName('Dat_do').AsDateTime:=DatumDo+1;
      sqlGosti_stor.Open;

      SaveToAscii(sqlGosti_stor,ImeDat,true,true);
    end;
  end;

begin
  try
    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'PROMET_GOSTI_STORITVE', ImeDat) then begin

        if RacunStor_PrijID_prm then
          ObdelajPoGostih
        else
          ObdelajVseRacune;
//        ObdelajPodatke;
//        SaveToAscii(sqlGosti_stor,ImeDat,true,true);

        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      ImeDat := PotGosti_prm+'PROMET_GOSTI_STORITVE.CSV';

      if RacunStor_PrijID_prm then
        ObdelajPoGostih
      else
        ObdelajVseRacune;
//      ObdelajPodatke;
//      SaveToAscii(sqlGosti_stor ,PotGosti_prm+'PROMET_GOSTI_STORITVE.CSV',true,true);

      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
