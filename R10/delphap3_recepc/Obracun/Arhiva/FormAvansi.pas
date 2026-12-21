unit FormAvansi;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, StdCtrls, ExtCtrls, Grids, DBGrids, Buttons, ComCtrls, Mask, 
  MipsComp;

type
  TfrmAvansi = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    grdAvansi: TDBGrid;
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
    SkupniZnesekSIT: TMaskEdit;
    BitBtn1: TBitBtn;
    Panel4: TPanel;
    rgOblika: TRadioGroup;
    Label9: TLabel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure rgKoristiAvansExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure grdAvansiEnter(Sender: TObject);
  private
    { Private declarations }
    ZnesekSkup,ZnesekSITSkup : Double;
  public
    { Public declarations }
    procedure ObdelajPregledAvansov;
  end;

var
  frmAvansi: TfrmAvansi;

implementation

uses
  DataObracun, OdjavaGlob, FormQR_Avansi, AppGlob, Global_params, 
  UnitKonvertSQL, AsciiStandard, FormStylesRcp;

{$R *.DFM}

procedure TfrmAvansi.ObdelajPregledAvansov;
begin
  with dmObracun do begin
    EditObrat.Text := NazivObrata(TekociObrat);
    DatumOd := Date;
    DatumDo := Date;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);
    sqlAvansi.Close;
    rgKoristiAvans.ItemIndex := 0;
    SkupniZnesek.Text := FormatFloat('###,###,##0.00',0);
    SkupniZnesekSIT.Text := FormatFloat('###,###,##0.00',0);

    ShowModal;

  end;
end;

procedure TfrmAvansi.PostaviPregled(Sender: TObject);
var
  Ukaz : string;

  procedure DolociZnesekSkupaj;
  begin
    with dmObracun do begin
      ZnesekSkup := 0;
      ZnesekSITSkup := 0;
      sqlAvansi.First;
      while not sqlAvansi.Eof do begin

        ZnesekSkup := ZnesekSkup + sqlAvansiZNESEK_V_SIT.AsFloat;
        ZnesekSITSkup := ZnesekSITSkup + sqlAvansiZnesekSIT.AsFloat;

        sqlAvansi.Next;
      end;
      SkupniZnesek.Text := FormatFloat('###,###,##0.00',ZnesekSkup);
      SkupniZnesekSIT.Text := FormatFloat('###,###,##0.00',ZnesekSITSkup);
    end;
  end;

