unit FormAvansniRacuni;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, StdCtrls, ExtCtrls, Grids, DBGrids, Buttons, ComCtrls, Mask, 
  MipsComp, Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmAvansniRacuni = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    EditObrat: TEdit;
    rgKoristiAvans: TRadioGroup;
    Label4: TLabel;
    EditDatumOd: TMaskEdit;
    Label5: TLabel;
    EditDatumDo: TMaskEdit;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    SkupniZnesek: TMaskEdit;
    sqlAvRacuni: TFDQuery;
    dsAvRacuni: TwwDataSource;
    wwDBGrid1: TwwDBGrid;
    sqlAvRacuniRACUN_ID: TFloatField;
    sqlAvRacuniDOKUMENT_ID: TStringField;
    sqlAvRacuniDATUM_RACUNA: TDateTimeField;
    sqlAvRacuniREZERVACIJA_ID: TFloatField;
    sqlAvRacuniDATUM_OD: TDateTimeField;
    sqlAvRacuniNAZIV_GOST: TStringField;
    sqlAvRacuniVREDNOST: TFloatField;
    sqlAvRacuniIZKORISCENO: TFloatField;
    sqlAvRacuniODPRTO: TFloatField;
    sqlAvRacuniIME_GOSTA: TStringField;
    sqlAvRacuniDAT_RACUNA: TDateTimeField;
    sqlAvRacuniNAZIV: TStringField;
    sqlAvRacuniDAVEK_PROC: TFloatField;
    sqlAvRacuniZNESEK: TFloatField;
    sqlAvRacuniNETO: TFloatField;
    sqlAvR_sint: TFDQuery;
    sqlAvR_anal: TFDQuery;
    Label6: TLabel;
    rgS_A: TRadioGroup;
    SkupniIzkori: TMaskEdit;
    SkupniOdprto: TMaskEdit;
    sqlAvRacuniDokument: TStringField;
    sqlAvRacuniDDV: TFloatField;
    cbObdobje: TCheckBox;
    rgObdobje: TRadioGroup;
    sqlAvRacuniRAC_ID: TFloatField;
    sqlAvRacuniRAC_ZAP: TFloatField;
    sqlAvRacuniVRSTA: TStringField;
    Panel1: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    cbSearch: TComboBox;
    BitBtn1: TBitBtn;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure wwDBGrid1Enter(Sender: TObject);
    procedure sqlAvRacuniCalcFields(DataSet: TDataSet);
    procedure cbObdobjeClick(Sender: TObject);
    procedure rgObdobjeClick(Sender: TObject);
    procedure wwDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure cbSearchChange(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    ZnesekSkup,IzkorSkup : Double;
    procedure ObdelajPregledAvansov;
  end;

var
  frmAvansniRacuni: TfrmAvansniRacuni;

implementation

uses
  DataObracun, OdjavaGlob, AppGlob, Global_params, UnitKonvertSQL, 
  FormQR_AvansniRacuni, UnitListeREC, AsciiStandard;

{$R *.DFM}

procedure TfrmAvansniRacuni.ObdelajPregledAvansov;
begin
  with dmObracun do begin
    EditObrat.Text := NazivObrata(TekociObrat);
    DatumOd := Date;
    DatumDo := Date;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);
    sqlAvRacuni.Close;
    rgKoristiAvans.ItemIndex := 0;
    SkupniZnesek.Text := FormatFloat('###,###,##0.00',0);
    SkupniIzkori.Text := FormatFloat('###,###,##0.00',0);
    SkupniOdprto.Text := FormatFloat('###,###,##0.00',0);

    cbSearch.ItemIndex := 1;
    edtSearch.Text := '';


    ShowModal;

  end;
end;

