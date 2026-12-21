unit FormIzpisRezervacij;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TfrmIzpisRezervacij = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel3: TQRLabel;
    Od_datuma: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel10: TQRLabel;
    Do_datuma: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    Detail: TQRBand;
    ZaOsebo: TQRDBText;
    ImeSkupine: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    St_sob: TQRDBText;
    TipProstora: TQRDBText;
    St_oseb: TQRDBText;
    StRez: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel7: TQRLabel;
    QRLabel13: TQRLabel;
    StatusR: TQRDBText;
    StatusD: TQRDBText;
    QRLabel20: TQRLabel;
    Avans: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel21: TQRLabel;
    SkupRezerv: TQRLabel;
    SkupSobe: TQRLabel;
    SkupOsebe: TQRLabel;
    QRLabel22: TQRLabel;
    SkupNocitev: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel26: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel27: TQRLabel;
    sqlRezerv_stor: TFDQuery;
    sqlRezerv_storVRSTA_STORITVE: TFloatField;
    sqlRezerv_storSTORITEV_ID: TFloatField;
    sqlRezerv_storPOGODBA_ID: TFloatField;
    sqlRezerv_storVALUTA_ID: TFloatField;
    sqlRezerv_storCENA: TFloatField;
    sqlRezerv_storCENIK_AI: TFloatField;
    SqlAvansRezerv: TFDQuery;
    SqlAvansRezervZNESEK: TFloatField;
    SqlAvansRezervDOLOCILO: TFloatField;
    QRGroup1: TQRGroup;
    QRDBText3: TQRDBText;
    sqlRezerv_storOBLIKA_STORITVE: TFloatField;
    sqlRezerv_storKOLICINA: TFloatField;
    QRLabel28: TQRLabel;
    SkupPromet: TQRLabel;
    QRDBText5: TQRDBText;
    QRLabel29: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel30: TQRLabel;
    QRDBText8: TQRDBText;
    QRBand2: TQRBand;
    QRLabel31: TQRLabel;
    SkupRez_obr: TQRLabel;
    QRLabel33: TQRLabel;
    SkupSob_obr: TQRLabel;
    QRLabel35: TQRLabel;
    SkupOseb_obr: TQRLabel;
    QRLabel37: TQRLabel;
    SkupNoc_obr: TQRLabel;
    QRLabel39: TQRLabel;
    SkupProm_obr: TQRLabel;
    QRShape2: TQRShape;
    QRDBText9: TQRDBText;
    sqlRezerv_storCENA_NA_SOBO: TFloatField;
    sqlRezerv_storCENA_DAN: TFloatField;
    sqlRezerv_pop: TFDQuery;
    sqlRezerv_popREZERVACIJA_ID: TFloatField;
    sqlRezerv_popPOPUST: TFloatField;
    QRDBText10: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Od_datumaPrint(sender: TObject; var Value: string);
    procedure Do_datumaPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure StRezPrint(sender: TObject; var Value: string);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText4Print(sender: TObject; var Value: String);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    ID_oper : byte;
    SkupajRezerv,SkupajSobe,SkupajOsebe,SkupajNocitev : LongInt;
    SkupajRez_obr,SkupajSob_obr,SkupajOseb_obr,SkupajNoc_obr : LongInt;
    SkupajPromet,SkupajProm_obr : Double;
  public
    { Public declarations }
  end;

var
  frmIzpisRezervacij: TfrmIzpisRezervacij;

  procedure TiskajRezervacije(ID : byte);

implementation

uses
  DataRezervacije, DataSQL, UnitListeREC, Global_params, 
  {DialogKriterijRezervacije,} UnitKonvertSQL, DataTecaji, DataStor_Cenik,
  FormRezervacije;

{$R *.DFM}

procedure TiskajRezervacije(ID : byte);
begin
  with frmIzpisRezervacij do begin
    ID_oper := ID;

    if OutputBin_Izp_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TfrmIzpisRezervacij.Od_datumaPrint(sender: TObject;
  var Value: string);
begin
  Value := DateToStr(frmRezervacije.DatumOd);
end;

procedure TfrmIzpisRezervacij.Do_datumaPrint(sender: TObject;
  var Value: string);
begin
  Value := DateToStr(frmRezervacije.DatumDo);
end;

procedure TfrmIzpisRezervacij.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  Value := NazivSTR_MEST(frmRezervacije.Obrat);
end;

procedure TfrmIzpisRezervacij.StRezPrint(sender: TObject;
  var Value: string);