begin
  with dmObracun do begin
    sqlAvansi.Close;
    {sqlAvansi.paramByName('obrat').AsInteger:=TekociObrat;}
    {sqlAvansi.paramByName('dom_tuj').AsString:=D_T;}

    sqlAvansi.SQL.Clear;

    if rgOblika.ItemIndex = 1 then begin
      if rgKoristiAvans.ItemIndex = 0 then begin
        sqlAvansi.SQL.Add('SELECT PLACILO.ZAVEZANEC,'+
                                 'case when min(PLACILO.TIP_PLACILO) = max(PLACILO.TIP_PLACILO) then min(PLACILO.TIP_PLACILO) else cast(null as char(20)) end Vrsta_placila, min(RACUNI_PLACILA.STEVILKA) STEVILKA,' +
                                 'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,' +
                                 'sum(RACUNI_PLACILA.ZNESEK) ZNESEK, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) DEVIZNI_ZNESEK, '+
                                 'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA,' +
                                 'RACUNI_PLACILA.DATUM_PLAC, min(RACUNI_PLACILA.DATUM_UPDATE) DATUM_UPDATE,' +
                                 'REZERV_DOLOCILA.DATUM_ZAC, ' +
                                 'RACUNI_PLACILA.PARTNER_ID, ' +
                                 'PARTNER.NAZIV as PARTNER ' +
                          'FROM RACUNI_PLACILA left outer join PARTNER on RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID '+
                               ',PLACILO,REZERVACIJA,REZERV_DOLOCILA,VALUTA ' +
                          'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
                                'RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID>0 AND '+
                                'RACUNI_PLACILA.STATUS<>3 AND '+
                                'RACUNI_PLACILA.RACUN_ID=0 AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID AND '+
                                'REZERVACIJA.REZERVACIJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID AND '+
                                'REZERV_DOLOCILA.DOLOCILO_ID = '+
                                    '(SELECT MIN(REZERV_DOLOCILA.DOLOCILO_ID) FROM REZERV_DOLOCILA '+
                                    ' WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RACUNI_PLACILA.REZERVACIJA_ID AND '+
                                           'REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(DatumOd)+' AND ' +
                                           'REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(DatumDo)+') AND ' +
                                'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+
                        ' group by PLACILO.ZAVEZANEC, '+
                                  'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA, '+
                                  'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA, '+
                                  'RACUNI_PLACILA.DATUM_PLAC, REZERV_DOLOCILA.DATUM_ZAC, RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV '+
                        ' having round(sum(RACUNI_PLACILA.ZNESEK),2) <> 0 '+
                        ' ORDER BY PLACILO.ZAVEZANEC, REZERVACIJA.NAZIV_OSEBA');
      end
      else if rgKoristiAvans.ItemIndex = 1 then begin
        sqlAvansi.SQL.Add('SELECT PLACILO.ZAVEZANEC,'+
                                 'case when min(PLACILO.TIP_PLACILO) = max(PLACILO.TIP_PLACILO) then min(PLACILO.TIP_PLACILO) else cast(null as char(20)) end Vrsta_placila, min(RACUNI_PLACILA.STEVILKA) STEVILKA,' +
                                 'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,' +
                                 'sum(RACUNI_PLACILA.ZNESEK) ZNESEK, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) DEVIZNI_ZNESEK, '+
                                 'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA,' +
                                 'RACUNI_PLACILA.DATUM_PLAC, min(RACUNI_PLACILA.DATUM_UPDATE) DATUM_UPDATE,' +
                                 'REZERV_DOLOCILA.DATUM_ZAC, ' +
                                 'RACUNI_PLACILA.PARTNER_ID, ' +
                                 'PARTNER.NAZIV as PARTNER ' +
                          'FROM RACUNI_PLACILA left outer join PARTNER on RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID '+
                               ',PLACILO,REZERVACIJA,REZERV_DOLOCILA,VALUTA ' +
                          'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
                                'RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID>0 AND '+
                                'RACUNI_PLACILA.STATUS<>3 AND '+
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
                        ' group by PLACILO.ZAVEZANEC, '+
                                  'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA, '+
                                  'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA, '+
                                  'RACUNI_PLACILA.DATUM_PLAC, REZERV_DOLOCILA.DATUM_ZAC, RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV '+
                        ' having round(sum(RACUNI_PLACILA.ZNESEK),2) <> 0 '+
                        ' ORDER BY PLACILO.ZAVEZANEC, RACUNI_PLACILA.DATUM_PLAC,REZERVACIJA.NAZIV_OSEBA');
      end
      else begin
        sqlAvansi.SQL.Add(KonvertSQL.Prevedi_SQL(
                          'SELECT PLACILO.ZAVEZANEC,'+
                                 'case when min(PLACILO.TIP_PLACILO) = max(PLACILO.TIP_PLACILO) then min(PLACILO.TIP_PLACILO) else cast(null as char(20)) end Vrsta_placila, min(RACUNI_PLACILA.STEVILKA) STEVILKA,' +
                                 'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,' +
                                 'sum(RACUNI_PLACILA.ZNESEK) ZNESEK, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) DEVIZNI_ZNESEK, '+
                                 'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA,' +
                                 'RACUNI_PLACILA.DATUM_PLAC, min(RACUNI_PLACILA.DATUM_UPDATE) DATUM_UPDATE,' +
                                 'REZERV_DOLOCILA.DATUM_ZAC, ' +
                                 'RACUNI_PLACILA.PARTNER_ID, ' +
                                 'PARTNER.NAZIV as PARTNER ' +
                          'FROM RACUNI_PLACILA left outer join PARTNER on RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID '+
                               ',PLACILO,REZERVACIJA,REZERV_DOLOCILA,VALUTA ' +
                          'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
                                'RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID>0 AND '+
                                'RACUNI_PLACILA.STATUS<>3 AND '+
                                '(RACUNI_PLACILA.RACUN_ID=0 OR trunc(RACUNI_PLACILA.DATUM_PLAC) > '+FormatSQLDate(DatumOd)+') AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID AND '+
                                'REZERVACIJA.REZERVACIJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID AND '+
                                'REZERV_DOLOCILA.DOLOCILO_ID = '+
                                    '(SELECT MIN(REZERV_DOLOCILA.DOLOCILO_ID) FROM REZERV_DOLOCILA '+
                                    ' WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RACUNI_PLACILA.REZERVACIJA_ID) AND ' +
                                'RACUNI_PLACILA.DATUM_UPDATE < '+FormatSQLDate(DatumOd)+' AND ' +
                                'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+
                        ' group by PLACILO.ZAVEZANEC, '+
                                  'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA, '+
                                  'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA, '+
                                  'RACUNI_PLACILA.DATUM_PLAC, REZERV_DOLOCILA.DATUM_ZAC, RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV '+
                        ' having round(sum(RACUNI_PLACILA.ZNESEK),2) <> 0 '+
                        ' ORDER BY PLACILO.ZAVEZANEC, REZERVACIJA.NAZIV_OSEBA'));
      end;
    end

    else if rgOblika.ItemIndex = 2 then begin
      if rgKoristiAvans.ItemIndex = 0 then begin
        sqlAvansi.SQL.Add('SELECT case when min(PLACILO.ZAVEZANEC)=max(PLACILO.ZAVEZANEC) then min(PLACILO.ZAVEZANEC) else 2 end ZAVEZANEC,'+
                                 'case when min(PLACILO.TIP_PLACILO) = max(PLACILO.TIP_PLACILO) then min(PLACILO.TIP_PLACILO) else cast(null as char(20)) end Vrsta_placila, min(RACUNI_PLACILA.STEVILKA) STEVILKA,' +
                                 'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,' +
                                 'sum(RACUNI_PLACILA.ZNESEK) ZNESEK, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) DEVIZNI_ZNESEK, '+
                                 'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA,' +
                                 'RACUNI_PLACILA.DATUM_PLAC, min(RACUNI_PLACILA.DATUM_UPDATE) DATUM_UPDATE,' +
                                 'REZERV_DOLOCILA.DATUM_ZAC, ' +
                                 'RACUNI_PLACILA.PARTNER_ID, ' +
                                 'PARTNER.NAZIV as PARTNER ' +
                          'FROM RACUNI_PLACILA left outer join PARTNER on RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID '+
                               ',PLACILO,REZERVACIJA,REZERV_DOLOCILA,VALUTA ' +
                          'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
                                'RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID>0 AND '+
                                'RACUNI_PLACILA.STATUS<>3 AND '+
                                'RACUNI_PLACILA.RACUN_ID=0 AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID AND '+
                                'REZERVACIJA.REZERVACIJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID AND '+
                                'REZERV_DOLOCILA.DOLOCILO_ID = '+
                                    '(SELECT MIN(REZERV_DOLOCILA.DOLOCILO_ID) FROM REZERV_DOLOCILA '+
                                    ' WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RACUNI_PLACILA.REZERVACIJA_ID AND '+
                                           'REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(DatumOd)+' AND ' +
                                           'REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(DatumDo)+') AND ' +
                                'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+
                        ' group by RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA, '+
                                  'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA, '+
                                  'RACUNI_PLACILA.DATUM_PLAC, REZERV_DOLOCILA.DATUM_ZAC, RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV '+
                        ' having round(sum(RACUNI_PLACILA.ZNESEK),2) <> 0 '+
                        ' ORDER BY REZERVACIJA.NAZIV_OSEBA');
      end
      else if rgKoristiAvans.ItemIndex = 1 then begin
        sqlAvansi.SQL.Add('SELECT case when min(PLACILO.ZAVEZANEC)=max(PLACILO.ZAVEZANEC) then min(PLACILO.ZAVEZANEC) else 2 end ZAVEZANEC,'+
                                 'case when min(PLACILO.TIP_PLACILO) = max(PLACILO.TIP_PLACILO) then min(PLACILO.TIP_PLACILO) else cast(null as char(20)) end Vrsta_placila, min(RACUNI_PLACILA.STEVILKA) STEVILKA,' +
                                 'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,' +
                                 'sum(RACUNI_PLACILA.ZNESEK) ZNESEK, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) DEVIZNI_ZNESEK, '+
                                 'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA,' +
                                 'RACUNI_PLACILA.DATUM_PLAC, min(RACUNI_PLACILA.DATUM_UPDATE) DATUM_UPDATE,' +
                                 'REZERV_DOLOCILA.DATUM_ZAC, ' +
                                 'RACUNI_PLACILA.PARTNER_ID, ' +
                                 'PARTNER.NAZIV as PARTNER ' +
                          'FROM RACUNI_PLACILA left outer join PARTNER on RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID '+
                               ',PLACILO,REZERVACIJA,REZERV_DOLOCILA,VALUTA ' +
                          'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
                                'RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID>0 AND '+
                                'RACUNI_PLACILA.STATUS<>3 AND '+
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
                        ' group by RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA, '+
                                  'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA, '+
                                  'RACUNI_PLACILA.DATUM_PLAC, REZERV_DOLOCILA.DATUM_ZAC, RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV '+
                        ' having round(sum(RACUNI_PLACILA.ZNESEK),2) <> 0 '+
                        ' ORDER BY RACUNI_PLACILA.DATUM_PLAC,REZERVACIJA.NAZIV_OSEBA');
      end
      else begin
        sqlAvansi.SQL.Add(KonvertSQL.Prevedi_SQL(
                          'SELECT case when min(PLACILO.ZAVEZANEC)=max(PLACILO.ZAVEZANEC) then min(PLACILO.ZAVEZANEC) else 2 end ZAVEZANEC,'+
                                 'case when min(PLACILO.TIP_PLACILO) = max(PLACILO.TIP_PLACILO) then min(PLACILO.TIP_PLACILO) else cast(null as char(20)) end Vrsta_placila, min(RACUNI_PLACILA.STEVILKA) STEVILKA,' +
                                 'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,' +
                                 'sum(RACUNI_PLACILA.ZNESEK) ZNESEK, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) DEVIZNI_ZNESEK, '+
                                 'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA,' +
                                 'RACUNI_PLACILA.DATUM_PLAC, min(RACUNI_PLACILA.DATUM_UPDATE) DATUM_UPDATE,' +
                                 'REZERV_DOLOCILA.DATUM_ZAC, ' +
                                 'RACUNI_PLACILA.PARTNER_ID, ' +
                                 'PARTNER.NAZIV as PARTNER ' +
                          'FROM RACUNI_PLACILA left outer join PARTNER on RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID '+
                               ',PLACILO,REZERVACIJA,REZERV_DOLOCILA,VALUTA ' +
                          'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
                                'RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID>0 AND '+
                                'RACUNI_PLACILA.STATUS<>3 AND '+
                                '(RACUNI_PLACILA.RACUN_ID=0 OR trunc(RACUNI_PLACILA.DATUM_PLAC) > '+FormatSQLDate(DatumOd)+') AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID AND '+
                                'REZERVACIJA.REZERVACIJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID AND '+
                                'REZERV_DOLOCILA.DOLOCILO_ID = '+
                                    '(SELECT MIN(REZERV_DOLOCILA.DOLOCILO_ID) FROM REZERV_DOLOCILA '+
                                    ' WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RACUNI_PLACILA.REZERVACIJA_ID) AND ' +
                                'RACUNI_PLACILA.DATUM_UPDATE < '+FormatSQLDate(DatumOd)+' AND ' +
                                'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+
                        ' group by RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA, '+
                                  'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA, '+
                                  'RACUNI_PLACILA.DATUM_PLAC, REZERV_DOLOCILA.DATUM_ZAC, RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV '+
                        ' having round(sum(RACUNI_PLACILA.ZNESEK),2) <> 0 '+
                        ' ORDER BY REZERVACIJA.NAZIV_OSEBA'));
      end;
    end

    else begin
      if rgKoristiAvans.ItemIndex = 0 then begin
        sqlAvansi.SQL.Add('SELECT PLACILO.ZAVEZANEC,'+
                                 'PLACILO.TIP_PLACILO Vrsta_placila, RACUNI_PLACILA.STEVILKA,' +
                                 'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,' +
                                 'sum(RACUNI_PLACILA.ZNESEK) ZNESEK, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) DEVIZNI_ZNESEK, '+
                                 'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA,' +
                                 'RACUNI_PLACILA.DATUM_PLAC, RACUNI_PLACILA.DATUM_UPDATE,' +
                                 'REZERV_DOLOCILA.DATUM_ZAC, ' +
                                 'RACUNI_PLACILA.PARTNER_ID, ' +
                                 'PARTNER.NAZIV as PARTNER ' +
                          'FROM RACUNI_PLACILA left outer join PARTNER on RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID '+
                               ',PLACILO,REZERVACIJA,REZERV_DOLOCILA,VALUTA ' +
                          'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
                                'RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID>0 AND '+
                                'RACUNI_PLACILA.STATUS<>3 AND '+
                                'RACUNI_PLACILA.RACUN_ID=0 AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID AND '+
                                'REZERVACIJA.REZERVACIJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID AND '+
                                'REZERV_DOLOCILA.DOLOCILO_ID = '+
                                    '(SELECT MIN(REZERV_DOLOCILA.DOLOCILO_ID) FROM REZERV_DOLOCILA '+
                                    ' WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RACUNI_PLACILA.REZERVACIJA_ID AND '+
                                           'REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(DatumOd)+' AND ' +
                                           'REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(DatumDo)+') AND ' +
                                'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+
                        ' group by PLACILO.ZAVEZANEC,PLACILO.TIP_PLACILO, RACUNI_PLACILA.STEVILKA, '+
                                  'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA, '+
                                  'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA, '+
                                  'RACUNI_PLACILA.DATUM_PLAC, RACUNI_PLACILA.DATUM_UPDATE, REZERV_DOLOCILA.DATUM_ZAC, RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV '+
                        ' having round(sum(RACUNI_PLACILA.ZNESEK),2) <> 0 '+
                        ' ORDER BY PLACILO.ZAVEZANEC, REZERVACIJA.NAZIV_OSEBA');
      end
      else if rgKoristiAvans.ItemIndex = 1 then begin
        sqlAvansi.SQL.Add('SELECT PLACILO.ZAVEZANEC,'+
                                 'PLACILO.TIP_PLACILO Vrsta_placila, RACUNI_PLACILA.STEVILKA,' +
                                 'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,' +
                                 'sum(RACUNI_PLACILA.ZNESEK) ZNESEK, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) DEVIZNI_ZNESEK, '+
                                 'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA,' +
                                 'RACUNI_PLACILA.DATUM_PLAC, RACUNI_PLACILA.DATUM_UPDATE,' +
                                 'REZERV_DOLOCILA.DATUM_ZAC, ' +
                                 'RACUNI_PLACILA.PARTNER_ID, ' +
                                 'PARTNER.NAZIV as PARTNER ' +
                          'FROM RACUNI_PLACILA left outer join PARTNER on RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID '+
                               ',PLACILO,REZERVACIJA,REZERV_DOLOCILA,VALUTA ' +
                          'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
                                'RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID>0 AND '+
                                'RACUNI_PLACILA.STATUS<>3 AND '+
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
                        ' group by PLACILO.ZAVEZANEC,PLACILO.TIP_PLACILO, RACUNI_PLACILA.STEVILKA, '+
                                  'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA, '+
                                  'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA, '+
                                  'RACUNI_PLACILA.DATUM_PLAC, RACUNI_PLACILA.DATUM_UPDATE, REZERV_DOLOCILA.DATUM_ZAC, RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV '+
                        ' having round(sum(RACUNI_PLACILA.ZNESEK),2) <> 0 '+
                        ' ORDER BY PLACILO.ZAVEZANEC, RACUNI_PLACILA.DATUM_PLAC,REZERVACIJA.NAZIV_OSEBA');
      end
      else begin
        sqlAvansi.SQL.Add(KonvertSQL.Prevedi_SQL(
                          'SELECT PLACILO.ZAVEZANEC,'+
                                 'PLACILO.TIP_PLACILO Vrsta_placila, RACUNI_PLACILA.STEVILKA,' +
                                 'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,' +
                                 'sum(RACUNI_PLACILA.ZNESEK) ZNESEK, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) DEVIZNI_ZNESEK, '+
                                 'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA,' +
                                 'RACUNI_PLACILA.DATUM_PLAC, RACUNI_PLACILA.DATUM_UPDATE,' +
                                 'REZERV_DOLOCILA.DATUM_ZAC, ' +
                                 'RACUNI_PLACILA.PARTNER_ID, ' +
                                 'PARTNER.NAZIV as PARTNER ' +
                          'FROM RACUNI_PLACILA left outer join PARTNER on RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID '+
                               ',PLACILO,REZERVACIJA,REZERV_DOLOCILA,VALUTA ' +
                          'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
                                'RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID>0 AND '+
                                'RACUNI_PLACILA.STATUS<>3 AND '+
                                '(RACUNI_PLACILA.RACUN_ID=0 OR trunc(RACUNI_PLACILA.DATUM_PLAC) > '+FormatSQLDate(DatumOd)+') AND '+
                                'RACUNI_PLACILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID AND '+
                                'REZERVACIJA.REZERVACIJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID AND '+
                                'REZERV_DOLOCILA.DOLOCILO_ID = '+
                                    '(SELECT MIN(REZERV_DOLOCILA.DOLOCILO_ID) FROM REZERV_DOLOCILA '+
                                    ' WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RACUNI_PLACILA.REZERVACIJA_ID) AND ' +
                                'RACUNI_PLACILA.DATUM_UPDATE < '+FormatSQLDate(DatumOd)+' AND ' +
                                'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+
                        ' group by PLACILO.ZAVEZANEC,PLACILO.TIP_PLACILO, RACUNI_PLACILA.STEVILKA, '+
                                  'RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA, '+
                                  'RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA, '+
                                  'RACUNI_PLACILA.DATUM_PLAC, RACUNI_PLACILA.DATUM_UPDATE, REZERV_DOLOCILA.DATUM_ZAC, RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV '+
                        ' having round(sum(RACUNI_PLACILA.ZNESEK),2) <> 0 '+
                        ' ORDER BY PLACILO.ZAVEZANEC, REZERVACIJA.NAZIV_OSEBA'));
      end;
    end;


    sqlAvansi.Open;
    DolociZnesekSkupaj;
  end;