procedure TfrmAvansniRacuni.PostaviPregled(Sender: TObject);
var
  Ukaz : string;

  procedure DolociZnesekSkupaj;
  begin
    with dmObracun do begin
      ZnesekSkup := 0;
      IzkorSkup := 0;

      sqlAvRacuni.First;
      sqlAvRacuni.DisableControls;

      while not sqlAvRacuni.Eof do begin

        case rgS_A.ItemIndex of
          0 : begin
                ZnesekSkup := ZnesekSkup + sqlAvRacuniVREDNOST.AsFloat;
                IzkorSkup := IzkorSkup + sqlAvRacuniIZKORISCENO.AsFloat;
              end;
          1 : begin
                if sqlAvRacuniVRSTA.AsInteger = 1 then
                  ZnesekSkup := ZnesekSkup + sqlAvRacuniZNESEK.AsFloat
                else
                  IzkorSkup := IzkorSkup + (-sqlAvRacuniZNESEK.AsFloat);
              end;
        end;

        sqlAvRacuni.Next;
      end;

      SkupniZnesek.Text := FormatFloat('###,###,##0.00',ZnesekSkup);
      SkupniIzkori.Text := FormatFloat('###,###,##0.00',IzkorSkup);
      SkupniOdprto.Text := FormatFloat('###,###,##0.00',ZnesekSkup-IzkorSkup);

      sqlAvRacuni.First;
      sqlAvRacuni.EnableControls;
    end;
  end;

