unit FormQR_AnalitPlacaneStor;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQRAnalitPlacaneStor = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel3: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    Detail: TQRBand;
    Naziv_Storitve: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRBand1: TQRBand;
    QRLabel6: TQRLabel;
    QuickReport: TQuickRep;
    Kolicina: TQRDBText;
    Cena: TQRDBText;
    Znesek: TQRDBText;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    NogaG_N: TQRBand;
    QRLabel7: TQRLabel;
    NogaVrste: TQRBand;
    QRLabel8: TQRLabel;
    QRShape2: TQRShape;
    NogaKateg: TQRBand;
    QRLabel10: TQRLabel;
    QRShape3: TQRShape;
    OpisKategirije: TQRLabel;
    Group_G_N: TQRGroup;
    OpisG_N: TQRLabel;
    Group_Vrsta: TQRGroup;
    VrstaStor: TQRLabel;
    Group_Kateg: TQRGroup;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    sql_PlacStor: TFDQuery;
    sql_PlacStorKATEGORIJA: TFloatField;
    sql_PlacStorTIP_PLACILO_ID: TFloatField;
    sql_PlacStorRACUN_ID: TFloatField;
    sql_PlacStorVRSTA_STORITVE: TFloatField;
    sql_PlacStorSTORITEV_ID: TFloatField;
    sql_PlacStorCENIK_AI: TFloatField;
    sql_PlacStorDAVEK_PROC: TFloatField;
    sql_PlacStorKOLICINA: TFloatField;
    sql_PlacStorCENA_SIT: TFloatField;
    sql_PlacStorCENA_VLT: TFloatField;
    sql_PlacStorVALUTA_ID: TFloatField;
    sql_PlacStorZNESEK: TFloatField;
    sql_PlacStorPOPUST: TFloatField;
    sql_PlacStorDATUM: TDateTimeField;
    QRLabel11: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRExpr21: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRExpr24: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    sqlPlacaneStor: TFDQuery;
    sqlPlacaneStorCena: TFloatField;
    sqlPlacaneStorOsnova: TFloatField;
    sqlPlacaneStorPromet: TFloatField;
    sqlPlacaneStorV_Davek: TFloatField;
    sqlPlacaneStorKATEGORIJA: TFloatField;
    sqlPlacaneStorGOT_NEGOT: TFloatField;
    sqlPlacaneStorVRSTA_STORITVE: TFloatField;
    sqlPlacaneStorSTORITEV_ID: TFloatField;
    sqlPlacaneStorDAVEK: TFloatField;
    sqlPlacaneStorKOLICINA: TFloatField;
    sqlPlacaneStorZNESEK: TFloatField;
    sqlPlacaneStorPOPUST: TFloatField;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Naziv_StoritvePrint(sender: TObject; var Value: string);
    procedure OpisG_NPrint(sender: TObject; var Value: string);
    procedure VrstaStorPrint(sender: TObject; var Value: string);
    procedure OpisKategirijePrint(sender: TObject; var Value: string);
    procedure Group_KategBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure NogaKategBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure sqlPlacaneStorCalcFields(DataSet: TDataSet);
    procedure Group_G_NBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure NogaG_NBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    ID_oper : byte;
    ID_VsiObrati : boolean;
    PopustOK : boolean;
  public
    { Public declarations }
  end;

var
  QRAnalitPlacaneStor: TQRAnalitPlacaneStor;

  procedure ObdelajAnalitikoPlacaneStoritve(ID : byte);

implementation

uses
  DataObracun, DataStor_Cenik, DataProstori, OdjavaGlob, UnitKonvertSQL, 
  DataSQL, Global_params, UnitPrevod;

{$R *.DFM}

procedure ObdelajAnalitikoPlacaneStoritve(ID : byte);
var
  Stavek : string;
