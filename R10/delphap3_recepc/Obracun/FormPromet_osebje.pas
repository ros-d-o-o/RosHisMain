unit FormPromet_osebje;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, MipsComp, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, 
  ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPrometOsebje = class(TForm)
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
    sqlPromGostNAZIV_TIPA: TStringField;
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
    sql_osn_pog: TFDQuery;
    sqlPromGostNetoNocitve: TFloatField;
    SkupniZnesek: TMaskEdit;
    Label9: TLabel;
    rgOblika: TRadioGroup;
    cbVsiObrati: TCheckBox;
    sqlPromGostPROMET_Z: TFloatField;
    sqlPromGostNAZIV: TStringField;
    sqlPromGostOSEBA: TFloatField;
    sqlPromGostOPIS: TStringField;
    sql_osn_ms: TFDQuery;
    BitBtn1: TBitBtn;
    sql_osn_rez: TFDQuery;
    sql_osn_ms_pog: TFDQuery;
    sql_osn_ms_analit: TFDQuery;
    sql_osn_rez_analit: TFDQuery;
    sqlPromGostRACUN_ID: TFloatField;
    sqlPromGostGOST_ID: TFloatField;
    sqlPromGostIME_GOSTA: TStringField;
    sqlPromGostREZERVACIJA_ID: TFloatField;
    sqlPromGostPOGODBA_ID: TFloatField;
    Label6: TLabel;
    rgPodrocje: TRadioGroup;
    sqlPromGostNETO_PROMET_H: TFloatField;
    sqlPromGostCENA_NOCITEV: TFloatField;
    sqlPromGostCENA_SOBO: TFloatField;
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
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    OdGostID : double;
    Calc : boolean;
    Sortiraj : integer;
    procedure NapolniGrid;
    procedure NapolniStavek(Sort, ID : integer);
    procedure PostaviPregled;
  public
    { Public declarations }
    OdObrat,DoObrat : LongInt;
    procedure ObdelajPrometPoOsebju;
  end;

var
  frmPrometOsebje: TfrmPrometOsebje;

implementation

uses
  DataObracun, OdjavaGlob, UnitKonvertSQL, Global_params, UnitListeREC, DataSQL, 
  FormQR_Promet_osebje, AppGlob, StrFunc, UnitPrevod, AsciiStandard, FormStylesRcp;

{$R *.DFM}

procedure TfrmPrometOsebje.ObdelajPrometPoOsebju;
begin
  with dmObracun do begin
    edtSearch.Text := '';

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

    Label6.Visible := not MsSql;
    rgPodrocje.Visible := not MsSql;
    if PrometNosilec_pog_prm then
      rgPodrocje.ItemIndex := 1;

    sqlPromGost.Close;

    SkupniNoci.Text := '0';
    SkupniZnesek.Text := FormatFloat('###,###,##0.00',0);

    Sortiraj := 0;

    sqlPromGostCENA_NOCITEV.Visible := not MsSql;
    sqlPromGostCENA_SOBO.Visible := (not MsSql) AND RacunStor_PrijID_prm;
    NapolniGrid;
    ShowModal;

  end;
end;

procedure TfrmPrometOsebje.NapolniGrid;
var
  I,K : integer;
begin
  sqlPromGostRACUN_ID.Visible := MsSql and (rgOblika.ItemIndex = 1);
  sqlPromGostGOST_ID.Visible := MsSql and (rgOblika.ItemIndex = 1);
  sqlPromGostIME_GOSTA.Visible := MsSql and (rgOblika.ItemIndex = 1);
  sqlPromGostREZERVACIJA_ID.Visible := MsSql and (rgOblika.ItemIndex = 1);
  sqlPromGostPOGODBA_ID.Visible := MsSql and (rgOblika.ItemIndex = 1);
  sqlPromGostCENA_NOCITEV.Visible := not MsSql;
  sqlPromGostCENA_SOBO.Visible := (not MsSql) AND RacunStor_PrijID_prm;

  K := 0;
  grdPromet.Columns.Clear;
  for I:=0 to sqlPromGost.FieldCount-1 do
    if sqlPromGost.Fields[I].Visible then begin
      grdPromet.Columns.Add;
      grdPromet.Columns.Items[K].FieldName := sqlPromGost.Fields[I].FieldName;
      Inc(K);
    end;
end;

procedure TfrmPrometOsebje.NapolniStavek(Sort, ID : integer);
var
  Stavek : string;
