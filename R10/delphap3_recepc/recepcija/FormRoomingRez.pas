unit FormRoomingRez;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ExtCtrls, ComCtrls, Grids, DBGrids, Db, StdCtrls, Buttons, Wwdatsrc,
  Wwdbigrd, Wwdbgrid, wwdbdatetimepicker, Variants, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmRoomingRez = class(TForm)
    Panel1: TPanel;
    Splitter1: TSplitter;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    sqlProstori: TFDQuery;
    sqlProstoriTIP_PROSTOR_ID: TFloatField;
    sqlProstoriPROSTOR_ID: TFloatField;
    sqlProstoriZ: TFloatField;
    sqlProstoriR: TFloatField;
    sqlProstoriZASEDENO: TFloatField;
    sqlProstoriNADSTROPJE: TFloatField;
    sqlProstoriOPIS_LEGE: TStringField;
    sqlProstoriOPREMA: TStringField;
    sqlProstoriStatus: TStringField;
    sqlProstoriStatusR: TStringField;
    sqlProstoriZ_M: TFloatField;
    sqlProstoriZ_Z: TFloatField;
    sqlProstoriP_M: TFloatField;
    sqlProstoriP_Z: TFloatField;
    sqlProstoriR_M: TFloatField;
    sqlProstoriR_Z: TFloatField;
    sqlProstoriZAKUPLJENA: TFloatField;
    sqlProstoriBLOKIRANA: TFloatField;
    sqlProstoriProstaOd: TDateField;
    sqlProstoriProstaDo: TDateField;
    dsProstori: TwwDataSource;
    sqlP_osn: TFDQuery;
    sqlProstoriNAZIV: TStringField;
    ScrollBox1: TScrollBox;
    DBGrid1: TwwDBGrid;
    ScrollBox2: TScrollBox;
    Panel3: TPanel;
    CheckBox1: TCheckBox;
    Panel4: TPanel;
    edSearch: TEdit;
    Panel5: TPanel;
    Label1: TLabel;
    fldSearch: TEdit;
    DBGrid2: TwwDBGrid;
    BitBtn1: TBitBtn;
    Label2: TLabel;
    cbObrat: TComboBox;
    sqlRezerv: TFDQuery;
    dsRezerv: TwwDataSource;
    Panel6: TPanel;
    sqlRezervREZERVACIJA_ID: TFloatField;
    sqlRezervDOLOCILO_ID: TFloatField;
    sqlRezervSTATUS_R: TStringField;
    sqlRezervSTATUS: TStringField;
    sqlRezervNAZIV_OSEBA: TStringField;
    sqlRezervDATUM_ZAC: TDateTimeField;
    sqlRezervDATUM_KON: TDateTimeField;
    sqlRezervTIP_PROSTORA: TFloatField;
    sqlRezervNAZIV: TStringField;
    sqlRezervKOLIKO_SOB: TFloatField;
    sqlRezervKOLIKO_OSEB: TFloatField;
    sqlRezervKORISTI_OSEB: TFloatField;
    sqlRezervPROSTOR_ID: TFloatField;
    sqlRezervOSEB: TFloatField;
    sqlRezervTIP_GOST_ID: TFloatField;
    sqlRezervNAZIV_TG: TStringField;
    sqlRezervPOGODBA_ID: TFloatField;
    sqlRezervPARTNER_ID: TFloatField;
    sqlRezervOBRAT_ID: TFloatField;
    sqlRezervOPOMBA: TStringField;
    sqlRezervStat_rez: TStringField;
    sqlRezervNazivPart: TStringField;
    CheckBox2: TCheckBox;
    sqlRezervALI_ZASEDA_LEZ: TStringField;
    sqlRezervSPOL: TStringField;
    sqlRezervCNT: TFloatField;
    Label3: TLabel;
    DatumOd: TwwDBDateTimePicker;
    Label4: TLabel;
    DatumDo: TwwDBDateTimePicker;
    btnRefresh: TSpeedButton;
    SpeedButton1: TSpeedButton;
    sqlProstoriSTATUS_PROSTOR: TFloatField;
    sqlProstoriDAT_NEUPORAB_DO: TDateTimeField;
    sqlProstoriDAT_NEUPORAB_OD: TDateTimeField;
    sqlProstoriSTATUS_N: TFloatField;
    Label5: TLabel;
    procedure sqlProstoriCalcFields(DataSet: TDataSet);
    procedure CheckBox1Click(Sender: TObject);
    procedure edSearchChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure sqlRezervCalcFields(DataSet: TDataSet);
    procedure CheckBox2Click(Sender: TObject);
    procedure DBGrid2DblClick(Sender: TObject);
    procedure DBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1TitleButtonClick(Sender: TObject; AFieldName: String);
    procedure DBGrid1CalcTitleAttributes(Sender: TObject;
      AFieldName: String; AFont: TFont; ABrush: TBrush;
      var ATitleAlignment: TAlignment);
    procedure DBGrid2TitleButtonClick(Sender: TObject; AFieldName: String);
    procedure DBGrid2CalcTitleAttributes(Sender: TObject;
      AFieldName: String; AFont: TFont; ABrush: TBrush;
      var ATitleAlignment: TAlignment);
    procedure DBGrid2CalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure fldSearchChange(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure DBGrid1CalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure FormCreate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure DatumOdChange(Sender: TObject);
    procedure DatumDoChange(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure DBGrid2RowChanged(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    PObrat:Integer;
    PDatumOd,PDatumDo, SDatumOd,SDatumDo : TDateTime;
    OrderByS,OrderByR : string;
    procedure PostaviPregledSob;
    procedure PostaviPregledRezerv;
    procedure ZapisiSobo;
  public
    { Public declarations }
    procedure PostaviRooming(Obrat : Integer; DatOd,DatDo : TDateTime);
  end;

var
  frmRoomingRez: TfrmRoomingRez;

implementation

uses
  Global_params, AppGlob, DataSQL, UnitKonvertSQL, DataRezervacije, 
  UnitListeREC, DataDolocila, DialogDolocila, DialogRezervacije, DataProstori,
  RecpGlob, DataKronologija, UnitPrevod, FormStylesRcp;

{$R *.DFM}


procedure TfrmRoomingRez.PostaviRooming(Obrat : Integer; DatOd,DatDo : TDateTime);
begin
  PObrat := Obrat;
  PDatumOd := DatOd;
  PDatumDo := DatDo;
  SDatumOd := PDatumOd;
  SDatumDo := SDatumOd+1;

  cbObrat.ItemIndex := PozicijaObrata(PObrat);
  DatumOd.Date := PDatumOd;
  DatumDo.Date := PDatumDo;

  edSearch.Text := '';
  fldSearch.Text := '';

  OrderByR := 'REZERVACIJA_ID';
  OrderByS := 'PROSTOR_ID';

  PostaviPregledRezerv;
//  PostaviPregledSob;

  ActiveControl := DBGrid2;

  ShowModal;

  sqlProstori.Close;
  sqlRezerv.Close;
end;

procedure TfrmRoomingRez.PostaviPregledRezerv;
begin
  sqlRezerv.Close;

  if CheckBox2.Checked then
    sqlRezerv.SQL.Text := KonvertSQL.Prevedi_SQL(
       'SELECT REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_ID, '+
       '       REZERVACIJA.STATUS as STATUS_R, REZERV_DOLOCILA.STATUS, '+
       '       REZERV_DOLOCILA.NAZIV_OSEBA, REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON, '+
       '       REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.NAZIV, '+
       '       REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB, '+
       '       REZERV_PROSTORI.PROSTOR_ID, REZERV_PROSTORI.KOLIKO_OSEB as OSEB, '+
       '       REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as Naziv_TG, '+
       '       REZERVACIJA.POGODBA_ID, REZERVACIJA.PARTNER_ID, REZERV_DOLOCILA.OBRAT_ID, '+
       '       REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL, '+
       '       REZERV_DOLOCILA.OPOMBA, S.CNT '+
       'FROM REZERVACIJA, REZERV_DOLOCILA, REZERV_PROSTORI, TIP_PROSTOR, TIP_GOST, '+
       '     (select REZERV_PROSTORI.REZERVACIJA_ID,REZERV_PROSTORI.DOLOCILO_ID, count(1) CNT '+
       '      from REZERV_DOLOCILA,REZERV_PROSTORI '+
       '      where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
       '        AND REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID '+
       '        AND REZERV_DOLOCILA.OBRAT_ID = :Obrat '+
       '        AND REZERV_DOLOCILA.DATUM_ZAC >= :DatOd '+
       '        AND REZERV_DOLOCILA.DATUM_ZAC <= :DatDo '+
       '      group by REZERV_PROSTORI.REZERVACIJA_ID,REZERV_PROSTORI.DOLOCILO_ID) S '+
       'WHERE REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
       '  AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_PROSTORI.REZERVACIJA_ID(+) '+
       '  AND REZERV_DOLOCILA.DOLOCILO_ID = REZERV_PROSTORI.DOLOCILO_ID(+) '+
       '  AND REZERV_DOLOCILA.REZERVACIJA_ID = S.REZERVACIJA_ID(+) '+
       '  AND REZERV_DOLOCILA.DOLOCILO_ID = S.DOLOCILO_ID(+) '+
       '  AND REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID '+
       '  AND TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
       '  AND REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '+
       '  AND nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''''+
       '  AND REZERV_DOLOCILA.OBRAT_ID = :Obrat '+
       '  AND REZERV_DOLOCILA.DATUM_ZAC >= :DatOd '+
       '  AND REZERV_DOLOCILA.DATUM_ZAC <= :DatDo '+
       'ORDER BY '+OrderByR+',REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_ID')
  else
    sqlRezerv.SQL.Text := KonvertSQL.Prevedi_SQL(
       'SELECT REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_ID, '+
       '       REZERVACIJA.STATUS as STATUS_R, REZERV_DOLOCILA.STATUS, '+
       '       REZERV_DOLOCILA.NAZIV_OSEBA, REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON, '+
       '       REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.NAZIV, '+
       '       REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB, '+
       '       REZERV_PROSTORI.PROSTOR_ID, REZERV_PROSTORI.KOLIKO_OSEB as OSEB, '+
       '       REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as Naziv_TG, '+
       '       REZERVACIJA.POGODBA_ID, REZERVACIJA.PARTNER_ID, REZERV_DOLOCILA.OBRAT_ID, '+
       '       REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL, '+
       '       REZERV_DOLOCILA.OPOMBA, S.CNT '+
       'FROM REZERVACIJA, REZERV_DOLOCILA, REZERV_PROSTORI, TIP_PROSTOR, TIP_GOST, '+
       '     (select REZERV_PROSTORI.REZERVACIJA_ID,REZERV_PROSTORI.DOLOCILO_ID, count(1) CNT '+
       '      from REZERV_DOLOCILA,REZERV_PROSTORI '+
       '      where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
       '        AND REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID '+
       '        AND REZERV_DOLOCILA.OBRAT_ID = :Obrat '+
       '        AND REZERV_DOLOCILA.DATUM_ZAC >= :DatOd '+
       '        AND REZERV_DOLOCILA.DATUM_ZAC <= :DatDo '+
       '      group by REZERV_PROSTORI.REZERVACIJA_ID,REZERV_PROSTORI.DOLOCILO_ID) S '+
       'WHERE REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
       '  AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_PROSTORI.REZERVACIJA_ID(+) '+
       '  AND REZERV_DOLOCILA.DOLOCILO_ID = REZERV_PROSTORI.DOLOCILO_ID(+) '+
       '  AND REZERV_DOLOCILA.REZERVACIJA_ID = S.REZERVACIJA_ID(+) '+
       '  AND REZERV_DOLOCILA.DOLOCILO_ID = S.DOLOCILO_ID(+) '+
       '  AND REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID '+
       '  AND TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
       '  AND REZERV_DOLOCILA.KOLIKO_SOB > nvl(S.CNT,0) '+
//       '  AND REZERV_DOLOCILA.KOLIKO_SOB > (select count(1) CNT from REZERV_PROSTORI '+
//       '                                    where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
//       '                                      AND REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID) '+
       '  AND REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '+
       '  AND nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''''+
       '  AND REZERV_DOLOCILA.OBRAT_ID = :Obrat '+
       '  AND REZERV_DOLOCILA.DATUM_ZAC >= :DatOd '+
       '  AND REZERV_DOLOCILA.DATUM_ZAC <= :DatDo '+
       'ORDER BY '+OrderByR+',REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_ID');

  sqlRezerv.paramByName('Obrat').AsInteger:=PObrat;
  sqlRezerv.paramByName('DatOd').AsDateTime:=PDatumOd;
  sqlRezerv.paramByName('DatDo').AsDateTime:=PDatumDo;
  sqlRezerv.Open;
end;

procedure TfrmRoomingRez.PostaviPregledSob;
begin
  sqlProstori.Close;

  if TP_najem_prm<>0 then begin
    sqlProstori.SQL.Text := 'select TIP_PROSTOR_ID,PROSTOR_ID,NAZIV,Z,R,Zasedeno, '+
                                   'Z_M,Z_Z, P_M,P_Z, R_M,R_Z, '+
                                   'Nadstropje,Opis_Lege,Oprema,Status_prostor,Dat_neuporab_od,Dat_neuporab_do,Status_N, '+
                                   'Zakupljena, Blokirana '+
                            'from ';

    sqlProstori.SQL.Text := sqlProstori.SQL.Text + sqlP_osn.SQL.Text;

    sqlProstori.SQL.Text := sqlProstori.SQL.Text +
        ', (select ZAKUP.PROSTOR_ID as Zakupljena '+
           'from ZAKUP '+
           'where  ZAKUP.OBRAT_ID=:Obrat '+
             ' and ZAKUP.STEVILO = 1 '+
             ' and nvl(ZAKUP.PROSTOR_ID,0) <> 0 '+
             ' and ZAKUP.DATUM_OD < :DatDo '+
             ' and ZAKUP.DATUM_DO > :DatOd) Zakup, '+
         ' (select BLOKIRANE_SOBE.PROSTOR_ID as Blokirana '+
           'from BLOKIRANE_SOBE '+
           'where BLOKIRANE_SOBE.OBRAT_ID=:Obrat '+
             ' and BLOKIRANE_SOBE.VRSTA_PROSTORA=0 '+
             ' and BLOKIRANE_SOBE.DATUM_ZAC < :DatDo '+
             ' and BLOKIRANE_SOBE.DATUM_KON > :DatOd '+
             ' and ( (BLOKIRANE_SOBE.OBLIKA=0 AND BLOKIRANE_SOBE.DATUM_ZAC >= '+FormatSQLDate(Date)+') OR '+
                    '(BLOKIRANE_SOBE.OBLIKA=1) ) ) Blok '+
           ' where PROSTOR_ID = Blokirana(+)'+
           '   and PROSTOR_ID = Zakupljena(+)';
    if not CheckBox1.Checked then
      sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' and Zasedeno=0 and Zakupljena is null and Blokirana is null '+
                                                     ' and N_ZAPISOV = '+IntToStr(Trunc(SDatumDo-SDatumOd));
  end

  else if not MsSql then begin
    sqlProstori.SQL.Text := 'select TIP_PROSTOR_ID,PROSTOR_ID,NAZIV,Z,R,Zasedeno, '+
                                   'Z_M,Z_Z, P_M,P_Z, R_M,R_Z, '+
                                   'Nadstropje,Opis_Lege,Oprema,Status_prostor,Dat_neuporab_od,Dat_neuporab_do,Status_N, '+
                                   '0.0 as Zakupljena, Blokirana '+
                            'from ';

    sqlProstori.SQL.Text := sqlProstori.SQL.Text + sqlP_osn.SQL.Text;

    sqlProstori.SQL.Text := sqlProstori.SQL.Text +
        ', (select BLOKIRANE_SOBE.PROSTOR_ID as Blokirana '+
           'from BLOKIRANE_SOBE '+
           'where BLOKIRANE_SOBE.OBRAT_ID=:Obrat '+
             ' and BLOKIRANE_SOBE.VRSTA_PROSTORA=0 '+
             ' and BLOKIRANE_SOBE.DATUM_ZAC < :DatDo '+
             ' and BLOKIRANE_SOBE.DATUM_KON > :DatOd '+
             ' and ( (BLOKIRANE_SOBE.OBLIKA=0 AND BLOKIRANE_SOBE.DATUM_ZAC >= '+FormatSQLDate(Date)+') OR '+
                    '(BLOKIRANE_SOBE.OBLIKA=1) ) ) Blok '+
           ' where PROSTOR_ID = Blokirana(+)';

    if not CheckBox1.Checked then
      sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' and Zasedeno=0 and Blokirana is null ' +
                                                     ' and N_ZAPISOV = '+IntToStr(Trunc(SDatumDo-SDatumOd));
  end

  else begin
    sqlProstori.SQL.Text := 'select TIP_PROSTOR_ID,PROSTOR_ID,NAZIV,Z,R,Zasedeno, '+
                                   'Z_M,Z_Z, P_M,P_Z, R_M,R_Z, '+
                                   'Nadstropje,Opis_Lege,Oprema,Status_prostor,Dat_neuporab_od,Dat_neuporab_do,Status_N, '+
                                   '0.0 as Zakupljena, 0.0 as Blokirana '+
                            'from ';

    sqlProstori.SQL.Text := sqlProstori.SQL.Text + sqlP_osn.SQL.Text;

    if not CheckBox1.Checked then
      sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' where Zasedeno=0 ' +
                                                     ' and N_ZAPISOV = '+IntToStr(Trunc(SDatumDo-SDatumOd));
  end;

  sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' ORDER BY '+OrderByS;

  {sqlProstori.SQL.Text := KonvertSQL.Prevedi_SQL(sqlProstori.SQL.Text);}
  sqlProstori.paramByName('Obrat').AsInteger:=PObrat;
  sqlProstori.paramByName('DatOd').AsDateTime:=SDatumOd;
  sqlProstori.paramByName('DatDo').AsDateTime:=SDatumDo;
  sqlProstori.Open;
end;

procedure TfrmRoomingRez.sqlProstoriCalcFields(DataSet: TDataSet);
var
  Stavek : string;
begin
  {case sqlProstoriSTATUS_PROSTOR.AsInteger of
    0 : sqlProstoriStatus.AsString := 'Prosta';
    1 : sqlProstoriStatus.AsString := 'Zasedena';
    2 : sqlProstoriStatus.AsString := 'Neoèišèena';
    3 : sqlProstoriStatus.AsString := 'Neuporabna';
  end;}

  if sqlProstoriZ.AsInteger <> 0 then begin
    if (sqlProstoriZ_M.AsInteger<>999) AND (sqlProstoriZ_Z.AsInteger<>999) then begin
      sqlProstoriStatus.AsString := 'Zasedeno ' +
                                    IntToStr(sqlProstoriZ_M.AsInteger+sqlProstoriZ_Z.AsInteger);
      if sqlProstoriZ_M.AsInteger<>0 then
        sqlProstoriStatus.AsString := sqlProstoriStatus.AsString + 'M';
      if sqlProstoriZ_Z.AsInteger<>0 then
        sqlProstoriStatus.AsString := sqlProstoriStatus.AsString + 'Ž';
    end
    else
      sqlProstoriStatus.AsString := 'ZASEDENA';
  end;

  if sqlProstoriR.AsInteger <> 0 then begin
    if (sqlProstoriP_M.AsInteger<>999) AND (sqlProstoriP_Z.AsInteger<>999) AND
       (sqlProstoriR_M.AsInteger<>999) AND (sqlProstoriR_Z.AsInteger<>999) then begin
      sqlProstoriStatusR.AsString := 'Rezervirano ' +
                                     IntToStr(sqlProstoriP_M.AsInteger+sqlProstoriP_Z.AsInteger+
                                              sqlProstoriR_M.AsInteger+sqlProstoriR_Z.AsInteger);
      if (sqlProstoriP_M.AsInteger<>0) OR (sqlProstoriR_M.AsInteger<>0) then
        sqlProstoriStatusR.AsString := sqlProstoriStatusR.AsString + 'M';
      if (sqlProstoriP_Z.AsInteger<>0) OR (sqlProstoriR_Z.AsInteger<>0) then
        sqlProstoriStatusR.AsString := sqlProstoriStatusR.AsString + 'Ž';
    end
    else
      sqlProstoriStatusR.AsString := 'REZERVIRANA';

  end;

  if (sqlProstoriStatusR.AsString = '') AND (sqlProstoriZAKUPLJENA.AsInteger <> 0) then
    sqlProstoriStatusR.AsString := 'ZAKUPLJENA'
  else if (sqlProstoriStatusR.AsString = '') AND (sqlProstoriBLOKIRANA.AsInteger <> 0) then
    sqlProstoriStatusR.AsString := 'BLOKIRANA';

  if sqlProstoriSTATUS_PROSTOR.AsInteger = 3 then begin
    sqlProstoriStatus.AsString := 'NEUPORABNA';
    sqlProstoriProstaOd.AsDateTime := sqlProstoriDAT_NEUPORAB_DO.AsDateTime;
  end
  else if sqlProstoriZASEDENO.AsInteger = 0 then begin
    try
      Stavek := 'SELECT MIN(D1) as D1, MAX(D2) as D2 from ( '+
                ' SELECT NVL(Max(DATUM)+1,'+FormatSQLDate(Date)+') as D1, To_date(null) as D2 '+
                ' FROM INVERTI '+
                ' WHERE INVERTI.OBRAT_ID = '+IntToStr(PObrat) +
                  ' AND INVERTI.TIP_PROSTOR_ID = '+IntToStr(sqlProstoriTIP_PROSTOR_ID.AsInteger) +
                  ' AND INVERTI.PROSTOR_ID = '+IntToStr(sqlProstoriPROSTOR_ID.AsInteger) +
                  ' AND INVERTI.DATUM < '+FormatSQLDate(SDatumOd) +
                  ' AND (INVERTI.ZASEDENO+INVERTI.REZERVIRANO+INVERTI.POTRJENO) <> 0 '+
                ' union all ' +
                ' SELECT To_date(null) as D1, NVL(Min(DATUM),'+FormatSQLDate(SDatumOd)+') as D2 '+
                ' FROM INVERTI '+
                ' WHERE INVERTI.OBRAT_ID = '+IntToStr(PObrat) +
                  ' AND INVERTI.TIP_PROSTOR_ID = '+IntToStr(sqlProstoriTIP_PROSTOR_ID.AsInteger) +
                  ' AND INVERTI.PROSTOR_ID = '+IntToStr(sqlProstoriPROSTOR_ID.AsInteger) +
                  ' AND INVERTI.DATUM >= '+FormatSQLDate(SDatumDo) +
                  ' AND (INVERTI.ZASEDENO+INVERTI.REZERVIRANO+INVERTI.POTRJENO) <> 0 ) ';

      dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek),'dbRecepc');

      if not dmSQL.Prazno then begin
        if dmSQL.SQL.FieldByName('D1').AsDateTime >= Date then
          sqlProstoriProstaOd.AsDateTime := dmSQL.SQL.FieldByName('D1').AsDateTime
        else
          sqlProstoriProstaOd.AsDateTime := Date;

        if dmSQL.SQL.FieldByName('D2').AsDateTime <> SDatumOd then
          sqlProstoriProstaDo.AsDateTime := dmSQL.SQL.FieldByName('D2').AsDateTime;
      end;
    except
    end;
  end;

  if (sqlProstoriSTATUS_N.AsInteger = 3) AND (sqlProstoriSTATUS_PROSTOR.AsInteger <> 3) then begin
    if (sqlProstoriProstaDo.AsDateTime=0) OR (sqlProstoriProstaDo.AsDateTime > sqlProstoriDAT_NEUPORAB_OD.AsDateTime) then
          sqlProstoriProstaDo.AsDateTime := sqlProstoriDAT_NEUPORAB_OD.AsDateTime;
  end;
end;

procedure TfrmRoomingRez.CheckBox1Click(Sender: TObject);
begin
  PostaviPregledSob;
end;

procedure TfrmRoomingRez.edSearchChange(Sender: TObject);
begin
  if Trim(edSearch.Text)='' then Exit;
  sqlProstori.Locate('PROSTOR_ID',StrToIntDef(Trim(edSearch.Text),0),[]);
end;

procedure TfrmRoomingRez.fldSearchChange(Sender: TObject);
begin
  if Trim(fldSearch.Text)='' then Exit;

  if IsNumber(fldSearch.Text) then
    sqlRezerv.Locate('REZERVACIJA_ID',StrToIntDef(Trim(fldSearch.Text),0),[])
  else
    if not sqlRezerv.Locate('NAZIV_OSEBA',AnsiUpperCase(fldSearch.Text),[loPartialKey]) then
      fldSearch.Text := '';
end;

procedure TfrmRoomingRez.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      Close;
      Key := 0;
    end;
  end;
end;

procedure TfrmRoomingRez.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if (ActiveControl=DBGrid2) AND
     (Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü']) then
    begin
      fldSearch.Text := fldSearch.Text+Key;
      Key := #0;
    end
  else if (ActiveControl=DBGrid1) AND (Length(edSearch.Text)<6) and (Key in ['0'..'9']) then
    begin
      edSearch.Text := edSearch.Text+Key;
      Key := #0;
    end
  else if Key = #8 then { del }
    begin
      if edSearch.Text<>'' then
        edSearch.Text := '';
      if fldSearch.Text<>'' then
        fldSearch.Text := '';
      Key := #0;
    end;
end;

procedure TfrmRoomingRez.sqlRezervCalcFields(DataSet: TDataSet);
begin
  if sqlRezervPARTNER_ID.AsInteger>0 then
    sqlRezervNazivPart.AsString := NazivPartnerja(sqlRezervPARTNER_ID.AsInteger);


  if sqlRezervSTATUS_R.AsString = 'N' then
    DataSet['Stat_Rez'] := 'Nepot'
  else if sqlRezervSTATUS_R.AsString = 'P' then
    DataSet['Stat_Rez'] := 'Pot'
  else if sqlRezervSTATUS_R.AsString = 'A' then begin
    if Recepcija_prm='LARIX' then
      DataSet['Stat_Rez'] := 'Sem'
    else
      DataSet['Stat_Rez'] := 'Pog'
  end
  else if sqlRezervSTATUS_R.AsString = 'I' then
    DataSet['Stat_Rez'] := 'Info'
  else if sqlRezervSTATUS_R.AsString = 'O' then
    DataSet['Stat_Rez'] := 'Opcija'
  else if sqlRezervSTATUS_R.AsString = 'U' then
    DataSet['Stat_Rez'] := 'Ponud'
  else if sqlRezervSTATUS_R.AsString = 'Z' then
    DataSet['Stat_Rez'] := 'NAPOT'
  else
    DataSet['Stat_Rez'] := sqlRezervSTATUS_R.AsString;
end;

procedure TfrmRoomingRez.CheckBox2Click(Sender: TObject);
begin
  PostaviPregledRezerv;
end;

procedure TfrmRoomingRez.DBGrid2DblClick(Sender: TObject);
var
  R_id,D_id : LongInt;
begin
  R_id := sqlRezervREZERVACIJA_ID.AsInteger;
  D_id := sqlRezervDOLOCILO_ID.AsInteger;

  with dmGlaveRezervacij,dmDolocila do begin

    AktivnaRezerv := R_id;
    tblGlaveRezervacij.Close;
    tblGlaveRezervacij.Open;

    if tblGlaveRezervacijREZERVACIJA_ID.AsInteger = R_id then begin
      tblDolocila.CancelRange;
      if tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID',VarArrayOf([R_id,D_id]),[]) then begin

        {dlgRezervacije.Spreminjanje;}
        dlgDolocila.Spreminjanje;
        PostaviPregledRezerv;
//        PostaviPregledSob;
        sqlRezerv.Locate('REZERVACIJA_ID;DOLOCILO_ID',VarArrayOf([R_id,D_id]),[]);

      end;
    end;
  end;
end;

procedure TfrmRoomingRez.DBGrid2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  R_id : LongInt;
begin
  case Key of
    VK_RETURN : begin
                  R_id := sqlRezervREZERVACIJA_ID.AsInteger;
                  dmGlaveRezervacij.AktivnaRezerv := R_id;
                  dmGlaveRezervacij.tblGlaveRezervacij.Close;
                  dmGlaveRezervacij.tblGlaveRezervacij.Open;

                  if dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger = R_id then begin
                    dmGlaveRezervacij.IzNapotnice := false;
                    dmGlaveRezervacij.TekociStatus := '';

//                    if(RezervacijeNovaForma_prm)
//                    then dlgRezervacijeNovo.Spreminjanje
//                    else
                    dlgRezervacije.Spreminjanje;

                    PostaviPregledRezerv;
//                    PostaviPregledSob;
                    sqlRezerv.Locate('REZERVACIJA_ID',R_id,[]);
                  end;
                end;
  end;
end;

procedure TfrmRoomingRez.ZapisiSobo;
var
  R_id,D_id,Dosn_id : LongInt;
  Dat_zac, Dat_kon : TDateTime;
  TipSobeRez,TipSobe,Soba, KolikoSob,KolikoOseb, TipGosta : Integer;
  ImeGosta,Tekst : string;


  function ObstajaDolocilo : boolean;
  var  dmSQL1:TdmSql;
  begin
    dmSQL1:=TdmSql.Create(self);
    Result := false;

    dmSQL1.Query('select DOLOCILO_ID from REZERV_DOLOCILA '+
                ' where TIP_PROSTORA = '+IntToStr(TipSobe)+
                   ' and OBRAT_ID = '+IntToStr(PObrat)+
                   ' and DATUM_ZAC = '+FormatSQLDate(Dat_zac)+
                   ' and DATUM_KON = '+FormatSQLDate(Dat_kon)+
                   ' and TIP_GOST_ID = '+IntToStr(TipGosta)+
                   ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''''+
                   ' and REZERVACIJA_ID = '+IntToStr(R_id), 'dbRecepc');

    if (not dmSQL1.Prazno) AND (dmSQL1.SQL.FieldByName('DOLOCILO_ID').AsInteger<>0) then begin

      Result := true;

      repeat
        D_id := dmSQL1.SQL.FieldByName('DOLOCILO_ID').AsInteger;

        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select count(1) CNT from ( '+
                    'select VRSTA_STORITVE, STORITEV_ID, CENIK_AI, OBLIKA_STORITVE, KOLICINA '+
                    'from REZERV_STORITVE '+
                    ' where REZERVACIJA_ID = '+IntToStr(R_id)+
                    '   and DOLOCILO_ID = '+IntToStr(Dosn_id)+
                    ' union all '+
                    'select VRSTA_STORITVE, STORITEV_ID, CENIK_AI, OBLIKA_STORITVE, KOLICINA '+
                    'from REZERV_STORITVE '+
                    ' where REZERVACIJA_ID = '+IntToStr(R_id)+
                    '   and DOLOCILO_ID = '+IntToStr(D_id)+
                    ') a '+
                    'group by VRSTA_STORITVE, STORITEV_ID, CENIK_AI, OBLIKA_STORITVE, KOLICINA '+
                    'having count(1) = 1'), 'dbRecepc');

        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger=1) then
          Result := false
        else
          Result := true;

        if not Result then
          dmSQL1.SQL.Next;

      until dmSQL1.SQL.EOF or Result;

    end;

    dmSQL1.Free;
    dmSQL1:=Nil;
  end;


  procedure ZapisiSoboDolocila;
  var
    Napaka, Prosto_L, M_Z, KolikoR_S,KolikoP_S,KolikoR_O,KolikoP_O, K_oseb :Integer;

    procedure ZapisiKronologijo;
    begin
        dmKronologija.VpisiKronologijo(PObrat,AppGlob.Uporabnik,Now,
                         'VPIS SOBE REZERVACIJE   - REZ:'+
                         IntToStr(R_id)+'/'+IntToStr(D_id)+
                         ' - '  + ImeGosta+
                         ' soba:'+ IntToStr(Soba));
    end;

  begin
    try

      if sqlRezervALI_ZASEDA_LEZ.AsString<>'D' then
        M_Z := $FF
      else if sqlRezervSPOL.AsString = 'M' then
        M_Z := 0
      else
        M_Z := 1;

      if (sqlRezervSTATUS_R.AsString = 'P') OR (sqlRezervSTATUS_R.AsString = 'A') then begin
        KolikoR_S := 0;
        KolikoP_S := KolikoSob;
        KolikoR_O := 0;
        KolikoP_O := KolikoOseb;
      end
      else begin
        KolikoR_S := KolikoSob;
        KolikoP_S := 0;
        KolikoR_O := KolikoOseb;
        KolikoP_O := 0;
      end;


      if Invert_Prosto(PObrat,0,TipSobe,Soba, 0, Dat_zac, Dat_kon,
                       1, { operacija zasedanja }
                       1, { koliko oseb - probamo samo za eno }
                       M_Z, Napaka, Prosto_L) then begin


        if (TipSobeRez <> TipSobe) AND (sqlRezervKOLIKO_SOB.AsInteger > 1) then begin

          if (sqlRezervKOLIKO_OSEB.AsInteger - KolikoOseb) < (sqlRezervKOLIKO_SOB.AsInteger-KolikoSob) then
            K_oseb := sqlRezervKOLIKO_SOB.AsInteger-KolikoSob
          else
            K_oseb := sqlRezervKOLIKO_OSEB.AsInteger - KolikoOseb;

          dmsql.exec('update REZERV_DOLOCILA set KOLIKO_SOB = KOLIKO_SOB - '+IntToStr(KolikoSob)+
                                              ', KOLIKO_OSEB = '+IntToStr(K_Oseb)+
                     ' where REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(D_id)+
                       ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(R_id), 'dbRecepc');

          dmsql.Exec(KonvertSQL.Prevedi_SQL(
                     'update REZERV_STORITVE_DNEVNI set KOLICINA = '+IntToStr(K_oseb)+
                                                     ', KOLIKO_Z = case when substr(OBROKI,1,1)<>''0'' then '+IntToStr(K_oseb)+' else 0 end '+
                                                     ', KOLIKO_K = case when substr(OBROKI,2,1)<>''0'' then '+IntToStr(K_oseb)+' else 0 end '+
                                                     ', KOLIKO_V = case when substr(OBROKI,3,1)<>''0'' then '+IntToStr(K_oseb)+' else 0 end '+
                      ' where VRSTA_STORITVE in (3) '+
                        ' and REZERVACIJA_ID = '+IntToStr(R_id)+
                        ' and DOLOCILO_ID = '+IntToStr(D_id)), 'dbRecepc');

          Dosn_id := D_id;

          if ObstajaDolocilo then begin
            dmsql.exec('update REZERV_DOLOCILA set KOLIKO_SOB = KOLIKO_SOB + '+IntToStr(KolikoSob)+
                                                ', KOLIKO_OSEB = KOLIKO_OSEB + '+IntToStr(KolikoOseb)+
                       ' where REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(D_id)+
                         ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(R_id), 'dbRecepc');

            dmsql.Exec(KonvertSQL.Prevedi_SQL(
             'update REZERV_STORITVE_DNEVNI set KOLICINA = KOLICINA + '+IntToStr(KolikoOseb)+
                                             ', KOLIKO_Z = KOLIKO_Z + case when substr(OBROKI,1,1)<>''0'' then '+IntToStr(KolikoOseb)+' else 0 end '+
                                             ', KOLIKO_K = KOLIKO_K + case when substr(OBROKI,2,1)<>''0'' then '+IntToStr(KolikoOseb)+' else 0 end '+
                                             ', KOLIKO_V = KOLIKO_V + case when substr(OBROKI,3,1)<>''0'' then '+IntToStr(KolikoOseb)+' else 0 end '+
              ' where VRSTA_STORITVE in (3) '+
                ' and REZERVACIJA_ID = '+IntToStr(R_id)+
                ' and DOLOCILO_ID = '+IntToStr(D_id)), 'dbRecepc');

          end
          else begin
            dmSQL.Query('select Max(DOLOCILO_ID) as DOLOCILO_ID from REZERV_DOLOCILA '+
                        ' where REZERVACIJA_ID = '+IntToStr(R_id), 'dbRecepc');
            if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger<>0) then
              D_id := dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger + 1
            else
              D_id := D_id + 1;

            dmsql.exec('INSERT INTO REZERV_DOLOCILA '+
                          '( REZERVACIJA_ID, DOLOCILO_ID, OBRAT_ID, DATUM_ZAC, DATUM_KON, '+
                          '  PARTNER_ID, POGODBA_ID, GOST_ID, NAZIV_OSEBA, ALI_ZASEDA_LEZ, VRSTA_PROSTORA, TIP_PROSTORA, '+
                          '  KOLIKO_SOB, KOLIKO_OSEB, KORISTI_OSEB, TIP_OBROK_P, TIP_OBROK_O, TIP_GOST_ID, '+
                          '  POPUST_ZNES, POP_VALUTA_ID, AKONTACIJA, AKONT_VALUTA_ID, DATUM_AKONT, TIP_PLACILO_ID, '+
                          '  OSEBA_ID, OPOMBA, STATUS, SPOL, DATUM_UPDATE, TIP_PROGRAM_ID, DRZAVA_ID, OBROKI, OPOMBA_G, OPOMBA_Z, '+
                          '  URA_PRIHODA, DIETA, FLAMBE, '+
                          '  KOLIKO_OTROK,KOLIKO_OTROK_1,KOLIKO_OTROK_2,POPUST_ID,POPUST_PROC,POPUST_ID_1,POPUST_PROC_1,POPUST_ID_2,POPUST_PROC_2, '+
                          '  TIP_PK_ID, OPOMBA2, OPOMBA_Z2, NAC_OBR_TT, NAC_OBR_PRIJAVNINA, STATUS_GOSTA, POPUST_ZNES_1, POPUST_ZNES_2, NAR_PARTNER_ID, DATUM_CREATE ) '+
                          '( select REZERVACIJA_ID, '+IntToStr(D_id)+', OBRAT_ID, DATUM_ZAC, DATUM_KON, '+
                          '         PARTNER_ID, POGODBA_ID, GOST_ID, NAZIV_OSEBA, ALI_ZASEDA_LEZ, VRSTA_PROSTORA, '+IntToStr(TipSobe)+', '+
                          '         '+IntToStr(KolikoSob)+', '+IntToStr(KolikoOseb)+', '+IntToStr(0)+', TIP_OBROK_P, TIP_OBROK_O, TIP_GOST_ID, '+
                          '         POPUST_ZNES, POP_VALUTA_ID, AKONTACIJA, AKONT_VALUTA_ID, DATUM_AKONT, TIP_PLACILO_ID, '+
                          '         OSEBA_ID, OPOMBA, STATUS, SPOL, DATUM_UPDATE, TIP_PROGRAM_ID, DRZAVA_ID, OBROKI, OPOMBA_G, OPOMBA_Z, '+
                          '         URA_PRIHODA, DIETA, FLAMBE, '+
                          '         KOLIKO_OTROK,KOLIKO_OTROK_1,KOLIKO_OTROK_2,POPUST_ID,POPUST_PROC,POPUST_ID_1,POPUST_PROC_1,POPUST_ID_2,POPUST_PROC_2, '+
                          '         TIP_PK_ID, OPOMBA2, OPOMBA_Z2, NAC_OBR_TT, NAC_OBR_PRIJAVNINA, STATUS_GOSTA, POPUST_ZNES_1, POPUST_ZNES_2, NAR_PARTNER_ID, DATUM_CREATE '+
                          '  from REZERV_DOLOCILA '+
                          '  where REZERVACIJA_ID = '+IntToStr(R_id)+
                          '    and DOLOCILO_ID = '+IntToStr(Dosn_id)+ ')', 'dbRecepc');

            dmsql.exec('INSERT INTO REZERV_STORITVE '+
                          '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                          '  DATUM_UPDATE, POGODBA_ID, VALUTA_ID, AG_POPUST_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                          '  KOLICINA, NAC_OBR_STORITEV, PLACNIK, OBRAT_ID ) '+
                          '( SELECT REZERVACIJA_ID, '+IntToStr(D_id)+', VRSTA_STORITVE, STORITEV_ID, '+
                          '         DATUM_UPDATE, POGODBA_ID, VALUTA_ID, AG_POPUST_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                          '         KOLICINA, NAC_OBR_STORITEV, PLACNIK, OBRAT_ID '+
                          '  FROM REZERV_STORITVE '+
                          '  where REZERVACIJA_ID = '+IntToStr(R_id)+
                          '    and DOLOCILO_ID = '+IntToStr(Dosn_id)+ ')', 'dbRecepc');

            try
              dmsql.exec(KonvertSQL.Prevedi_SQL(
                         'INSERT INTO REZERV_STORITVE_DNEVNI '+
                            '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                            '  POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                            '  KOLICINA, FIKSNA_CENA, PLACNIK, OBRAT_ID, '+
                            '  ID_PROFIL, OPIS_PROFIL, DATUM, NAC_OBR_STORITEV, OBROKI, KUHINJA_ID,KUHINJA_ID_K,KUHINJA_ID_V, KOLIKO_Z,KOLIKO_K,KOLIKO_V) '+
                            '( SELECT REZERVACIJA_ID, '+IntToStr(D_id)+', VRSTA_STORITVE, STORITEV_ID, '+
                            '         POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                                      IntToStr(KolikoOseb)+', FIKSNA_CENA, PLACNIK, OBRAT_ID, '+
                            '         ID_PROFIL, OPIS_PROFIL, DATUM, NAC_OBR_STORITEV, OBROKI, KUHINJA_ID,KUHINJA_ID_K,KUHINJA_ID_V, '+
                            '         case when substr(OBROKI,1,1)<>''0'' then '+IntToStr(KolikoOseb)+' else 0 end, '+
                            '         case when substr(OBROKI,2,1)<>''0'' then '+IntToStr(KolikoOseb)+' else 0 end, '+
                            '         case when substr(OBROKI,3,1)<>''0'' then '+IntToStr(KolikoOseb)+' else 0 end '+
                            '  FROM REZERV_STORITVE_DNEVNI '+
                            '  where REZERVACIJA_ID = '+IntToStr(R_id)+
                            '    and DOLOCILO_ID = '+IntToStr(Dosn_id)+ ')'), 'dbRecepc');
            except
              on E:exception do begin
                dmKronologija.VpisiKronologijo(0,AppGlob.Uporabnik,Now,
                             'NAPAKA SPREMEMBA (Rooming) REZERV_STORITVE_DNEVNI - REZ:'+
                             IntToStr(R_id)+'/'+
                             IntToStr(Dosn_id)+'-->'+
                             IntToStr(D_id)+ ' - ' + E.message);
              end;
            end;


          end;

          dmsql.Exec('INSERT INTO REZERV_PROSTORI '+
                           '(REZERVACIJA_ID,DOLOCILO_ID,VRSTA_PROSTORA,TIP_PROSTOR_ID,PROSTOR_ID,'+
                            'KOLIKO_OSEB,KORISTI_OSEB,'+
                            'DATUM_UPDATE,GOST_ID,NAZIV_OSEBA,FIKSIRANA) '+
                     'VALUES ('+IntToStr(R_id)+','+
                                IntToStr(D_id)+',0,'+
                                IntToStr(TipSobe)+','+
                                IntToStr(Soba)+','+
                                IntToStr(KolikoOseb)+','+
                                '0,null,null,'+
                                ''''+ImeGosta+''''+',null)','dbRecepc');

          Invert_Zasedi(PObrat,0,TipSobeRez,0, Dat_zac, Dat_kon,
                        0, { operacija od odzasedanja }
                        KolikoR_S,KolikoP_S,
                        M_Z);
          Invert_Zasedi(PObrat,0,TipSobe,0, Dat_zac, Dat_kon,
                        1, { operacija zasedanja }
                        KolikoR_S,KolikoP_S,
                        M_Z);
          Invert_Zasedi(PObrat,0,TipSobe,Soba, Dat_zac, Dat_kon,
                        1, { operacija zasedanja }
                        KolikoR_O,KolikoP_O,
                        M_Z);
          ZapisiKronologijo;
        end
        else if (TipSobeRez <> TipSobe) then begin

          dmsql.exec('update REZERV_DOLOCILA set TIP_PROSTORA = '+IntToStr(TipSobe)+
                     ' where REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(D_id)+
                       ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(R_id), 'dbRecepc');

          dmsql.Exec('INSERT INTO REZERV_PROSTORI '+
                           '(REZERVACIJA_ID,DOLOCILO_ID,VRSTA_PROSTORA,TIP_PROSTOR_ID,PROSTOR_ID,'+
                            'KOLIKO_OSEB,KORISTI_OSEB,'+
                            'DATUM_UPDATE,GOST_ID,NAZIV_OSEBA,FIKSIRANA) '+
                     'VALUES ('+IntToStr(R_id)+','+
                                IntToStr(D_id)+',0,'+
                                IntToStr(TipSobe)+','+
                                IntToStr(Soba)+','+
                                IntToStr(KolikoOseb)+','+
                                '0,null,null,'+
                                ''''+ImeGosta+''''+',null)','dbRecepc');

          Invert_Zasedi(PObrat,0,TipSobeRez,0, Dat_zac, Dat_kon,
                        0, { operacija od odzasedanja }
                        KolikoR_S,KolikoP_S,
                        M_Z);
          Invert_Zasedi(PObrat,0,TipSobe,0, Dat_zac, Dat_kon,
                        1, { operacija zasedanja }
                        KolikoR_S,KolikoP_S,
                        M_Z);
          Invert_Zasedi(PObrat,0,TipSobe,Soba, Dat_zac, Dat_kon,
                        1, { operacija zasedanja }
                        KolikoR_O,KolikoP_O,
                        M_Z);
          ZapisiKronologijo;
        end
        else begin
          dmsql.Exec('INSERT INTO REZERV_PROSTORI '+
                           '(REZERVACIJA_ID,DOLOCILO_ID,VRSTA_PROSTORA,TIP_PROSTOR_ID,PROSTOR_ID,'+
                            'KOLIKO_OSEB,KORISTI_OSEB,'+
                            'DATUM_UPDATE,GOST_ID,NAZIV_OSEBA,FIKSIRANA) '+
                     'VALUES ('+IntToStr(R_id)+','+
                                IntToStr(D_id)+',0,'+
                                IntToStr(TipSobe)+','+
                                IntToStr(Soba)+','+
                                IntToStr(KolikoOseb)+','+
                                '0,null,null,'+
                                ''''+ImeGosta+''''+',null)','dbRecepc');

          Invert_Zasedi(PObrat,0,TipSobe,Soba, Dat_zac, Dat_kon,
                        1, { operacija zasedanja }
                        KolikoR_O,KolikoP_O,
                        M_Z);
          ZapisiKronologijo;
        end;
      end
      else begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('Sobe ')+IntToStr(Soba)+PrevedenTekst(' nije moguèe rezervisati !')
        else
          Tekst := PrevedenTekst('Sobe ')+IntToStr(Soba)+PrevedenTekst(' ni možno rezervirati !');
        MessageDlg(Tekst,mtError,[mbOk],0);
      end;


    except
      MessageDlg(PrevedenTekst('Napaka v postopku'),mtError,[mbOk],0);
    end;
  end;

  function SobaJeNeuporabne : boolean;
  begin
    Result := false;

    try
      with dmDolocila do
        dmSQL.Query('select PROSTOR_ID from PROSTOR ' +
                     'where PROSTOR_ID = '+IntToStr(Soba) +
                      ' and OBRAT_ID = '+IntToStr(sqlRezervOBRAT_ID.AsInteger) +
                      ' and STATUS_N = 3 '+
                      ' and DAT_NEUPORAB_OD < '+FormatSQLDate(sqlRezervDATUM_KON.AsDateTime) +
                      ' and DAT_NEUPORAB_DO > '+FormatSQLDate(sqlRezervDATUM_ZAC.AsDateTime) +
                    ' union '+
                    'select PROSTOR_ID from PROSTOR_STANJE ' +
                     'where PROSTOR_ID = '+IntToStr(Soba) +
                      ' and OBRAT_ID = '+IntToStr(sqlRezervOBRAT_ID.AsInteger) +
                      ' and STATUS = 3 '+
                      ' and DATUM_OD < '+FormatSQLDate(sqlRezervDATUM_KON.AsDateTime) +
                      ' and DATUM_DO > '+FormatSQLDate(sqlRezervDATUM_ZAC.AsDateTime), 'dbRecepc');

      Result := (not dmSQL.Prazno) AND
                (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger = Soba);

    except
    end;
  end;


begin
  R_id := sqlRezervREZERVACIJA_ID.AsInteger;
  D_id := sqlRezervDOLOCILO_ID.AsInteger;

  TipSobeRez := sqlRezervTIP_PROSTORA.AsInteger;
  TipSobe := sqlProstoriTIP_PROSTOR_ID.AsInteger;
  Soba    := sqlProstoriPROSTOR_ID.AsInteger;
  TipGosta := sqlRezervTIP_GOST_ID.AsInteger;

  if sqlRezervKOLIKO_SOB.AsInteger > 1 then begin
    KolikoSob := 1;
    if Round(sqlRezervKOLIKO_OSEB.AsInteger/sqlRezervKOLIKO_SOB.AsInteger) >= 1 then
      KolikoOseb := Round(sqlRezervKOLIKO_OSEB.AsInteger/sqlRezervKOLIKO_SOB.AsInteger)
    else
      KolikoOseb := 2;
  end
  else begin
    KolikoSob := sqlRezervKOLIKO_SOB.AsInteger;
    KolikoOseb := sqlRezervKOLIKO_OSEB.AsInteger;
  end;

  ImeGosta := sqlRezervNAZIV_OSEBA.AsString;

  Dat_zac := sqlRezervDATUM_ZAC.AsDateTime;
  Dat_kon := sqlRezervDATUM_KON.AsDateTime;


  if sqlRezervKOLIKO_SOB.AsInteger <= sqlRezervCNT.AsInteger then begin
    if Prevedi_prm then
      Tekst := 'Sve sobe u rezervaciji su stavljene! Nastavak nije dozvoljen!'
    else
      Tekst := 'Vse sobe v rezervaciji so podane! Nadaljevanje ni možno!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Exit;
  end;

  if SobaJeNeuporabne then begin
    if Prevedi_prm then
      Tekst := PrevedenTekst('Soba ')+IntToStr(Soba)+PrevedenTekst(' je u odabranom razdoblju neupotrebljiva!')
    else
      Tekst := PrevedenTekst('Soba ')+IntToStr(Soba)+PrevedenTekst(' je v izbranem obdobju neuporabna!');

    Application.MessageBox(PChar(Tekst), PChar(PrevedenTekst('Napaka')),
                            MB_ICONHAND+MB_OK);
    Exit;
  end;

  if (TipSobeRez <> TipSobe) then begin
    if Prevedi_prm then
      Tekst := PrevedenTekst('Upis sobe u rezervacijo ')+IntToStr(R_id)+
               '  - ' + Trim(ImeGosta)+#13#13+
               PrevedenTekst('Tip ')+IntToStr(TipSobeRez)+' / '+NazivTipaSobe(TipSobeRez)+' ==> '+
                      IntToStr(TipSobe)+      ' / '+NazivTipaSobe(TipSobe)+#13#13+
               PrevedenTekst('Soba ')+IntToStr(Soba)+#13#13#13+
               PrevedenTekst('Potvrdi upis sobe!')
    else
      Tekst := PrevedenTekst('Zapisovanje sobe v rezervacijo ')+IntToStr(R_id)+
               '  - ' + Trim(ImeGosta)+#13#13+
               PrevedenTekst('Tip ')+IntToStr(TipSobeRez)+' / '+NazivTipaSobe(TipSobeRez)+' ==> '+
                      IntToStr(TipSobe)+      ' / '+NazivTipaSobe(TipSobe)+#13#13+
               PrevedenTekst('Soba ')+IntToStr(Soba)+#13#13#13+
               PrevedenTekst('Potrdi vpis sobe!');
  end
  else begin
    if Prevedi_prm then
      Tekst := PrevedenTekst('Upis sobe u rezervacijo ')+IntToStr(R_id)+
               '  - ' + Trim(ImeGosta)+#13#13+
               PrevedenTekst('Soba ')+IntToStr(Soba)+#13#13#13+
               PrevedenTekst('Potvrdi upis sobe!')
    else
      Tekst := PrevedenTekst('Zapisovanje sobe v rezervacijo ')+IntToStr(R_id)+
               '  - ' + Trim(ImeGosta)+#13#13+
               PrevedenTekst('Soba ')+IntToStr(Soba)+#13#13#13+
               PrevedenTekst('Potrdi vpis sobe!');
  end;

  if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
    ZapisiSoboDolocila;

    PostaviPregledRezerv;
//    PostaviPregledSob;
    sqlRezerv.Locate('REZERVACIJA_ID;DOLOCILO_ID',VarArrayOf([R_id,D_id]),[]);
    sqlProstori.Locate('PROSTOR_ID',Soba,[loPartialKey]);
  end;
end;

procedure TfrmRoomingRez.DBGrid1DblClick(Sender: TObject);
begin
  ZapisiSobo;
end;

procedure TfrmRoomingRez.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_RETURN : ZapisiSobo;
  end;
end;

procedure TfrmRoomingRez.DBGrid1TitleButtonClick(Sender: TObject;
  AFieldName: String);
var
  Id1 : LongInt;
begin
  if (AFieldName='PROSTOR_ID') OR (AFieldName='NAZIV') then begin

    Id1 := sqlRezervPROSTOR_ID.AsInteger;
    if AFieldName='NAZIV' then
      OrderByS := 'TIP_PROSTOR_ID,PROSTOR_ID'
    else
      OrderByS := AFieldName;

    PostaviPregledSob;
    sqlProstori.Locate('PROSTOR_ID',Id1,[]);
  end;
end;

procedure TfrmRoomingRez.DBGrid1CalcTitleAttributes(Sender: TObject;
  AFieldName: String; AFont: TFont; ABrush: TBrush;
  var ATitleAlignment: TAlignment);
begin
  if (AFieldName=OrderByS) OR
     ((AFieldName='NAZIV') AND (OrderByS='TIP_PROSTOR_ID,PROSTOR_ID')) then
    AFont.Style := [fsBold]
  else
    AFont.Style := [];
end;

procedure TfrmRoomingRez.DBGrid2TitleButtonClick(Sender: TObject;
  AFieldName: String);
var
  Id1,Id2 : LongInt;
begin
  if (AFieldName='REZERVACIJA_ID') OR
     (AFieldName='NAZIV_OSEBA') OR
     (AFieldName='NazivPart') OR
     (AFieldName='DATUM_ZAC') OR
     (AFieldName='DATUM_KON') OR
     (AFieldName='NAZIV') OR
     (AFieldName='PROSTOR_ID') OR
     (AFieldName='NAZIV_TG') OR
     (AFieldName='POGODBA_ID') OR
     (AFieldName='PARTNER_ID') then begin

    Id1 := sqlRezervREZERVACIJA_ID.AsInteger;
    Id2 := sqlRezervDOLOCILO_ID.AsInteger;
    if AFieldName='NazivPart' then
      OrderByR := 'PARTNER_ID'
    else
      OrderByR := AFieldName;

    PostaviPregledRezerv;
    sqlRezerv.Locate('REZERVACIJA_ID;DOLOCILO_ID',VarArrayOf([Id1,Id2]),[]);
  end;
end;

procedure TfrmRoomingRez.DBGrid2CalcTitleAttributes(Sender: TObject;
  AFieldName: String; AFont: TFont; ABrush: TBrush;
  var ATitleAlignment: TAlignment);
begin
  if (AFieldName=OrderByR) OR
     ((AFieldName='NazivPart') AND (OrderByR='PARTNER_ID')) then
    AFont.Style := [fsBold]
  else
    AFont.Style := [];
end;

procedure TfrmRoomingRez.DBGrid2CalcCellColors(Sender: TObject; Field: TField;
  State: TGridDrawState; Highlight: Boolean; AFont: TFont; ABrush: TBrush);
begin
  if not Highlight then
    if sqlRezervPROSTOR_ID.AsInteger > 0 then begin
      if (sqlRezervCNT.AsInteger >= sqlRezervKOLIKO_SOB.AsInteger) then
        AFont.Color := clRed
      else
        AFont.Color := clBlue;
    end;
end;

procedure TfrmRoomingRez.DBGrid1CalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if (sqlProstoriZASEDENO.AsInteger > 0) OR (sqlProstoriSTATUS_PROSTOR.AsInteger = 3) then begin
    if not Highlight then
      AFont.Color := clRed;
  end
  else if (sqlProstoriProstaOd.AsDateTime = SDatumOd) AND
          (sqlProstoriProstaDo.AsDateTime = SDatumDo)  then begin
    if not Highlight then
      AFont.Color := clGreen;

    AFont.Style := [fsBold,fsUnderline];
  end;
end;

procedure TfrmRoomingRez.FormCreate(Sender: TObject);
begin
  cbObrat.Items.Assign(SeznamObratov);
end;

procedure TfrmRoomingRez.cbObratChange(Sender: TObject);
begin
  PObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  PostaviPregledRezerv;
//  PostaviPregledSob;
end;

procedure TfrmRoomingRez.DatumOdChange(Sender: TObject);
begin
  PDatumOd := DatumOd.Date;

  SDatumOd := PDatumOd;
  SDatumDo := SDatumOd+1;
end;

procedure TfrmRoomingRez.DatumDoChange(Sender: TObject);
begin
  PDatumDo := DatumDo.Date;
end;

procedure TfrmRoomingRez.btnRefreshClick(Sender: TObject);
begin
  SDatumOd := PDatumOd;
  SDatumDo := SDatumOd+1;

  PostaviPregledRezerv;
//  PostaviPregledSob;
end;

procedure TfrmRoomingRez.DBGrid2RowChanged(Sender: TObject);
begin
  SpeedButton1Click(Sender);
end;

procedure TfrmRoomingRez.SpeedButton1Click(Sender: TObject);
begin
  SDatumOd := sqlRezervDATUM_ZAC.AsDateTime;
  SDatumDo := sqlRezervDATUM_KON.AsDateTime;
  
  PostaviPregledSob;
end;

end.