begin       { ObdelajPlacaneStoritve }
  QRAnalitPlacaneStor.ID_oper := ID;
  QRAnalitPlacaneStor.ID_VsiObrati := false{VsiObrati};

  with QRAnalitPlacaneStor,dmObracun do begin

    if ID_oper = 1 then begin   { pregled za obrat }
      Stavek := 'SELECT 1.0 as KATEGORIJA, '+
                       'PLACANE_STOR.GOT_NEGOT, PLACANE_STOR.VRSTA_STORITVE,PLACANE_STOR.STORITEV_ID, '+
                       'PLACANE_STOR.DAVEK, '+
                       'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                       'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                       'sum(PLACANE_STOR.POPUST) as Popust '+
                'FROM PLACANE_STOR '+
                'WHERE PLACANE_STOR.OBRAT_ID = :Obrat and '+
                      'PLACANE_STOR.DATUM >= :OdDat and '+
                      'PLACANE_STOR.DATUM <= :DoDat '+
                'GROUP BY '+
                      'PLACANE_STOR.GOT_NEGOT, '+
                      'PLACANE_STOR.VRSTA_STORITVE,PLACANE_STOR.STORITEV_ID, '+
                      'PLACANE_STOR.DAVEK '+
                'ORDER BY '+
                      'PLACANE_STOR.GOT_NEGOT, '+
                      'PLACANE_STOR.VRSTA_STORITVE,PLACANE_STOR.STORITEV_ID, '+
                      'PLACANE_STOR.DAVEK ';
    end

    else if ID_oper = 2 then begin                  { pregled po kategorijah }
      Stavek := 'SELECT PLACANE_STOR.KATEGORIJA, '+
                       'PLACANE_STOR.GOT_NEGOT, PLACANE_STOR.VRSTA_STORITVE,PLACANE_STOR.STORITEV_ID, '+
                       'PLACANE_STOR.DAVEK, '+
                       'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                       'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                       'sum(PLACANE_STOR.POPUST) as Popust '+
                'FROM PLACANE_STOR '+
                'WHERE PLACANE_STOR.OBRAT_ID = :Obrat and '+
                      'PLACANE_STOR.KATEGORIJA >= :KatOd and '+
                      'PLACANE_STOR.KATEGORIJA <= :KatDo and '+
                      'PLACANE_STOR.DATUM >= :OdDat and '+
                      'PLACANE_STOR.DATUM <= :DoDat '+
                'GROUP BY '+
                      'PLACANE_STOR.KATEGORIJA,PLACANE_STOR.GOT_NEGOT, '+
                      'PLACANE_STOR.VRSTA_STORITVE,PLACANE_STOR.STORITEV_ID, '+
                      'PLACANE_STOR.DAVEK '+
                'ORDER BY '+
                      'PLACANE_STOR.KATEGORIJA,PLACANE_STOR.GOT_NEGOT, '+
                      'PLACANE_STOR.VRSTA_STORITVE,PLACANE_STOR.STORITEV_ID, '+
                      'PLACANE_STOR.DAVEK ';
    end
// Igor 04.11.2013 >>
    else if ID_oper = 6 then begin                  { pregled po kategorijah, DNZ / DZ }
      Stavek := 'SELECT PLACANE_STOR.KATEGORIJA, '+
                       'PLACILO.ZAVEZANEC as GOT_NEGOT, PLACANE_STOR.VRSTA_STORITVE,PLACANE_STOR.STORITEV_ID, '+
                       'PLACANE_STOR.DAVEK, '+
                       'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                       'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                       'sum(PLACANE_STOR.POPUST) as Popust '+
                'FROM PLACANE_STOR, PLACILO '+
                'WHERE PLACANE_STOR.GOT_NEGOT = PLACILO.TIP_PLACILO_ID and '+
                      'PLACANE_STOR.OBRAT_ID = :Obrat and '+
                      'PLACANE_STOR.KATEGORIJA >= :KatOd and '+
                      'PLACANE_STOR.KATEGORIJA <= :KatDo and '+
                      'PLACANE_STOR.DATUM >= :OdDat and '+
                      'PLACANE_STOR.DATUM <= :DoDat '+
                'GROUP BY '+
                      'PLACANE_STOR.KATEGORIJA,PLACILO.ZAVEZANEC, '+
                      'PLACANE_STOR.VRSTA_STORITVE,PLACANE_STOR.STORITEV_ID, '+
                      'PLACANE_STOR.DAVEK '+
                'ORDER BY '+
                      'PLACANE_STOR.KATEGORIJA,GOT_NEGOT, '+
                      'PLACANE_STOR.VRSTA_STORITVE,PLACANE_STOR.STORITEV_ID, '+
                      'PLACANE_STOR.DAVEK ';
    end