begin
  with dmObracun do begin
    if MsSql then begin
      if rgOblika.ItemIndex = 1 then
        sqlPromGost.SQL.Text := sql_osn_ms_analit.SQL.Text
      else
        sqlPromGost.SQL.Text := sql_osn_ms.SQL.Text;

      case Sort of
        1 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by NOCITVE desc, NAZIV';
        2 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by ZNESEK desc, NAZIV';
        3 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by POPUST desc, NAZIV';
        4 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by PROMET_H desc, NAZIV';
        5 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by PROMET_D desc, NAZIV';
        6 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by PROMET_Z desc, NAZIV';
        7 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by OPIS, NAZIV, NAZIV_TIPA';
      else  sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by NAZIV, OPIS, NAZIV_TIPA';
      end;

    end
    else begin
      if ID = 1 then begin
        Stavek := 'select NAZIV, OSEBA, '+
                          '''           '' as OPIS, '+
                          '0.0 as RACUN_ID, '+
                          '0.0 as GOST_ID, '+
                          '''                                                  '' as IME_GOSTA, '+
                          '0.0 as REZERVACIJA_ID, '+
                          '0.0 as POGODBA_ID, '+
                          '''                              '' as NAZIV_TIPA, '+
                          'Sum(Znesek) as Znesek, Sum(Popust) as Popust, '+
                          'Sum(Nocitve) as Nocitve, Sum(Promet_H) as Promet_H, '+
                          'Sum(Promet_D) as Promet_D,Sum(Promet_Z) as Promet_Z,Sum(Promet_TT) as Promet_TT '+
                          ' from ( ';
        if rgPodrocje.ItemIndex = 1 then
          Stavek := Stavek + sql_osn_pog.SQL.Text
        else
          Stavek := Stavek + sql_osn_rez.SQL.Text;
        Stavek := Stavek + ') A '+
                           'group by OSEBA, NAZIV ';

        sqlPromGost.SQL.Text := Stavek;
      end
      else begin
        if rgPodrocje.ItemIndex = 1 then
          sqlPromGost.SQL.Text := sql_osn_pog.SQL.Text
        else
          sqlPromGost.SQL.Text := sql_osn_rez.SQL.Text;

      end;

    {if OdGostID<>0 then
      sqlPromGost.SQL.Text := sqlPromGost.SQL.Text +
                                ' where NAZIV_GOSTA Like '''+NazivOdKred.Text+'%''';  }

      case Sort of
        1 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(NOCITVE,0) desc, NAZIV';
        2 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(ZNESEK,0) desc, NAZIV';
        3 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(POPUST,0) desc, NAZIV';
        4 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(PROMET_H,0) desc, NAZIV';
        5 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(PROMET_D,0) desc, NAZIV';
        6 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by nvl(PROMET_Z,0) desc, NAZIV';
        7 : sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by OPIS, NAZIV, NAZIV_TIPA';
      else  sqlPromGost.SQL.Text := sqlPromGost.SQL.Text + ' order by NAZIV, OPIS, NAZIV_TIPA';
      end;
    end;
  end;
end;

procedure TfrmPrometOsebje.PostaviPregled;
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

    NapolniStavek(0, 0);

    sqlPromGost.paramByName('OdObrat').AsInteger:=OdObrat;
    sqlPromGost.paramByName('DoObrat').AsInteger:=DoObrat;
    sqlPromGost.paramByName('Dat_od').AsDateTime:=DatumOd;
    sqlPromGost.paramByName('Dat_do').AsDateTime:=DatumDo+1;
    sqlPromGost.Open;

    if MsSql then
      NapolniGrid;

    grdPromet.Columns.Items[0].Title.Color := clHighlightText;

    DolociZnesekSkupaj;
  end;
end;

procedure TfrmPrometOsebje.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
   { PostaviPregled(Self); }
  end;
end;

procedure TfrmPrometOsebje.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
   { PostaviPregled(Self); }
  end;
end;

procedure TfrmPrometOsebje.btnTiskajClick(Sender: TObject);
begin
  if SporociloPotrdi('Izpis poroèila na tiskalnik?') then
    try
      if QR_Promet_osebje = nil then begin
        QR_Promet_osebje:=TQR_Promet_osebje.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Promet_osebje');
        Prevedi_formo(19, QR_Promet_osebje);
      end;

      if rgOblika.ItemIndex = 1 then begin
        with dmObracun do begin
          sqlPromGost.Close;

          NapolniStavek(Sortiraj, 1);

          sqlPromGost.paramByName('OdObrat').AsInteger:=OdObrat;
          sqlPromGost.paramByName('DoObrat').AsInteger:=DoObrat;
          sqlPromGost.paramByName('Dat_od').AsDateTime:=DatumOd;
          sqlPromGost.paramByName('Dat_do').AsDateTime:=DatumDo+1;
          sqlPromGost.Open;

          TiskajPrometOsebje(rgOblika.ItemIndex);

          sqlPromGost.Close;

          NapolniStavek(Sortiraj, 0);

          sqlPromGost.paramByName('OdObrat').AsInteger:=OdObrat;
          sqlPromGost.paramByName('DoObrat').AsInteger:=DoObrat;
          sqlPromGost.paramByName('Dat_od').AsDateTime:=DatumOd;
          sqlPromGost.paramByName('Dat_do').AsDateTime:=DatumDo+1;
          sqlPromGost.Open;
        end;
      end
      else
        TiskajPrometOsebje(rgOblika.ItemIndex);

    finally
      QR_Promet_osebje.Free;
      QR_Promet_osebje:=Nil;
    end;