begin
  with dmGlaveRezervacij do
    Value := IntToStr(sqlGlaveRezervacijREZERVACIJA_ID.AsInteger) + '/' +
             IntToStr(sqlGlaveRezervacijDOLOCILO_ID.AsInteger);
end;

procedure TfrmIzpisRezervacij.DetailBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
var
  Dni,vrstacenik : Integer;
  Promet,CurrPromet,Cena : Double;

  function Tolarska_Cena(Cena_SIT,Cena_VLT : Double; Valuta : LongInt; Datum : TDateTime) : Double;
  begin
    Result := Cena_SIT;

    if (Cena_SIT = 0) AND (Cena_VLT <> 0) then begin
      try
        Result := Cena_VLT * dmTecaji.VrniTec(Datum,1, Valuta);
      except
      end;
    end;
  end;

begin
  with dmGlaveRezervacij do begin

    if sqlGlaveRezervacijNAR_PARTNER_ID.AsInteger <> 0 then begin
      QRDBText6.Enabled := sqlGlaveRezervacijPOGODBA_ID.AsInteger <> 0;
      QRLabel24.Enabled := true;
      QRLabel24.Caption := NazivPartnerja(sqlGlaveRezervacijNAR_PARTNER_ID.AsInteger);
    end
    else if sqlGlaveRezervacijPOGODBA_ID.AsInteger <> 0 then begin
      QRDBText6.Enabled := true;
      QRLabel24.Enabled := true;
      dmSQL.Query('select PARTNER.NAZIV from PARTNER,POGODBA '+
                  'where POGODBA.NAR_PARTNER_ID = PARTNER.PARTNER_ID '+
                   ' and POGODBA.NAR_PARTNER_ID <> POGODBA.POG_PARTNER_ID '+
                   ' and POGODBA.POGODBA_ID = '+IntToStr(sqlGlaveRezervacijPOGODBA_ID.AsInteger), 'dbRecepc');
      if not dmSQL.Prazno then
        QRLabel24.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString
      else
        QRLabel24.Caption := '';
    end
    else begin
      QRDBText6.Enabled := false;
      QRLabel24.Enabled := false;
    end;

    if TipPrograma_prm then begin
      QRDBText10.Enabled := true;
      //QRLabel25.Caption := NazivTipaPrograma(sqlGlaveRezervacijTIP_PROGRAM_ID.AsInteger,vrstacenik);
    end
    else
      QRDBText10.Enabled := false;

    { dolocitev avansa }
    SqlAvansRezerv.Close;
    SqlAvansRezerv.paramByName('Rezervacija').AsInteger:= sqlGlaveRezervacijREZERVACIJA_ID.AsInteger;
    SqlAvansRezerv.Open;

    if (not (SqlAvansRezerv.EOF AND SqlAvansRezerv.BOF)) AND
       (SqlAvansRezervDOLOCILO.AsInteger=sqlGlaveRezervacijDOLOCILO_ID.AsInteger) then
      Avans.Caption := FormatFloat('##,###,##0.00', SqlAvansRezervZNESEK.AsFloat)
    else
      Avans.Caption := '';


    QRLabel27.Caption := '';
    Dni := (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                       * sqlGlaveRezervacij['KOLIKO_OSEB'];
    Promet := 0;

    { dolocitev ag.popustov rezervacije }
    sqlRezerv_pop.Close;
    sqlRezerv_pop.paramByName('Rez').AsInteger:= sqlGlaveRezervacijREZERVACIJA_ID.AsInteger;
    sqlRezerv_pop.Open;

    { dolocitev osnovne storitve }
    sqlRezerv_stor.Close;
    sqlRezerv_stor.paramByName('Rezervacija').AsInteger:= sqlGlaveRezervacijREZERVACIJA_ID.AsInteger;
    sqlRezerv_stor.paramByName('Dolocilo').AsInteger:= sqlGlaveRezervacijDOLOCILO_ID.AsInteger;
    sqlRezerv_stor.Open;

    while not sqlRezerv_stor.EOF do begin

      if sqlRezerv_storVRSTA_STORITVE.AsInteger = 3 then
        QRLabel27.Caption := NazivStoritve(sqlRezerv_storVRSTA_STORITVE.AsInteger,
                                           sqlRezerv_storSTORITEV_ID.AsInteger);

      if sqlRezerv_storVALUTA_ID.AsInteger = VodilnaValuta_prm then
        Cena := sqlRezerv_storCENA_DAN.AsFloat
      else
        Cena := Tolarska_Cena(0, sqlRezerv_storCENA_DAN.AsFloat,
                                 sqlRezerv_storVALUTA_ID.AsInteger,
                                 Date);

      if (sqlRezerv_storVRSTA_STORITVE.AsInteger in [3,4]) OR
         (sqlRezerv_storOBLIKA_STORITVE.AsInteger = 1) then begin

        CurrPromet := 0;

        if sqlRezerv_storCENA_NA_SOBO.AsInteger = 1 then begin  { cena sa sobo }
          CurrPromet :=        ( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                 * Cena * sqlGlaveRezervacij['KOLIKO_SOB'] );
        end
        else begin
          if RezOtrokPopust_prm then

            CurrPromet :=      (( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                  * Cena * (sqlGlaveRezervacij['KOLIKO_OSEB'] - sqlGlaveRezervacij['KOLIKO_OTROK']) ) +
                                ( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                  * Cena * (sqlGlaveRezervacijKOLIKO_OTROK_1.AsInteger * (100 - sqlGlaveRezervacijPOPUST_PROC_1.AsFloat) / 100) ) +
                                ( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                  * Cena * (sqlGlaveRezervacijKOLIKO_OTROK_2.AsInteger * (100 - sqlGlaveRezervacijPOPUST_PROC_2.AsFloat) / 100) ) +
                                ( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                  * Cena * (sqlGlaveRezervacijKOLIKO_OTROK_3.AsInteger * (100 - sqlGlaveRezervacijPOPUST_PROC_3.AsFloat) / 100) )
                                )

          else
            CurrPromet :=      (( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                  * Cena * sqlGlaveRezervacij['KOLIKO_OSEB'] ) -
                                ( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                  * Cena * sqlGlaveRezervacij['KOLIKO_OTROK'] * 0.5 )
                                );
        end;

        if (sqlRezerv_storVRSTA_STORITVE.AsInteger=3) and
           (sqlRezerv_popREZERVACIJA_ID.AsInteger=sqlGlaveRezervacijREZERVACIJA_ID.AsInteger) and
           (sqlRezerv_popPOPUST.AsFloat <> 0) then
          CurrPromet := CurrPromet * (100 - sqlRezerv_popPOPUST.AsFloat) / 100;


        Promet := Promet + CurrPromet;
      end
      else
        Promet := Promet + (sqlRezerv_storKOLICINA.AsFloat * Cena);

      sqlRezerv_stor.Next;
    end;



    if (sqlGlaveRezervacij['STATUS'] <> 'S') OR (frmRezervacije.SamoStorno) then begin
      Inc(SkupajRezerv);

      SkupajSobe := SkupajSobe + sqlGlaveRezervacij['KOLIKO_SOB'];
      SkupajOsebe := SkupajOsebe + sqlGlaveRezervacij['KOLIKO_OSEB'];
      SkupajNocitev := SkupajNocitev + Dni;
      SkupajPromet := SkupajPromet + Promet;

      Inc(SkupajRez_obr);

      SkupajSob_obr  := SkupajSob_obr + sqlGlaveRezervacij['KOLIKO_SOB'];
      SkupajOseb_obr := SkupajOseb_obr + sqlGlaveRezervacij['KOLIKO_OSEB'];
      SkupajNoc_obr  := SkupajNoc_obr + Dni;
      SkupajProm_obr := SkupajProm_obr + Promet;
    end;
  end;
end;

procedure TfrmIzpisRezervacij.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
  Stavek, Pogoj,Sort : string;
begin
  QRBand2.Enabled := Recepcija_prm = 'BLED_GHT';

  SkupajRezerv := 0;
  SkupajSobe := 0;
  SkupajOsebe := 0;
  SkupajNocitev := 0;
  SkupajPromet := 0;

  SkupajRez_obr := 0;
  SkupajSob_obr := 0;
  SkupajOseb_obr := 0;
  SkupajNoc_obr := 0;
  SkupajProm_obr := 0;

  if Prevedi_prm then begin
    if frmRezervacije.Vrsta=0 then
      Naslov.Caption := 'LISTA REZERVACIJ - po nazivu'
    else if frmRezervacije.Vrsta=1 then
      Naslov.Caption := 'LISTA REZERVACIJ - po broju'
    else if frmRezervacije.Vrsta=7 then
      Naslov.Caption := 'LISTA REZERVACIJ - po ref. broju'
    else if frmRezervacije.Vrsta=2 then
      Naslov.Caption := 'LISTA REZERVACIJ - po datumu dolazka'
    else if frmRezervacije.Vrsta=3 then
      Naslov.Caption := 'LISTA REZERVACIJ - po datumu opciji'
    else
      Naslov.Caption := 'LISTA REZERVACIJ - po datumu upisa';
  end
  else begin
    if frmRezervacije.Vrsta=0 then
      Naslov.Caption := 'SEZNAM REZERVACIJ - po nazivu'
    else if frmRezervacije.Vrsta=1 then
      Naslov.Caption := 'SEZNAM REZERVACIJ - po številki'
    else if frmRezervacije.Vrsta=7 then
      Naslov.Caption := 'SEZNAM REZERVACIJ - po referenèni številki'
    else if frmRezervacije.Vrsta=2 then
      Naslov.Caption := 'SEZNAM REZERVACIJ - po datumu prièetka'
    else if frmRezervacije.Vrsta=3 then
      Naslov.Caption := 'SEZNAM REZERVACIJ - po datumu opciji'
    else
      Naslov.Caption := 'SEZNAM REZERVACIJ - po datumu vpisa';
  end;


  if (frmRezervacije.Vrsta in [2,3,4]) AND (ID_oper=0) then begin
    QRLabel3.Enabled := true;
    Od_datuma.Enabled := true;
    QRLabel10.Enabled := true;
    Do_datuma.Enabled := true;
  end
  else begin
    QRLabel3.Enabled := false;
    Od_datuma.Enabled := false;
    QRLabel10.Enabled := false;
    Do_datuma.Enabled := false;
  end;

  if (ID_oper=0) AND frmRezervacije.VsiObrati then begin
    frmRezervacije.NapraviSQL_poObratu(Pogoj,Sort);
    with dmGlaveRezervacij do
      begin
 {       Stavek :=
        'SELECT REZERV_DOLOCILA.REZERVACIJA_ID ,'#13+
        'REZERV_DOLOCILA.DOLOCILO_ID ,'#13+
        'REZERV_DOLOCILA.DATUM_ZAC ,'#13+
        'REZERV_DOLOCILA.DATUM_KON ,REZERVACIJA.DAT_OPCIJA, REZERVACIJA.NAS_ZNAK,'#13+
        'REZERVACIJA.STATUS as STATUS_R, REZERVACIJA.DAT_REZERVACIJA, REZERVACIJA.POGODBA_ID, '#13+
        'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.KOLIKO_SOB,'#13+
        'REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB, '#13+
        'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as KOLIKO_OTROK,'#13+
        'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) as KOLIKO_OTROK_1, POPUST_PROC as POPUST_PROC_1, '#13+
        'nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) as KOLIKO_OTROK_2, POPUST_PROC_1 as POPUST_PROC_2, '#13+
        'nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as KOLIKO_OTROK_3, POPUST_PROC_2 as POPUST_PROC_3 , '#13+
        'REZERV_DOLOCILA.TIP_OBROK_P, REZERV_DOLOCILA.TIP_OBROK_O, REZERV_DOLOCILA.OBROKI,'#13+
        'REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as Naziv_TG,'#13+
        'REZERV_DOLOCILA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as Naziv_TP,'#13+
        'REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV as Naziv_PK,'#13+
        'REZERV_DOLOCILA.STATUS, REZERVACIJA.PARTNER_ID, REZERVACIJA.NAR_PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA,'#13+
        'REZERV_DOLOCILA.OSEBA_ID, REZERV_DOLOCILA.DATUM_UPDATE, REZERVACIJA."OSEBA_ID" as OSEBA_ID_R,REZERVACIJA.NOSILEC_ID,'+
        'REZERV_DOLOCILA.OPOMBA, ';

        if (dlgKriterijRezervacije.rgCenik.ItemIndex=1) OR (Recepcija_prm='BLED_GHT') then
          Stavek := Stavek +
                'NVL(REZERV_STOR.POGODBA_ID,REZERV_DOLOCILA.POGODBA_ID) as POGODBA_CEN, REZERV_DOLOCILA.GOST_ID, REZERV_DOLOCILA.AKONTACIJA,'#13+
                'REZERVACIJA.NAZIV_OSEBA as IME_GOSTA, REZERVACIJA.NAS_ULICA as NASLOV, REZERVACIJA.POSTA_ID||'' ''||REZERVACIJA.NAS_POSTA as KRAJ, '#13+
                'REZERVACIJA.EMAIL, REZERVACIJA.VABILO,DRZAVA.OZNAKA as DRZAVA, JEZIKOVNA_SKUPINA.NAZIV as JEZIKOVNA_SKUPINA, REZERVACIJA.TUJA_SIFRA, '#13+
                'REZERVACIJA.TEL, REZERVACIJA.TEL_GSM, REZERVACIJA.FAX, REZERVACIJA.SPOROCILA, REZERVACIJA.SPOROCILA_PREK '#13+
            'FROM REZERV_DOLOCILA left outer join (SELECT REZERVACIJA_ID, DOLOCILO_ID, MIN(POGODBA_ID) POGODBA_ID '+
                                                  'FROM REZERV_STORITVE WHERE VRSTA_STORITVE=3 GROUP BY REZERVACIJA_ID, DOLOCILO_ID) REZERV_STOR '+
                                                 ' on REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STOR.REZERVACIJA_ID '#13+
                                                 'AND REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STOR.DOLOCILO_ID '#13+
                                ' left outer join TIP_GOST on REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '#13+
                                ' left outer join TIP_PROGRAM on REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID '#13+
                                ' left outer join TIP_PRODKANAL on REZERV_DOLOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID '#13+
                ',REZERVACIJA left outer join DRZAVA on REZERVACIJA.DRZAVA_ID = DRZAVA.DRZAVA_ID '#13+
                            ' left outer join JEZIKOVNA_SKUPINA on REZERVACIJA.JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '#13+
           'WHERE ( REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID )'#13+
             'AND'#13
        else
          Stavek := Stavek +
                'REZERV_DOLOCILA.POGODBA_ID as POGODBA_CEN, REZERV_DOLOCILA.GOST_ID, REZERV_DOLOCILA.AKONTACIJA,'#13+
                'REZERVACIJA.NAZIV_OSEBA as IME_GOSTA, REZERVACIJA.NAS_ULICA as NASLOV, REZERVACIJA.POSTA_ID||'' ''||REZERVACIJA.NAS_POSTA as KRAJ, '#13+
                'REZERVACIJA.EMAIL, REZERVACIJA.VABILO,DRZAVA.OZNAKA as DRZAVA, JEZIKOVNA_SKUPINA.NAZIV as JEZIKOVNA_SKUPINA, REZERVACIJA.TUJA_SIFRA, '#13+
                'REZERVACIJA.TEL, REZERVACIJA.TEL_GSM, REZERVACIJA.FAX, REZERVACIJA.SPOROCILA, REZERVACIJA.SPOROCILA_PREK '#13+
           'FROM REZERV_DOLOCILA left outer join TIP_GOST on REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '#13+
                               ' left outer join TIP_PROGRAM on REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID '#13+
                               ' left outer join TIP_PRODKANAL on REZERV_DOLOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID '#13+
              ', REZERVACIJA left outer join DRZAVA on REZERVACIJA.DRZAVA_ID = DRZAVA.DRZAVA_ID '#13+
                           ' left outer join JEZIKOVNA_SKUPINA on REZERVACIJA.JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '#13+
           'WHERE ( REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID )'#13+
             'AND'#13;
  }
        Stavek := sqlRez_osnova.SQL.Text + ' WHERE ';

        sqlGlaveRezervacij.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek + Pogoj+Sort);
        sqlGlaveRezervacij.Open;
      end;
  end;