end;

procedure TfrmAvansi.rgKoristiAvansExit(Sender: TObject);
begin
  ActiveControl := EditDatumOd;
 { if rgKoristiAvans.ItemIndex = 0 then begin
    EditDatumOd.Enabled := false;
    EditDatumDo.Enabled := false;
    ActiveControl := grdAvansi;
    PostaviPregled(Self);
  end
  else begin
    EditDatumOd.Enabled := true;
    EditDatumDo.Enabled := true;
    ActiveControl := EditDatumOd;
  end;  }
end;

procedure TfrmAvansi.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));

    if rgKoristiAvans.ItemIndex = 2 then begin
      DatumDo := DatumOd;
      EditDatumDo.Text := DateToStr(DatumDo);
    end;

//    PostaviPregled(Self);
  end;
end;

procedure TfrmAvansi.grdAvansiEnter(Sender: TObject);
begin
  PostaviPregled(Self);
end;

procedure TfrmAvansi.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));

    if rgKoristiAvans.ItemIndex = 2 then begin
      DatumOd := DatumDo;
      EditDatumOd.Text := DateToStr(DatumOd);
    end;

//    PostaviPregled(Self);
  end;
end;

procedure TfrmAvansi.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'AVANSNI', ImeDat) then begin
        SaveToAscii(dmObracun.sqlAvansi,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(dmObracun.sqlAvansi,PotGosti_prm+'AVANSNI_RACUNI.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmAvansi.btnTiskajClick(Sender: TObject);
begin
  if SporociloPotrdi('Izpis poroèila na tiskalnik?') then
    try
      if frmIzpisAvansov = nil then begin
        frmIzpisAvansov:=TfrmIzpisAvansov.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIzpisAvansov');
        Prevedi_formo(19, frmIzpisAvansov);
      end;

      TiskajAvanse(rgKoristiAvans.ItemIndex);
    finally
      frmIzpisAvansov.Free;
      frmIzpisAvansov:=Nil;
    end;
end;

end.