end;

procedure TfrmPrometOsebje.grdPrometEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPrometOsebje.grdPrometKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    Result := sqlPromGost.Locate('NAZIV',Niz,[loPartialKey]);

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

procedure TfrmPrometOsebje.sqlPromGostCalcFields(DataSet: TDataSet);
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


 { if (rgOblika.ItemIndex = 2) AND Calc then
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
    end;  }
end;

procedure TfrmPrometOsebje.edOdKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  st_gosta,drzava:integer;
  naziv,naslov,kraj,rojen,opomba,spol:string;
begin
{  case Key of
    VK_F2     : if ListaVsehGostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin
                  OdGostID := st_gosta;
                  edOdKred.Text := IntToStr(st_gosta);
                  NazivOdKred.Text := naziv;
                end;
    VK_BACK   : begin
                  OdGostID := 0;
                  edOdKred.Text := '';
                  NazivOdKred.Text := '';
                end;
  end; }
end;

procedure TfrmPrometOsebje.cbVsiObratiClick(Sender: TObject);
begin
  with dmObracun do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
end;

procedure TfrmPrometOsebje.grdPrometTitleClick(Column: TColumn);
var
  I : integer;
begin
  with dmObracun do begin
    if (Column.FieldName = 'NAZIV') then
      Sortiraj := 0
    else if Column.FieldName = 'NOCITVE' then
      Sortiraj := 1
    else if Column.FieldName = 'ZNESEK' then
      Sortiraj := 2
    else if Column.FieldName = 'POPUST' then
      Sortiraj := 3
    else if Column.FieldName = 'PROMET_H' then
      Sortiraj := 4
    else if Column.FieldName = 'PROMET_D' then
      Sortiraj := 5
    else if Column.FieldName = 'PROMET_Z' then
      Sortiraj := 6
    else if Column.FieldName = 'OPIS' then
      Sortiraj := 7
    else
      Exit;

    for I:=0 to grdPromet.Columns.Count-1 do
      grdPromet.Columns.Items[I].Title.Color := clBtnFace;

    Column.Title.Color := clHighlightText;

    sqlPromGost.Close;

    NapolniStavek(Sortiraj, 0);

    sqlPromGost.paramByName('OdObrat').AsInteger:=OdObrat;
    sqlPromGost.paramByName('DoObrat').AsInteger:=DoObrat;
    sqlPromGost.paramByName('Dat_od').AsDateTime:=DatumOd;
    sqlPromGost.paramByName('Dat_do').AsDateTime:=DatumDo+1;
    sqlPromGost.Open;
  end;
end;

procedure TfrmPrometOsebje.FormCreate(Sender: TObject);
var
  Stavek : string;
begin
  Stavek := sql_osn_pog.SQL.Text;
  sql_osn_pog.SQL.Text := Replace(Stavek,'Odjava',RPad(PrevedenTekst('Odjava'),11),true);
  sql_osn_pog.SQL.Text := Replace(Stavek,'Prijava',RPad(PrevedenTekst('Prijava'),11),true);
  sql_osn_pog.SQL.Text := Replace(Stavek,'Rezervacija',RPad(PrevedenTekst('Rezervacija'),11),true);
  sql_osn_pog.SQL.Text := Replace(Stavek,'Pogodba',RPad(PrevedenTekst('Pogodba'),11),true);

{  Stavek := sql_osn_rez.SQL.Text;
  sql_osn_rez.SQL.Text := Replace(Stavek,'Odjava',RPad(PrevedenTekst('Odjava'),11),true);
  sql_osn_rez.SQL.Text := Replace(Stavek,'Prijava',RPad(PrevedenTekst('Prijava'),11),true);
  sql_osn_rez.SQL.Text := Replace(Stavek,'Rezervacija',RPad(PrevedenTekst('Rezervacija'),11),true);
  sql_osn_rez.SQL.Text := Replace(Stavek,'Pogodba',RPad(PrevedenTekst('Pogodba'),11),true);}
end;

procedure TfrmPrometOsebje.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'PROMET_OSEBJE', ImeDat) then begin
        SaveToAscii(sqlPromGost,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlPromGost,PotGosti_prm+'PROMET_OSEBJE.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