begin
  edtSearch.Text := '';

  with dmObracun do begin

    sqlAvRacuni.Close;
    case rgS_A.ItemIndex of
      0 : begin
            sqlAvRacuni.SQL.Text := sqlAvR_sint.SQL.Text;

            case rgKoristiAvans.ItemIndex of
              0 : sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' and ABS(AK.ZNESEK) > '+AvansToleranca_prm+' and RACUNI.DAVCNASTEVILKA is null';
              1 : sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' and ABS(AK.ZNESEK) <= '+AvansToleranca_prm+' and RACUNI.DAVCNASTEVILKA is null';
              {0 : sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' and AK.ZNESEK <> 0 and RACUNI.DAVCNASTEVILKA is null';
              1 : sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' and AK.ZNESEK = 0 and RACUNI.DAVCNASTEVILKA is null';}
            end;

            if cbObdobje.Checked then begin
              case rgObdobje.ItemIndex of
                0 : sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text +
                                            ' and Trunc(RACUNI.DATUM_RACUNA) >= '+FormatSQLDate(DatumOd) +
                                            ' and Trunc(RACUNI.DATUM_RACUNA) <= '+FormatSQLDate(DatumDo);
                1 : sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text +
                                            ' and AKONT.DAT_RACUNA >= '+FormatSQLDate(DatumOd) +
                                            ' and AKONT.DAT_RACUNA <= '+FormatSQLDate(DatumDo);
              end;
            end;

            sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' and RACUNI.OBRAT_ID = '+IntToStr(TekociObrat);

            case cbSearch.ItemIndex of
              0 :  sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' order by NAZIV_GOST,LPAD(RACUNI.DOKUMENT_ID,9),RACUN_ID';
              2 :  sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' order by REZERVACIJA_ID,LPAD(RACUNI.DOKUMENT_ID,9),RACUN_ID';
              3 :  sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' order by RACUN_ID';
              else sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' order by LPAD(RACUNI.DOKUMENT_ID,9),RACUN_ID';
            end;

            sqlAvRacuni.Open;

            sqlAvRacuniNAZIV_GOST.Visible := true;
            sqlAvRacuniVREDNOST.Visible := true;
            sqlAvRacuniIZKORISCENO.Visible := true;
            sqlAvRacuniODPRTO.Visible := true;

            sqlAvRacuniDokument.Visible := false;
            sqlAvRacuniIME_GOSTA.Visible := false;
            sqlAvRacuniDAT_RACUNA.Visible := false;
            sqlAvRacuniNAZIV.Visible := false;
            sqlAvRacuniDAVEK_PROC.Visible := false;
            sqlAvRacuniZNESEK.Visible := false;
            sqlAvRacuniNETO.Visible := false;
          end;
      1 : begin
            sqlAvRacuni.SQL.Text := sqlAvR_anal.SQL.Text;

            case rgKoristiAvans.ItemIndex of
              0 : sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' and AK.ZNESEK <> 0 and RACUNI.DAVCNASTEVILKA is null';
              1 : sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' and AK.ZNESEK = 0 and RACUNI.DAVCNASTEVILKA is null';
            end;

            if cbObdobje.Checked then begin
              case rgObdobje.ItemIndex of
                0 : sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text +
                                            ' and Trunc(RACUNI.DATUM_RACUNA) >= '+FormatSQLDate(DatumOd) +
                                            ' and Trunc(RACUNI.DATUM_RACUNA) <= '+FormatSQLDate(DatumDo);
                1 : sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text +
                                            ' and AKONT.DAT_RACUNA >= '+FormatSQLDate(DatumOd) +
                                            ' and AKONT.DAT_RACUNA <= '+FormatSQLDate(DatumDo);
              end;
            end;

            sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' and RACUNI.OBRAT_ID = '+IntToStr(TekociObrat);

            case cbSearch.ItemIndex of
              0 :  sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' order by NAZIV_GOST,LPAD(RACUNI.DOKUMENT_ID,9),RACUN_ID';
              2 :  sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' order by REZERVACIJA_ID,LPAD(RACUNI.DOKUMENT_ID,9),RACUN_ID';
              3 :  sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' order by RACUN_ID';
              else sqlAvRacuni.SQL.Text := sqlAvRacuni.SQL.Text + ' order by LPAD(RACUNI.DOKUMENT_ID,9),RACUN_ID';
            end;

            sqlAvRacuni.Open;

            sqlAvRacuniNAZIV_GOST.Visible := false;
            sqlAvRacuniVREDNOST.Visible := false;
            sqlAvRacuniIZKORISCENO.Visible := false;
            sqlAvRacuniODPRTO.Visible := false;

            sqlAvRacuniDokument.Visible := true;
            sqlAvRacuniIME_GOSTA.Visible := true;
            sqlAvRacuniDAT_RACUNA.Visible := true;
            sqlAvRacuniNAZIV.Visible := true;
            sqlAvRacuniDAVEK_PROC.Visible := true;
            sqlAvRacuniZNESEK.Visible := true;
            sqlAvRacuniNETO.Visible := true;
          end;
    end;


    {sqlAvRacuni.paramByName('obrat').AsInteger:=TekociObrat;}
    {sqlAvRacuni.paramByName('dom_tuj').AsString:=D_T;}

    (*sqlAvRacuni.SQL.Clear;
    if rgKoristiAvans.ItemIndex = 0 then begin
      sqlAvRacuni.SQL.Add('SELECT PLACILO.ZAVEZANEC, RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,' +
                               'RACUNI_PLACILA.ZNESEK, RACUNI_PLACILA.DEVIZNI_ZNESEK, VALUTA.OZNAKA,' +
                               'RACUNI_PLACILA.DATUM_PLAC, RACUNI_PLACILA.DATUM_UPDATE,' +
                               'REZERV_DOLOCILA.DATUM_ZAC ' +
                        'FROM RACUNI_PLACILA,PLACILO,REZERVACIJA,REZERV_DOLOCILA,VALUTA ' +
                        'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
                              'RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND '+
                              'RACUNI_PLACILA.REZERVACIJA_ID>0 AND '+
                              'RACUNI_PLACILA.RACUN_ID=0 AND '+
                              'RACUNI_PLACILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID AND '+
                              'REZERVACIJA.REZERVACIJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID AND '+
                              'REZERV_DOLOCILA.DOLOCILO_ID = '+
                                  '(SELECT MIN(REZERV_DOLOCILA.DOLOCILO_ID) FROM REZERV_DOLOCILA '+
                                  ' WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RACUNI_PLACILA.REZERVACIJA_ID AND '+
                                         'REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(DatumOd)+' AND ' +
                                         'REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(DatumDo)+') AND ' +
                              'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+
                        'ORDER BY PLACILO.ZAVEZANEC, REZERVACIJA.NAZIV_OSEBA');
    end
    else begin
      sqlAvRacuni.SQL.Add('SELECT PLACILO.ZAVEZANEC, RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,' +
                               'RACUNI_PLACILA.ZNESEK, RACUNI_PLACILA.DEVIZNI_ZNESEK, VALUTA.OZNAKA,' +
                               'RACUNI_PLACILA.DATUM_PLAC, RACUNI_PLACILA.DATUM_UPDATE,' +
                               'REZERV_DOLOCILA.DATUM_ZAC ' +
                        'FROM RACUNI_PLACILA,PLACILO,REZERVACIJA,REZERV_DOLOCILA,VALUTA ' +
                        'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
                              'RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND '+
                              'RACUNI_PLACILA.REZERVACIJA_ID>0 AND '+
                              'RACUNI_PLACILA.RACUN_ID>0 AND '+
                              'RACUNI_PLACILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID AND '+
                              'REZERVACIJA.REZERVACIJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID AND '+
                              'REZERV_DOLOCILA.DOLOCILO_ID = '+
                                  '(SELECT MIN(REZERV_DOLOCILA.DOLOCILO_ID) FROM REZERV_DOLOCILA '+
                                  ' WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RACUNI_PLACILA.REZERVACIJA_ID) AND '+
                                       {  'REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(DatumOd)+' AND ' +
                                         'REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(DatumDo)+') AND ' +  }
                              'RACUNI_PLACILA.DATUM_PLAC >= '+FormatSQLDate(DatumOd)+' AND ' +
                              'RACUNI_PLACILA.DATUM_PLAC <= '+FormatSQLDate(DatumDo+1)+' AND ' +
                              'RACUNI_PLACILA.OBRAT_ID = ' +IntToStr(TekociObrat)+
                        'ORDER BY PLACILO.ZAVEZANEC, RACUNI_PLACILA.DATUM_PLAC,REZERVACIJA.NAZIV_OSEBA');
    end;*)

    DolociZnesekSkupaj;
  end;