end;

procedure TfrmIzpisRezervacij.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  SkupRezerv.Caption := IntToStr(SkupajRezerv);
  SkupSobe.Caption := IntToStr(SkupajSobe);
  SkupOsebe.Caption := IntToStr(SkupajOsebe);
  SkupNocitev.Caption := IntToStr(SkupajNocitev);
  SkupPromet.Caption := Trim(FormatFloat('###,###,##0.00',SkupajPromet));
end;

procedure TfrmIzpisRezervacij.QRDBText4Print(sender: TObject;
  var Value: String);
begin
  if Value = 'Z' then
    Value := 'Zajtrk'
  else if Value = 'K' then
    Value := 'Kosilo'
  else if Value = 'V' then
    Value := 'Veèerja'
  else if Value = 'N' then
    Value := 'Noèitev';
end;

procedure TfrmIzpisRezervacij.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  SkupRez_obr.Caption := IntToStr(SkupajRez_obr);
  SkupSob_obr.Caption := IntToStr(SkupajSob_obr);
  SkupOseb_obr.Caption := IntToStr(SkupajOseb_obr);
  SkupNoc_obr.Caption := IntToStr(SkupajNoc_obr);
  SkupProm_obr.Caption := Trim(FormatFloat('###,###,##0.00',SkupajProm_obr));
end;

procedure TfrmIzpisRezervacij.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  SkupajRez_obr := 0;
  SkupajSob_obr := 0;
  SkupajOseb_obr := 0;
  SkupajNoc_obr := 0;
  SkupajProm_obr := 0;
end;

end.