// Igor 04.11.2013 <<

    else begin                  { sumarni pregled }
      Stavek := 'SELECT 1.0 as KATEGORIJA, '+
                       '1.0 as GOT_NEGOT, PLACANE_STOR.VRSTA_STORITVE,PLACANE_STOR.STORITEV_ID, '+
                       'PLACANE_STOR.DAVEK, '+
                       'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                       'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                       'sum(PLACANE_STOR.POPUST) as Popust '+
                'FROM PLACANE_STOR '+
                'WHERE PLACANE_STOR.OBRAT_ID = :Obrat and '+
                      'PLACANE_STOR.DATUM >= :OdDat and '+
                      'PLACANE_STOR.DATUM <= :DoDat '+
                'GROUP BY '+
                      'PLACANE_STOR.VRSTA_STORITVE,PLACANE_STOR.STORITEV_ID, '+
                      'PLACANE_STOR.DAVEK '+
                'ORDER BY '+
                      'PLACANE_STOR.VRSTA_STORITVE,PLACANE_STOR.STORITEV_ID, '+
                      'PLACANE_STOR.DAVEK ';
    end;


    sqlPlacaneStor.Close;
    sqlPlacaneStor.SQL.Clear;
    sqlPlacaneStor.SQL.Add(KonvertSQL.Prevedi_SQL(Stavek));
    sqlPlacaneStor.ParamByName('OBRAT').AsInteger := TekociObrat;
    sqlPlacaneStor.ParamByName('ODDAT').AsDateTime := DatumOd;
    sqlPlacaneStor.ParamByName('DODAT').AsDateTime:= DatumDo;
// Igor 04.11.2013 >>
    if ID in [2,6] then begin
// Igor 04.11.2013 >>
      sqlPlacaneStor.ParamByName('KATOD').AsInteger := KategorijaOd;
      sqlPlacaneStor.ParamByName('KATDO').AsInteger := KategorijaDo;
    end;
    sqlPlacaneStor.Prepare;
    sqlPlacaneStor.Open;
  end;

  with QRAnalitPlacaneStor do begin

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

  {dmObracun.tblPlacaneStor.Active := false;}
end;