end;

procedure TfrmAvansniRacuni.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
  end;
end;

procedure TfrmAvansniRacuni.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;
end;

procedure TfrmAvansniRacuni.btnTiskajClick(Sender: TObject);
begin
    try
      if frmQR_AvansniRacuni = nil then begin
        frmQR_AvansniRacuni:=TfrmQR_AvansniRacuni.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQR_AvansniRacuni');
        Prevedi_formo(19, frmQR_AvansniRacuni);
      end;

      TiskajAvanseRacune;
    finally
      frmQR_AvansniRacuni.Free;
      frmQR_AvansniRacuni:=Nil;
    end;
end;

procedure TfrmAvansniRacuni.wwDBGrid1Enter(Sender: TObject);
begin
  PostaviPregled(Self);
end;

procedure TfrmAvansniRacuni.sqlAvRacuniCalcFields(DataSet: TDataSet);
begin
  sqlAvRacuniDokument.AsString := DokumentRacuna(sqlAvRacuniRAC_ID.AsInteger,sqlAvRacuniRAC_ZAP.AsInteger);
  sqlAvRacuniDDV.AsFloat := sqlAvRacuniZNESEK.AsFloat - sqlAvRacuniNETO.AsFloat;
end;

procedure TfrmAvansniRacuni.cbObdobjeClick(Sender: TObject);
begin
  rgObdobje.Enabled := cbObdobje.Checked;
  EditDatumOd.Enabled := cbObdobje.Checked;
  EditDatumDo.Enabled := cbObdobje.Checked;
end;

procedure TfrmAvansniRacuni.rgObdobjeClick(Sender: TObject);
begin
  if rgObdobje.ItemIndex = 1 then
    rgS_A.ItemIndex := 1;
end;

procedure TfrmAvansniRacuni.wwDBGrid1KeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    case cbSearch.ItemIndex of
      1 :  Result := sqlAvRacuni.Locate('DOKUMENT_ID',Niz,[loPartialKey]);
      2 :  sqlAvRacuni.Locate('REZERVACIJA_ID',Niz,[]);
      3 :  sqlAvRacuni.Locate('RACUN_ID',Niz,[]);
      else Result := sqlAvRacuni.Locate('NAZIV_GOST',Niz,[loPartialKey]);
    end;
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

procedure TfrmAvansniRacuni.cbSearchChange(Sender: TObject);
begin
  edtSearch.Text := '';
end;

procedure TfrmAvansniRacuni.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'AVANSNI_RACUNI', ImeDat) then begin
        SaveToAscii(sqlAvRacuni,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlAvRacuni,PotGosti_prm+'AVANSNI_RACUNI.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