(*procedure TQRAnalitPlacaneStor.PripraviAnalitikoPlacaneStoritve;
var
  Datum_1,Datum_2 : String;
  OdObr,DoObr : Integer;
  Kategorija,Got_Negot : Integer;


  procedure VpisiStoritevVDatoteko(Vrsta,Sifra,Cena,Koliko,Znesek,Popust,Davek : Double);

    function ZapisObstaja : boolean;
    begin
      Result := false;
      with dmObracun do begin
        tblPlacaneStor.IndexFieldNames := 'KATEGORIJA;GOT_NEGOT;VRSTA_STORITVE;STORITEV_ID';
        tblPlacaneStor.SetRange([Kategorija,Got_Negot,Vrsta,Sifra],
                                [Kategorija,Got_Negot,Vrsta,Sifra]);
        tblPlacaneStor.First;

        Result :=  not tblPlacaneStor.EOF;

        if not Result then
          tblPlacaneStor.CancelRange;
      end;
    end;

    procedure PopraviVrednosti;
    begin
      with dmObracun do begin
        tblPlacaneStor.Edit;

        tblPlacaneStor['KOLICINA'] := tblPlacaneStor['KOLICINA'] + Koliko;
        tblPlacaneStor['ZNESEK'] := tblPlacaneStor['ZNESEK'] + Znesek;
        tblPlacaneStor['POPUST'] := tblPlacaneStor['POPUST'] + Popust;

        if tblPlacaneStor['KOLICINA'] <> 0 then
          tblPlacaneStor['CENA'] := tblPlacaneStor['ZNESEK'] /
                                    tblPlacaneStor['KOLICINA']
        else
          tblPlacaneStor['CENA'] := 0;

        tblPlacaneStor.Post;
        tblPlacaneStor.CancelRange;
      end;
    end;

    procedure VstaviNoviZapis;
    begin
      with dmObracun do begin
        tblPlacaneStor.Insert;
        tblPlacaneStor['KATEGORIJA'] := Kategorija;
        tblPlacaneStor['GOT_NEGOT'] := Got_Negot;
        tblPlacaneStor['VRSTA_STORITVE'] := Vrsta;
        tblPlacaneStor['STORITEV_ID'] := Sifra;
        tblPlacaneStor['KOLICINA'] := Koliko;
        tblPlacaneStor['CENA'] := Cena;
        tblPlacaneStor['ZNESEK'] := Znesek;
        tblPlacaneStor['POPUST'] := Popust;
        tblPlacaneStor['DAVEK'] := Davek;

        tblPlacaneStor.Post;
      end;
    end;

  begin
    if ZapisObstaja then
      PopraviVrednosti
    else
      VstaviNoviZapis;
  end;

  procedure RazstaviStoritev;
  var
    Cenik_ai,DniPaket : LongInt;
    OsnCena, Procent, ProcentPop, Tecaj : Double;

    procedure ObdelajSestavino;
    var
      Cena,Kolicina,KolikoNaDan,Znesek,Popust : Double;
    begin
      with dmObracun,dmStor_Cenik do begin
        if sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger < Dodatne then
          Kolicina := sql_PlacStorKOLICINA.AsFloat
        else begin
          if DniPaket <> 0 then
            Kolicina := sql_PlacStorKOLICINA.AsFloat *
                        sqlCenik_ses.FieldByName('KOLICINA').AsFloat / DniPaket
          else
            Kolicina := 0;

      //    if DniPaket <> 0 then
      //      KolikoNaDan := sqlCenik_ses.FieldByName('KOLICINA').AsFloat / DniPaket
      //    else
      //      KolikoNaDan := 0;
      //
      //    Kolicina := sql_PlacStorKOLICINA.AsFloat * KolikoNaDan;
      //                {sqlCenik_ses.FieldByName('KOLICINA').AsFloat * KolikoNaDan;}
        end;

        if sql_PlacStorVALUTA_ID.AsInteger = VodilnaValuta_prm then
          Cena := CenaSestavine(sqlCenik_ses.FieldByName('SES_CENIK_AI').AsInteger,VodilnaValuta_prm)
        else begin
          Cena := CenaSestavine(sqlCenik_ses.FieldByName('SES_CENIK_AI').AsInteger,sql_PlacStorVALUTA_ID.AsInteger);
          Cena := Cena * Tecaj;
          {Cena := Tolarska_Cena(0, Cena, sql_PlacStorVALUTA_ID.AsInteger, sql_PlacStorDATUM.AsDateTime);}
        end;

        if Procent = 100 then
          Cena := 0
        else if Procent <> 0 then
          Cena := Cena * Procent / 100;

        Znesek := Kolicina * Cena;
        Popust := Znesek * ProcentPop / 100;

        VpisiStoritevVDatoteko(sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger,
                               sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger,
                               Cena,Kolicina, Znesek, Popust, sql_PlacStorDAVEK_PROC.AsFloat);
      end;
    end;

  begin
    with dmObracun,dmStor_Cenik do begin
      Cenik_ai := sql_PlacStorCENIK_AI.AsInteger;

      if not OsnovnaCenaBivanjaNaDan(sql_PlacStorCENIK_AI.AsInteger,
                                     sql_PlacStorVALUTA_ID.AsInteger, OsnCena, DniPaket) then begin

        OsnCena := OsnovnaCenaStoritveNaDan(IND_CENIK,TekociObrat,
                                            sql_PlacStorVRSTA_STORITVE.AsInteger,
                                            sql_PlacStorSTORITEV_ID.AsInteger,
                                            sql_PlacStorVALUTA_ID.AsInteger,
                                            sql_PlacStorDATUM.AsDateTime,
                                            Cenik_ai,DniPaket);
      end;


      if Cenik_ai <> 0 then begin

        if sql_PlacStorVALUTA_ID.AsInteger = VodilnaValuta_prm then begin
          if (OsnCena <> sql_PlacStorCENA_SIT.AsFloat) AND (OsnCena <> 0) then begin
            if sql_PlacStorCENA_SIT.AsFloat = 0 then
              Procent := 100
            else
              Procent := sql_PlacStorCENA_SIT.AsFloat / OsnCena * 100;
          end
          else
            Procent := 0;
          Tecaj := 1;
        end
        else begin
          if (OsnCena <> sql_PlacStorCENA_VLT.AsFloat) AND (OsnCena <> 0) then begin
            if sql_PlacStorCENA_VLT.AsFloat = 0 then
              Procent := 100
            else
              Procent := sql_PlacStorCENA_VLT.AsFloat / OsnCena * 100;
          end
          else
            Procent := 0;

          if sql_PlacStorCENA_VLT.AsFloat = 0 then
            Tecaj := 1
          else
            Tecaj := sql_PlacStorCENA_SIT.AsFloat / sql_PlacStorCENA_VLT.AsFloat;
        end;

        if sql_PlacStorZNESEK.AsFloat <> 0 then
          ProcentPop := sql_PlacStorPOPUST.AsFloat * 100 / sql_PlacStorZNESEK.AsFloat
        else
          ProcentPop := 0;


        sqlCenik_ses.Close;
        sqlCenik_ses.paramByName('CenikAi').AsInteger:=Cenik_ai;
        sqlCenik_ses.paramByName('OdVrste').AsInteger:=0;
        sqlCenik_ses.paramByName('DoVrste').AsInteger:=99;
        sqlCenik_ses.Open;

        while not sqlCenik_ses.EOF do begin

          if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger < Dodatne) OR
             ((sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger >= Dodatne) AND
              (sqlCenik_ses.FieldByName('IZPIS_DANE').AsInteger = 1)) then
            ObdelajSestavino;

          sqlCenik_ses.Next;
        end;
      end;

    end;
  end;

  procedure PripraviPodatke;
  begin
    with dmObracun do begin
      if ID_oper = 1 then begin   { pregled za obrat }
        sql_PlacStor.Close;
        sql_PlacStor.SQL.Clear;
        sql_PlacStor.SQL.Add(KonvertSQL.Prevedi_SQL(
                  'select RACUN_STORITVE.TIP_PLACILO_ID as KATEGORIJA,'+
                         'RACUN_STORITVE.TIP_PLACILO_ID, RACUN_STORITVE.RACUN_ID, RACUNI.DATUM_RACUNA as DATUM, '+
                         'RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID, RACUN_STORITVE.CENIK_AI, '+
                         'RACUN_STORITVE.DAVEK_PROC, RACUN_STORITVE.KOLICINA, '+
                         'RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.CENA_VLT, RACUN_STORITVE.VALUTA_ID, '+
                         '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                         '(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust '+
                  'from RACUNI,RACUN_STORITVE '+
                  'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                   ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
                   ' and RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                   ' and RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                   ' and RACUNI.DATUM_RACUNA >= To_Date('+#39 +Datum_1+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                   ' and RACUNI.DATUM_RACUNA <= To_Date('+#39 +Datum_2+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                   ' and RACUNI.STATUS between 1 and 2 '+
                  'order by RACUN_STORITVE.TIP_PLACILO_ID,'+
                           'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.DAVEK_PROC'));
        sql_PlacStor.Prepare;
        sql_PlacStor.Open;

        Kategorija := 0
      end

      else if ID_oper = 2 then begin                  { pregled po kategorijah }
        sql_PlacStor.Close;
        sql_PlacStor.SQL.Clear;
        sql_PlacStor.SQL.Add(KonvertSQL.Prevedi_SQL(
                  'select decode(TIP_PROSTOR.KATEGORIJA_ID,null,1,TIP_PROSTOR.KATEGORIJA_ID) as KATEGORIJA,'+
                         'RACUN_STORITVE.TIP_PLACILO_ID, RACUN_STORITVE.RACUN_ID, RACUNI.DATUM_RACUNA as DATUM, '+
                         'RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID, RACUN_STORITVE.CENIK_AI, '+
                         'RACUN_STORITVE.DAVEK_PROC, RACUN_STORITVE.KOLICINA, '+
                         'RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.CENA_VLT, RACUN_STORITVE.VALUTA_ID, '+
                         '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                         '(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust '+
                  'from RACUNI,RACUN_STORITVE,PREMESTITEV,TIP_PROSTOR '+
                  'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                   ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
                   ' and RACUNI.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID(+) '+
                   ' and PREMESTITEV.VRSTA_STORITVE(+)=3 '+
                   ' and PREMESTITEV.STATUS(+)='+#39+'A'+#39+
                   ' and PREMESTITEV.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+) '+
                   ' and PREMESTITEV.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+) '+
                   ' and RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                   ' and RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                   ' and RACUNI.DATUM_RACUNA >= To_Date('+#39 +Datum_1+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                   ' and RACUNI.DATUM_RACUNA <= To_Date('+#39 +Datum_2+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                   ' and RACUNI.STATUS between 1 and 2 '+
                  'order by KATEGORIJA,RACUN_STORITVE.TIP_PLACILO_ID,'+
                           'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.DAVEK_PROC'));
        sql_PlacStor.Prepare;
        sql_PlacStor.Open;
      end

      else begin                  { sumarni pregled }
        sql_PlacStor.Close;
        sql_PlacStor.SQL.Clear;
        sql_PlacStor.SQL.Add(KonvertSQL.Prevedi_SQL(
                  'select 0.0 as KATEGORIJA,'+
                         '0.0 as TIP_PLACILO_ID, RACUN_STORITVE.RACUN_ID, RACUNI.DATUM_RACUNA as DATUM, '+
                         'RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID, RACUN_STORITVE.CENIK_AI, '+
                         'RACUN_STORITVE.DAVEK_PROC, RACUN_STORITVE.KOLICINA, '+
                         'RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.CENA_VLT, RACUN_STORITVE.VALUTA_ID, '+
                         '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                         '(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust '+
                  'from RACUNI,RACUN_STORITVE '+
                  'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                   ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
                   ' and RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                   ' and RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                   ' and RACUNI.DATUM_RACUNA >= To_Date('+#39 +Datum_1+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                   ' and RACUNI.DATUM_RACUNA <= To_Date('+#39 +Datum_2+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                   ' and RACUNI.STATUS between 1 and 2 '+
                  'order by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.DAVEK_PROC'));
        sql_PlacStor.Prepare;
        sql_PlacStor.Open;
      end;


      while not sql_PlacStor.EOF do begin

        if ID_oper = 1 then
          Kategorija := 0
        else
          Kategorija := sql_PlacStorKATEGORIJA.AsInteger;

        Got_Negot := sql_PlacStorTIP_PLACILO_ID.AsInteger;

        if sql_PlacStorVRSTA_STORITVE.AsInteger = bivanje then
          RazstaviStoritev
        else
          VpisiStoritevVDatoteko(sql_PlacStorVRSTA_STORITVE.AsInteger,
                                 sql_PlacStorSTORITEV_ID.AsInteger,
                                 sql_PlacStorCENA_SIT.AsFloat,
                                 sql_PlacStorKOLICINA.AsFloat,
                                 sql_PlacStorZNESEK.AsFloat,
                                 sql_PlacStorPOPUST.AsFloat,
                                 sql_PlacStorDAVEK_PROC.AsFloat);

        sql_PlacStor.Next;
      end;

    end;
  end;

begin
  with dmObracun do begin
    if ID_VsiObrati then begin
      OdObr := 1;
      DoObr := 999999999;
    end
    else begin
      OdObr := TekociObrat;
      DoObr := TekociObrat;
    end;
    DateTimeToString(Datum_1, 'dd.mm.yyyy hh:nn:ss' , DatumOd);
    DateTimeToString(Datum_2, 'dd.mm.yyyy hh:nn:ss' , DatumDo);


    tblPlacaneStor.Active := false;
    tblPlacaneStor.EmptyTable;
    tblPlacaneStor.Active := true;
  end;

  PripraviPodatke;
end;  *)

{-----------------------------------------------------}

procedure TQRAnalitPlacaneStor.DatumOdPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumOd));
end;

procedure TQRAnalitPlacaneStor.DatumDoPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumDo));
end;

procedure TQRAnalitPlacaneStor.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRAnalitPlacaneStor.Naziv_StoritvePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivStoritve(sqlPlacaneStorVRSTA_STORITVE.AsInteger,
                           sqlPlacaneStorSTORITEV_ID.AsInteger);
end;

procedure TQRAnalitPlacaneStor.OpisKategirijePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivKategorije(sqlPlacaneStorKATEGORIJA.AsInteger);
end;

procedure TQRAnalitPlacaneStor.OpisG_NPrint(sender: TObject; var Value: string);

  function NazivPlacila(Sifra : LongInt) : string;
  begin
    Result := '';
    try
      dmSQL.Query('select TIP_PLACILO from PLACILO where TIP_PLACILO_ID='+IntToStr(Sifra), 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('TIP_PLACILO').AsString;
    except
    end;
  end;

begin
  with dmObracun do
    if ((Recepcija_prm = 'HIT') OR Obrac_PoPlacilih_prm) AND (ID_oper<>6) then begin
      Value := '***  '+NazivPlacila(sqlPlacaneStorGOT_NEGOT.AsInteger);
    end
    else begin
      if sqlPlacaneStor['GOT_NEGOT'] = 0 then
        Value := PrevedenTekst('***  RAÈUNI')
      else
        Value := PrevedenTekst('***  DOBAVNICE');
    end;

  {    Value := '***  GOTOVINSKO PLAÈILO'
    else
      Value := '***  NEGOTOVINSKO PLAÈILO'; }
end;

procedure TQRAnalitPlacaneStor.VrstaStorPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivVrsteStoritve(sqlPlacaneStorVRSTA_STORITVE.AsInteger);
end;

procedure TQRAnalitPlacaneStor.Group_KategBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := ID_oper in [2,6];
end;

procedure TQRAnalitPlacaneStor.NogaKategBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := ID_oper in [2,6];
end;

procedure TQRAnalitPlacaneStor.Group_G_NBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := ID_oper <> 3;
end;

procedure TQRAnalitPlacaneStor.NogaG_NBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := ID_oper <> 3;
end;

procedure TQRAnalitPlacaneStor.sqlPlacaneStorCalcFields(DataSet: TDataSet);
begin
  if sqlPlacaneStorKOLICINA.AsFloat<>0 then
    sqlPlacaneStor['Cena'] := sqlPlacaneStorZNESEK.AsFloat /
                              sqlPlacaneStorKOLICINA.AsFloat
  else
    sqlPlacaneStor['Cena'] := 0;

  sqlPlacaneStor['Promet'] := sqlPlacaneStorZNESEK.AsFloat - sqlPlacaneStorPOPUST.AsFloat;

  sqlPlacaneStor['Osnova'] := sqlPlacaneStorPromet.AsFloat / (100 + sqlPlacaneStorDAVEK.AsFloat) * 100;

  sqlPlacaneStor['V_Davek'] := sqlPlacaneStorPromet.AsFloat - sqlPlacaneStorOsnova.AsFloat;

end;

end.
