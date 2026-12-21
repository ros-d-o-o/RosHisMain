unit FormQR_Sobarice;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  QRExport, QRPDFFilt;

type
  TQRSobarice = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_odhoda: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    Soba: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel7: TQRLabel;
    NazivBivanja: TQRLabel;
    Drzava: TQRLabel;
    DatumPrih: TQRLabel;
    DatumOdh: TQRLabel;
    RojsniDan: TQRLabel;
    QRLabel8: TQRLabel;
    Gostov: TQRLabel;
    Odhod: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    Spol: TQRLabel;
    QRGroup1: TQRGroup;
    QRLabel13: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel14: TQRLabel;
    QRDatumOd: TQRLabel;
    QRLabel15: TQRLabel;
    QRDatumDo: TQRLabel;
    QRBand1: TQRBand;
    QRLabel19: TQRLabel;
    SkupGosti: TQRLabel;
    QRLabel20: TQRLabel;
    SkupSobe: TQRLabel;
    QRLabel12: TQRLabel;
    Status: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel21: TQRLabel;
    SkupKap: TQRLabel;
    SkupZas: TQRLabel;
    SkupRez: TQRLabel;
    SkupProst: TQRLabel;
    QRLabel25: TQRLabel;
    QRShape8: TQRShape;
    QRMemo2: TQRMemo;
    lblKlicaj: TQRLabel;
    QRShape4: TQRShape;
    ChildPrihod: TQRChildBand;
    QRLabel22: TQRLabel;
    GostovPrihod: TQRLabel;
    QRMemo3: TQRMemo;
    QRMemo1: TQRMemo;
    QRLabel23: TQRLabel;
    DrzavaPrihod: TQRLabel;
    QRLabel24: TQRLabel;
    StatusG: TQRLabel;
    sqlGostiVSobi_L: TFDQuery;
    sqlGostiVSobi_LPRIJAVA_ID: TFloatField;
    sqlGostiVSobi_LSTORITEV_ID: TFloatField;
    sqlGostiVSobi_LDAT_ZAC: TDateTimeField;
    sqlGostiVSobi_LDAT_KON: TDateTimeField;
    sqlGostiVSobi_LCENIK_AI: TFloatField;
    TipGosta: TQRLabel;
    QRLabel26: TQRLabel;
    TipGostaPrihod: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    Preoblacenje: TQRLabel;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odhodaPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDatumOdPrint(sender: TObject; var Value: String);
    procedure QRDatumDoPrint(sender: TObject; var Value: String);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupSobePrint(sender: TObject; var Value: String);
    procedure SkupGostiPrint(sender: TObject; var Value: String);
    procedure StatusPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    OdSobe,DoSobe : LongInt;
    ID_oper : byte;
  public
    { Public declarations }
  end;

var
  QRSobarice: TQRSobarice;

  procedure TiskajSobarice(Od_S, Do_S : LongInt; ID : byte);

implementation

uses
  DataListe, DataStor_Cenik, DataSQL, Global_params, UnitKonvertSQL, 
  FormSobarice, AppGlob, StrFunc, UnitListeREC, UnitPrevod;

{$R *.DFM}

procedure TiskajSobarice(Od_S, Do_S : LongInt; ID : byte);
begin
  with QRSobarice do begin
    OdSobe := Od_S;
    DoSobe := Do_S;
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

procedure TQRSobarice.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRSobarice.Datum_odhodaPrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRSobarice.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Params2 : array[0..1] of Variant;
  Params3 : array[0..2] of Variant;
  Params4 : array[0..3] of Variant;
  dmSQLL,dmSQLcrm : TdmSql;
  Skupina : LongInt;

  function ImaRojstniDan : boolean;
  var
    Y_g,M_g,D_g,
    Y_d,M_d,D_d : word;
  begin
    with dmListe do begin
      DecodeDate(dmSQLL.SQL.FieldByName('DAT_ROJSTVA').AsDateTime, Y_g,M_g,D_g);
      DecodeDate(DatumDo, Y_d,M_d,D_d);

      Result := (M_g = M_d) AND (D_g = D_d);
    end;
  end;

  procedure PostaviVrednostiGibanjaVSobi;
  var
    StGostov,StOdhod,CurrPrij,PrvaPrij, R_id,D_id : LongInt;
    RojstniDan,JeOdhod,OK : boolean;
    ZaporedniDan : Integer;
    DatumRojstva : TDateTime;
    SpolGosta : string;
    JeCRM,Nivo_CRM : integer;
    Gost_CRM : Double;
    StatusGosta,Nivo : string;
    Stanje : double;
    PozorCiscenje : boolean;
    Opomba_g : string;
  begin
    dmSQLL:=TdmSql.Create(self);
    dmSQLcrm:=TdmSql.Create(self);

    StGostov := 0;
    StOdhod := 0;
    Skupina := 0;
    RojstniDan := false;
    lblKlicaj.Enabled := false;
    RojsniDan.Font.Style := [];
    JeOdhod := false;
    SpolGosta := '';
    CurrPrij := -1;
    PrvaPrij := -1;
    StatusGosta := '';
    JeCRM := 0; Nivo_CRM := 0;
    Gost_CRM := 0;


    with dmListe,frmSobarice do begin
      sqlGostiVSobi_L.SQL.Text := frmSobarice.sqlGostiVSobi.SQL.Text;
      sqlGostiVSobi_L.Close;
      sqlGostiVSobi_L.paramByName('DatOd').AsDateTime := DatumOd;
      sqlGostiVSobi_L.paramByName('DatDo').AsDateTime := DatumDo;
      sqlGostiVSobi_L.paramByName('Soba').AsInteger := sqlProstor['PROSTOR_ID'];
      sqlGostiVSobi_L.paramByName('Obrat').AsInteger := TekociObrat;
      sqlGostiVSobi_L.Prepare;
      sqlGostiVSobi_L.Open;

      {tblSQL_gibanje.Close;
      tblSQL_gibanje.paramByName('DatOd').AsDateTime := DatumOd;
      tblSQL_gibanje.paramByName('DatDo').AsDateTime := DatumDo;
      tblSQL_gibanje.paramByName('Soba').AsInteger := sqlProstor['PROSTOR_ID'];
      tblSQL_gibanje.paramByName('Obrat').AsInteger := TekociObrat;
      tblSQL_gibanje.Prepare;
      tblSQL_gibanje.Open;}

      while not sqlGostiVSobi_L.Eof do begin

        if CurrPrij<>sqlGostiVSobi_LPRIJAVA_ID.AsInteger then begin

          if PrvaPrij=-1 then
            PrvaPrij := sqlGostiVSobi_LPRIJAVA_ID.AsInteger;
          CurrPrij := sqlGostiVSobi_LPRIJAVA_ID.AsInteger;
          Inc(StGostov);

          Params3[0] := TekociObrat;
          Params3[1] := sqlProstor['PROSTOR_ID'];
          Params3[2] := CurrPrij;
          dmSQLL.QueryPrm(KonvertSQL.Prevedi_SQL(
                      'select Min(PREMESTITEV.DAT_ZAC) as DAT_PRI, Max(PREMESTITEV.DAT_KON) as DAT_ODH, GOST.NAZIV,'+
                             'decode(GOST.STALNOST,1,null,STATUS_GOSTA.NAZIV) as Status, TIP_GOST.NAZIV as TIP_GOSTA, TIP_GOST.PREOBLACENJE, '+
                             'GOST.DAT_ROJSTVA,GOST.SPOL,GOST.DRZAVA_ID,PRIJAVA.SKUPINA_ID,'+
                             'PRIJAVA.REZERVACIJA_ID,PRIJAVA.POSTAVKA_ID, GOST.GOST_ID,GOST.CRM,GOST.NIVO_CLANSTVA '+
                      'from PREMESTITEV,TIP_GOST,PRIJAVA,GOST,STATUS_GOSTA '+
                      'where PRIJAVA.GOST_ID=GOST.GOST_ID(+) and GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID(+) and PRIJAVA.OBRAT_ID=:Obr'+//IntToStr(TekociObrat)+
                       ' and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '+
                       ' and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
                       ' and PREMESTITEV.PROSTOR_ID = :Prostor'+//IntToStr(sqlProstor['PROSTOR_ID']) +
                       ' and PRIJAVA.PRIJAVA_ID = :Prij'+//IntToStr(CurrPrij) +
                       ' group by PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH,GOST.NAZIV,decode(GOST.STALNOST,1,null,STATUS_GOSTA.NAZIV),TIP_GOST.NAZIV,TIP_GOST.PREOBLACENJE,'+
                                 'GOST.DAT_ROJSTVA,GOST.SPOL,GOST.DRZAVA_ID,PRIJAVA.SKUPINA_ID,'+
                                 'PRIJAVA.REZERVACIJA_ID,PRIJAVA.POSTAVKA_ID, GOST.GOST_ID, GOST.CRM, GOST.NIVO_CLANSTVA'), 'dbRecepc',Params3);

                      {'select PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH,GOST.NAZIV,GOST.DAT_ROJSTVA,GOST.SPOL,GOST.DRZAVA_ID from PRIJAVA,GOST '+
                      'where PRIJAVA.GOST_ID=GOST.GOST_ID(+) and PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+
                       ' and PRIJAVA.PRIJAVA_ID='+IntToStr(CurrPrij)), 'dbRecepc');}

          if dmSQLL.Prazno then begin
            Params2[0] := sqlProstor['PROSTOR_ID'];
            Params2[1] := CurrPrij;
            dmSQLL.QueryPrm(KonvertSQL.Prevedi_SQL(
                      'select Min(PREMESTITEV.DAT_ZAC) as DAT_PRI, Max(PREMESTITEV.DAT_KON) as DAT_ODH, GOST.NAZIV,'+
                             'decode(GOST.STALNOST,1,null,STATUS_GOSTA.NAZIV) as Status, TIP_GOST.NAZIV as TIP_GOSTA, TIP_GOST.PREOBLACENJE, '+
                             'GOST.DAT_ROJSTVA,GOST.SPOL,GOST.DRZAVA_ID,PRIJAVA.SKUPINA_ID, '+
                             'PRIJAVA.REZERVACIJA_ID,PRIJAVA.POSTAVKA_ID, GOST.GOST_ID, GOST.CRM, GOST.NIVO_CLANSTVA '+
                      'from PREMESTITEV,TIP_GOST,PRIJAVA,GOST,STATUS_GOSTA '+
                      'where PRIJAVA.GOST_ID=GOST.GOST_ID(+) and GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID(+) '+
                       ' and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '+
                       ' and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
                       ' and PREMESTITEV.PROSTOR_ID = :Prostor'+//IntToStr(sqlProstor['PROSTOR_ID']) +
                       ' and PRIJAVA.PRIJAVA_ID = :Prij'+//IntToStr(CurrPrij) +
                       ' group by PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH,GOST.NAZIV,decode(GOST.STALNOST,1,null,STATUS_GOSTA.NAZIV),TIP_GOST.NAZIV,TIP_GOST.PREOBLACENJE,'+
                                 'GOST.DAT_ROJSTVA,GOST.SPOL,GOST.DRZAVA_ID,PRIJAVA.SKUPINA_ID,'+
                                 'PRIJAVA.REZERVACIJA_ID,PRIJAVA.POSTAVKA_ID, GOST.GOST_ID, GOST.CRM, GOST.NIVO_CLANSTVA'), 'dbRecepc',Params2);
          end;

          if not dmSQLL.Prazno then begin

            if StatusGosta = '' then
              StatusGosta := dmSQLL.SQL.FieldByName('STATUS').AsString;

            if ImaRojstniDan then begin
              if RojstniDan then begin
                lblKlicaj.Enabled := true;    {ze drugi !!}
                RojsniDan.Font.Style := [fsBold];
              end
              else begin
                RojstniDan := true;
                DatumRojstva := Int(dmSQLL.SQL.FieldByName('DAT_ROJSTVA').AsDateTime);
                SpolGosta := dmSQLL.SQL.FieldByName('SPOL').AsString;
              end;
            end;

            if SAVA_Tocka_prm AND {(JeCRM = 0) AND} (dmSQLL.SQL.FieldByName('CRM').AsInteger=1) then begin
              Inc(JeCRM);
              if JeCRM = 1 then begin
                Nivo_CRM := dmSQLL.SQL.FieldByName('NIVO_CLANSTVA').AsInteger;
                Gost_CRM := dmSQLL.SQL.FieldByName('GOST_ID').AsFloat;
              end;
            end;

            {if not RojstniDan then begin
              RojstniDan := ImaRojstniDan;
              if RojstniDan then begin
                DatumRojstva := Int(dmSQLL.SQL.FieldByName('DAT_ROJSTVA').AsDateTime);
                SpolGosta := dmSQLL.SQL.FieldByName('SPOL').AsString;
              end;
            end;}

            if Int(dmSQLL.SQL.FieldByName('DAT_ODH').AsDateTime) = Int(DatumDo) then begin
              Inc(StOdhod);
              JeOdhod := true;
            end;

            if StGostov = 1 then begin
{              if ( (Recepcija_prm<>'PALACE') AND (Recepcija_prm<>'LARIX') )   OR
                 ( (Recepcija_prm='LARIX') AND
                   (Int(dmSQLL.SQL.FieldByName('DAT_PRI').AsDateTime)>=Int(DatumOd)) AND
                   (Int(dmSQLL.SQL.FieldByName('DAT_PRI').AsDateTime)<=Int(DatumDo)) )  OR
                 ( (Recepcija_prm='PALACE') AND
                   (Int(dmSQLL.SQL.FieldByName('DAT_ODH').AsDateTime)>Int(DatumDo)) ) then begin
{              if ((Recepcija_prm<>'PALACE') AND (Recepcija_prm<>'LARIX'))   OR
                 ((Int(dmSQLL.SQL.FieldByName('DAT_PRI').AsDateTime)>=Int(DatumOd)) AND
                  (Int(dmSQLL.SQL.FieldByName('DAT_PRI').AsDateTime)<=Int(DatumDo))) then begin}
              if ( (Recepcija_prm<>'LARIX') AND (Recepcija_prm <> 'DOBRNA'))   OR
                 ( ((Recepcija_prm='LARIX') OR (Recepcija_prm = 'DOBRNA')) AND
                   (Int(dmSQLL.SQL.FieldByName('DAT_PRI').AsDateTime)>=Int(DatumOd)) AND
                   (Int(dmSQLL.SQL.FieldByName('DAT_PRI').AsDateTime)<=Int(DatumDo)) ) then begin
                R_id := dmSQLL.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
                D_id := dmSQLL.SQL.FieldByName('POSTAVKA_ID').AsInteger;
              end
              else begin
                R_id := 0;
                D_id := 0;
              end;

              ZaporedniDan := Trunc(Int(DatumDo) - Int(dmSQLL.SQL.FieldByName('DAT_PRI').AsDateTime));
              if SobaricaPreoblacenje_prm AND (ZaporedniDan > 0) AND
                 (Trunc(Int(dmSQLL.SQL.FieldByName('DAT_ODH').AsDateTime) - Int(dmSQLL.SQL.FieldByName('DAT_PRI').AsDateTime))>=10) AND
                 (dmSQLL.SQL.FieldByName('PREOBLACENJE').AsInteger <> 0) AND
                 ((ZaporedniDan mod dmSQLL.SQL.FieldByName('PREOBLACENJE').AsInteger) = 0) then begin
                Preoblacenje.Enabled := True;
              end;

              if SobaricaPreoblacenje_prm then begin
                DatumPrih.Caption := FormatDateTime('dd.mm.yy',Int(dmSQLL.SQL.FieldByName('DAT_PRI').AsDateTime));
                DatumOdh.Caption :=  FormatDateTime('dd.mm.yy',Int(dmSQLL.SQL.FieldByName('DAT_ODH').AsDateTime));
              end
              else begin
                DatumPrih.Caption := DateToStr(Int(dmSQLL.SQL.FieldByName('DAT_PRI').AsDateTime));
                DatumOdh.Caption := DateToStr(Int(dmSQLL.SQL.FieldByName('DAT_ODH').AsDateTime));
              end;

              Skupina := dmSQLL.SQL.FieldByName('SKUPINA_ID').AsInteger;
              Drzava.Caption := OznakaDrzave(dmSQLL.SQL.FieldByName('DRZAVA_ID').AsInteger);
              if (Recepcija_prm='PALACE') OR (Recepcija_prm='HIT') then begin
                if Skupina<>0 then
                  NazivBivanja.Caption := NazivPartnerja(Skupina);
              end
              else if Recepcija_prm='BLED_GHT' then
                NazivBivanja.Caption := IntToStr(ZaporedniDan)
              else
                NazivBivanja.Caption := NazivStoritve(Bivanje,sqlGostiVSobi_L['STORITEV_ID']);

              TipGosta.Caption := dmSQLL.SQL.FieldByName('TIP_GOSTA').AsString;


           {   if (R_id<>0) OR (JeCRM=1) then begin
                dmSQLL.Query(KonvertSQL.Prevedi_SQL(
                       'select REZERV_DOLOCILA.OPOMBA_G '+
                       'from REZERV_DOLOCILA '+
                       'where nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                        ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(R_id)+
                        ' and REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(D_id)), 'dbRecepc');

                if (ID_oper=1) AND ((JeCRM=1) OR ((not dmSQLL.Prazno) AND (dmSQLL.SQL.FieldByName('OPOMBA_G').AsString<>''))) then begin
                  Detail.Height := 36;

                  QRMemo1.Lines.Text := dmSQLL.SQL.FieldByName('OPOMBA_G').AsString;

                  if JeCRM=1 then
                    QRMemo1.Lines.Text := NazivCRM_razreda(Nivo_CRM) + #13#10 + QRMemo1.Lines.Text;

                    // Gost_CRM := 0;
                end
                else begin
                  QRMemo1.Lines.Text := '';
                  Detail.Height := 26;
                end;
              end;  }
            end
            else begin
              ZaporedniDan := Trunc(Int(DatumDo) - Int(dmSQLL.SQL.FieldByName('DAT_PRI').AsDateTime));
              if SobaricaPreoblacenje_prm AND
                 (Trunc(Int(dmSQLL.SQL.FieldByName('DAT_ODH').AsDateTime) - Int(dmSQLL.SQL.FieldByName('DAT_PRI').AsDateTime))>=10) AND
                 ((ZaporedniDan mod dmSQLL.SQL.FieldByName('PREOBLACENJE').AsInteger) = 0) then begin
                Preoblacenje.Enabled := True;
              end;
            end;


          end;
        end;

        sqlGostiVSobi_L.Next;
      end;

      if StGostov<>0 then begin
        Gostov.Caption := IntToStr(StGostov);
        StatusG.Caption := StatusGosta;
        if RojstniDan then
          RojsniDan.Caption := DateToStr(Int(DatumRojstva));
          Spol.Caption := SpolGosta;
        if JeOdhod then begin
          Odhod.Caption := Odhod_Stat_str+' - ' + IntToStr(StOdhod);
        end;
      end
      else begin
        PozorCiscenje := false;
        if (SobaricaPozorCistiNaDan_prm<>0) {AND (DatumOd=Date) AND ( (frmSobarice.sqlProstor['STATUS_PROSTOR'] = 0) OR
                                                                       (frmSobarice.sqlProstor['STATUS_PROSTOR'] = 2) )} then begin
          Params2[0] := TekociObrat;
          Params2[1] := sqlProstor['PROSTOR_ID'];
          dmSQLL.QueryPrm(KonvertSQL.Prevedi_SQL(
                      'select Max(DAT_KON) as DAT_ODH '+
                      'from PREMESTITEV '+
                      'where PREMESTITEV.VRSTA_STORITVE = 3 '+
                       ' and STATUS = ''A'''+
                       ' and PRIJAVLJEN <> ''S''' +
                       ' and OBRAT_ID = :Obrat' +
                       ' and DAT_KON <= '+FormatSQLDate(DatumDo)+
                       ' and PROSTOR_ID = :Prostor'), 'dbRecepc',Params2);

          if not dmSQLL.Prazno then begin
            ZaporedniDan := Trunc(Int(DatumDo) - Int(dmSQLL.SQL.FieldByName('DAT_ODH').AsDateTime));
            if (ZaporedniDan>0) AND ((ZaporedniDan mod SobaricaPozorCistiNaDan_prm) = 0) then begin
              DatumPrih.Caption := 'IZPIRANJE';   //'ÈIŠÈENJE';
              PozorCiscenje := true;
            end;

          end
          else begin
            ZaporedniDan := Trunc(Int(DatumDo) - Int(MejniDatum_prm));
            if (ZaporedniDan mod SobaricaPozorCistiNaDan_prm) = 0 then begin
              DatumPrih.Caption := 'IZPIRANJE';   //'ÈIŠÈENJE';
              PozorCiscenje := true;
            end;
          end;
        end;
      end;

      if (R_id<>0) OR (JeCRM<>0) then begin
        Params2[0] := R_id;
        Params2[1] := D_id;
        Opomba_g := '';

        if g_ModulOpombe then begin
          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                 'select GET_OPOMBE_P_TXT('+IntToStr(PrvaPrij)+',4) as OPOMBA_G '+
                  ' from dual'), 'dbRecepc');
          if not dmSQL.Prazno then
            Opomba_g := dmSQL.SQL.FieldByName('OPOMBA_G').AsString
        end
        else begin
          dmSQLL.QueryPrm(KonvertSQL.Prevedi_SQL(
                 'select REZERV_DOLOCILA.OPOMBA_G '+
                 'from REZERV_DOLOCILA '+
                 'where nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                  ' and REZERV_DOLOCILA.REZERVACIJA_ID = :R_id'+//IntToStr(R_id)+
                  ' and REZERV_DOLOCILA.DOLOCILO_ID = :D_id'{+IntToStr(D_id)}), 'dbRecepc',Params2);
          if not dmSQLL.Prazno then
            Opomba_g := dmSQLL.SQL.FieldByName('OPOMBA_G').AsString
        end;

        if ((ID_oper=1) OR (JeCRM<>0)) AND ((JeCRM<>0) OR (Opomba_g<>'') {((not dmSQLL.Prazno) AND (dmSQLL.SQL.FieldByName('OPOMBA_G').AsString<>''))}) then begin
          Detail.Height := 36;

          if ID_oper=1 then
            QRMemo1.Lines.Text := Opomba_g //dmSQLL.SQL.FieldByName('OPOMBA_G').AsString
          else
            QRMemo1.Lines.Text := '';

          if JeCRM<>0 then begin
            if JeCRM<=1 then
              QRMemo1.Lines.Text := 'PZ STATUS: ' + NazivCRM_razreda(Nivo_CRM) + #13#10 + QRMemo1.Lines.Text
            else
              QRMemo1.Lines.Text := 'PZ STATUS: ' + IntToStr(JeCRM)+'x '+NazivCRM_razreda(Nivo_CRM) + #13#10 + QRMemo1.Lines.Text;
          end;

          if (ID_oper=1) AND (JeCRM<>0) then begin
            dmSQLcrm.Query(KonvertSQL.Prevedi_SQL(
                 'select OPOMBA from CRM_GOST_OPOMBE '+
                 ' where VRSTA_OPOMBE in (3,8) '+
                   ' and CRM_ID = '+FloatToStr(Gost_CRM)), 'dbRecepc');
            while not dmSQLcrm.SQL.EOF do begin
              QRMemo1.Lines.Text := QRMemo1.Lines.Text + #13#10 + dmSQLcrm.SQL.FieldByName('OPOMBA').AsString;
              dmSQLcrm.SQL.Next;
            end;
          end;
        end
        else begin
          QRMemo1.Lines.Text := '';
          Detail.Height := 26;
        end;
      end;


      if (frmSobarice.rgPrikaz.ItemIndex = 1) OR (frmSobarice.sqlProstor['STATUS_PROSTOR'] = 1)
                                              OR (frmSobarice.sqlProstor['STATUS_PROSTOR'] = 2)
                                              OR (StGostov<>0)
                                              OR PozorCiscenje then
        PrintBand := true
      else
        PrintBand := false;

      {if (StGostov=0) AND (frmSobarice.rgPrikaz.ItemIndex = 0) then
        PrintBand := false
      else
        PrintBand := true;}

      Params4[0] := DatumOd;
      Params4[1] := DatumDo;
      Params4[2] := TekociObrat;
      Params4[3] := sqlProstor['PROSTOR_ID'];
      dmSQLL.QueryPrm(KonvertSQL.Prevedi_SQL(
             'select REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_ID, '+
                    'REZERV_PROSTORI.KOLIKO_OSEB,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, '+
                    'REZERV_DOLOCILA.NAZIV_OSEBA as Naziv_dol,REZERV_PROSTORI.NAZIV_OSEBA as Naziv_sob, '+
                    'REZERV_DOLOCILA.GOST_ID, DRZAVA.OZNAKA, REZERV_DOLOCILA.OPOMBA_G, TIP_GOST.NAZIV as TIP_GOSTA, '+
                    'REZERV_DOLOCILA.STATUS_GOSTA '+
             'from REZERV_PROSTORI,REZERV_DOLOCILA, REZERVACIJA, DRZAVA, TIP_GOST '+
             'where REZERV_PROSTORI.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
              ' and REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID '+
              ' and REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '+
              ' and REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
              ' and REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID '+
              ' and REZERVACIJA.STATUS not in (''U'',''V'',''W'',''X'',''L'',''Y'') '+
              ' and nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
              ' and REZERV_PROSTORI.KOLIKO_OSEB>REZERV_PROSTORI.KORISTI_OSEB '+
              ' and REZERV_DOLOCILA.DATUM_ZAC >= :DatOd'+//FormatSQLDate(DatumOd) +
              ' and REZERV_DOLOCILA.DATUM_ZAC <= :DatDo'+//FormatSQLDate(DatumOd) +
              ' and REZERV_DOLOCILA.OBRAT_ID = :Obrat'+//IntToStr(TekociObrat)+
              ' and REZERV_PROSTORI.PROSTOR_ID = :Prostor'{+IntToStr(sqlProstor['PROSTOR_ID'])}), 'dbRecepc',Params4);

      if not dmSQLL.Prazno then begin
        PrintBand := true;
        GostovPrihod.Caption := '';
        TipGostaPrihod.Caption := '';
        DrzavaPrihod.Caption := '';
        QRMemo3.Lines.Text := '';

        while not dmSQLL.SQL.Eof do begin

          if GostovPrihod.Caption<>'' then
            GostovPrihod.Caption := GostovPrihod.Caption + '+';
          GostovPrihod.Caption := GostovPrihod.Caption + IntToStr(dmSQLL.SQL.FieldByName('KOLIKO_OSEB').AsInteger);

          if (TipGostaPrihod.Caption<>'') AND (TipGostaPrihod.Caption<>dmSQLL.SQL.FieldByName('TIP_GOSTA').AsString) then
            TipGostaPrihod.Caption := TipGostaPrihod.Caption + '+' + dmSQLL.SQL.FieldByName('TIP_GOSTA').AsString
          else
            TipGostaPrihod.Caption := dmSQLL.SQL.FieldByName('TIP_GOSTA').AsString;

          if (DrzavaPrihod.Caption<>'') AND (DrzavaPrihod.Caption<>dmSQLL.SQL.FieldByName('OZNAKA').AsString) then
            DrzavaPrihod.Caption := DrzavaPrihod.Caption + '+' + dmSQLL.SQL.FieldByName('OZNAKA').AsString
          else
            DrzavaPrihod.Caption := dmSQLL.SQL.FieldByName('OZNAKA').AsString;

          Gost_CRM := dmSQLL.SQL.FieldByName('GOST_ID').AsFloat;

          if (ID_oper=1) then begin
            if g_ModulOpombe then begin
              dmSQL.Query(KonvertSQL.Prevedi_SQL(
                     'select GET_OPOMBE_D_TXT('+IntToStr(dmSQLL.SQL.FieldByName('REZERVACIJA_ID').AsInteger)+','+
                                                IntToStr(dmSQLL.SQL.FieldByName('DOLOCILO_ID').AsInteger)+',4) as OPOMBA_G '+
                      ' from dual'), 'dbRecepc');
              if not dmSQL.Prazno then
                QRMemo3.Lines.Text := QRMemo3.Lines.Text + dmSQL.SQL.FieldByName('OPOMBA_G').AsString;
            end
            else
              QRMemo3.Lines.Text := QRMemo3.Lines.Text + TrimS(dmSQLL.SQL.FieldByName('OPOMBA_G').AsString,#13#10);
          end
          else
            QRMemo3.Lines.Text := '';

          if RezStatusGosta_prm and (Recepcija_prm<>'KRKA_ZDR') and
            (dmSQLL.SQL.FieldByName('STATUS_GOSTA').AsString<>'') AND (dmSQLL.SQL.FieldByName('STATUS_GOSTA').AsInteger > 1) then begin

            QRMemo3.Lines.Text := 'Status gosta: ' + NazivStatusGosta(dmSQLL.SQL.FieldByName('STATUS_GOSTA').AsInteger) + #13#10 + QRMemo3.Lines.Text;
          end;

          if SAVA_Tocka_prm AND (Gost_CRM<>0) AND JeCRM_Gost(Gost_CRM, Nivo, Stanje) then begin

            QRMemo3.Lines.Text := 'PZ STATUS: ' + Nivo + #13#10 + QRMemo3.Lines.Text;

            if (ID_oper=1) then begin
              dmSQLcrm.Query(KonvertSQL.Prevedi_SQL(
                   'select OPOMBA from CRM_GOST_OPOMBE '+
                   ' where VRSTA_OPOMBE in (3) '+
                     ' and CRM_ID = '+FloatToStr(Gost_CRM)), 'dbRecepc');
              while not dmSQLcrm.SQL.EOF do begin
                QRMemo3.Lines.Text := QRMemo3.Lines.Text + #13#10 + dmSQLcrm.SQL.FieldByName('OPOMBA').AsString;
                dmSQLcrm.SQL.Next;
              end;
            end;
          end;


          dmSQLL.SQL.Next;
        end;

        ChildPrihod.Enabled := true;
      end;

    end;

    dmSQLL.Free;
    dmSQLL:=Nil;
    dmSQLcrm.Free;
    dmSQLcrm:=Nil;
    sqlGostiVSobi_L.Close;

  end;

begin
  with dmListe do begin
    Gostov.Caption := '';
    StatusG.Caption := '';
    NazivBivanja.Caption := '';
    TipGosta.Caption := '';
    Drzava.Caption := '';
    DatumPrih.Caption := '';
    DatumOdh.Caption := '';
    RojsniDan.Caption := '';
    lblKlicaj.Enabled := false;
    Preoblacenje.Enabled := false;
    Odhod.Caption := '';
    Spol.Caption := '';

    QRMemo1.Lines.Text := '';
    Detail.Height := 26;
    ChildPrihod.Enabled := false;

    PostaviVrednostiGibanjaVSobi;

    if Recepcija_prm='DELFIN' then
      NazivBivanja.Caption := frmSobarice.sqlProstorNAZIV.AsString;
  end;
end;

procedure TQRSobarice.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  with dmListe,frmSobarice do begin

    QRLabel23.Enabled := false;

    if Recepcija_prm='DELFIN' then
      QRLabel4.Caption := 'Tip prostora'
    else if (Recepcija_prm='PALACE') OR (Recepcija_prm='HIT') then
      QRLabel4.Caption := 'Skupina';

    if Recepcija_prm='BLED_GHT' then begin
      QRLabel26.Enabled := true;
      TipGosta.Enabled := true;

      TipGosta.Left := 245;
      Drzava.Left := 380;
      NazivBivanja.Left := 440;
      //NazivBivanja.Width := 200 - TipGosta.Width - 2;
      TipGosta.Width := 135;
      NazivBivanja.Width := 36;

      QRLabel26.Left := 245;
      QRLabel1.Left := 380;
      QRLabel4.Left := 440;
      QRLabel4.Caption := 'Zap.dan';

    end
    else begin
      QRLabel26.Enabled := false;
      TipGosta.Enabled := false;
    end;


    if (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm = 'DELFIN') OR (Recepcija_prm = 'PALACE') then begin
      Detail.Font.Size := 10;
      Soba.Font.Size := 10;
      Soba.Font.Style :=[fsBold];
    end;

    if (Recepcija_prm = 'PALACE') then begin
      Detail.Height := 26;

      DatumPrih.Left := DatumPrih.Left - 10;
      QRLabel5.Left := QRLabel5.Left - 10;

      DatumOdh.Left := DatumOdh.Left - 15;
      QRLabel6.Left := QRLabel6.Left - 15;

      lblKlicaj.Left := lblKlicaj.Left - 30;
      RojsniDan.Left := RojsniDan.Left - 30;
      QRLabel7.Left := QRLabel7.Left - 30;
      QRLabel7.Caption := PrevedenTekst('Roj.dan');

      Spol.Left := Spol.Left - 45;
      QRLabel11.Left := QRLabel11.Left - 45;

      QRLabel23.Enabled := true;
    end;

    if SobaricaPreoblacenje_prm then begin
      QRLabel1.Left := QRLabel1.Left - 2;
      QRLabel5.Left := QRLabel5.Left - 12;
      QRLabel6.Left := QRLabel6.Left - 22;
      Drzava.Left := Drzava.Left - 2;
      DatumPrih.Left := DatumPrih.Left - 12;
      DatumOdh.Left := DatumOdh.Left - 22;
    end;

    if Int(DatumOd) = Int(DatumDo) then begin
      QRLabel3.Enabled := true;
      Datum_odhoda.Enabled := true;
      QRLabel14.Enabled := false;
      QRDatumOd.Enabled := false;
      QRLabel15.Enabled := false;
      QRDatumDo.Enabled := false;
    end
    else begin
      QRLabel3.Enabled := false;
      Datum_odhoda.Enabled := false;
      QRLabel14.Enabled := true;
      QRDatumOd.Enabled := true;
      QRLabel15.Enabled := true;
      QRDatumDo.Enabled := true;
    end;

    lblKlicaj.Enabled := false;

    {tblProstor.IndexFieldNames := 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID';
    tblProstor.SetRange([TekociObrat,0,OdSobe],[TekociObrat,0,DoSobe]);}
    sqlProstor.First;

    if rgOblika.ItemIndex = 1 then begin
      QRGroup1.Enabled := true;
    end
    else begin
      QRGroup1.Enabled := false;
    end;

    QRShape4.Enabled := (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='HIT') OR (Recepcija_prm='DELFIN') OR (Recepcija_prm='ADRIA') OR (Recepcija_prm='PALACE');
  end;
end;

procedure TQRSobarice.QRDatumOdPrint(sender: TObject; var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRSobarice.QRDatumDoPrint(sender: TObject; var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRSobarice.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Kap, Zas, Rez, Prost : Integer;
  Params2 : array[0..1] of Variant;
  Params3 : array[0..2] of Variant;
  dmSQL1 : TdmSql;
begin
  {PodajKapacitete(dmListe.TekociObrat,dmListe.DatumOd, Kap,Zas);
  QRSkupSobe.Caption := IntToStr(Kap);
  QRSkupZased.Caption := IntToStr(Zas);
  QRSkupProste.Caption := IntToStr(Kap - Zas);}

  QRMemo2.Lines.Text := '';
  Kap:=0; Zas:=0; Rez:=0; Prost:=0;

  dmSQL1:=TdmSql.Create(self);

  try
    if frmSobarice.IzbranaKat <> 0 then begin
      Params3[0] := frmSobarice.IzbranaKat;
      Params3[1] := dmListe.DatumOd;
      Params3[2] := dmListe.TekociObrat;
      dmSQL1.QueryPrm(KonvertSQL.Prevedi_SQL(
                  'SELECT  INVERTI.TIP_PROSTOR_ID, INVERTI.KAPACITETA, '+
                          '(INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDENO_Z) / INVERTI.KAPACITETA_L)) AS ZASEDENO, '+
                          '((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) + '+
                          ' (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJENO_Z) / INVERTI.KAPACITETA_L))) AS REZERVIRANO, '+
                          '(INVERTI.KAPACITETA - '+
                          ' ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDENO_Z) / INVERTI.KAPACITETA_L)) + '+
                          '  (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) + '+
                          '  (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJENO_Z) / INVERTI.KAPACITETA_L)))) AS PROSTO '+
                  'FROM INVERTI , TIP_PROSTOR '+
                  'WHERE TIP_PROSTOR.KATEGORIJA_ID = :Kat'+//IntToStr(frmSobarice.IzbranaKat)+
       ' AND INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                   ' AND INVERTI.PROSTOR_ID=0 '+
                   ' AND INVERTI.DATUM = :DatOd'+//FormatSQLDate(dmListe.DatumOd)+
                   ' AND INVERTI.OBRAT_ID = :Obr'{+IntToStr(dmListe.TekociObrat)}), 'dbRecepc',Params3);
    end
    else begin
      Params2[0] := dmListe.DatumOd;
      Params2[1] := dmListe.TekociObrat;
      dmSQL1.QueryPrm(KonvertSQL.Prevedi_SQL(
                  'SELECT  INVERTI.TIP_PROSTOR_ID, INVERTI.KAPACITETA, '+
                          '(INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDENO_Z) / INVERTI.KAPACITETA_L)) AS ZASEDENO, '+
                          '((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) + '+
                          ' (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJENO_Z) / INVERTI.KAPACITETA_L))) AS REZERVIRANO, '+
                          '(INVERTI.KAPACITETA - '+
                          ' ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDENO_Z) / INVERTI.KAPACITETA_L)) + '+
                          '  (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) + '+
                          '  (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJENO_Z) / INVERTI.KAPACITETA_L)))) AS PROSTO '+
                  'FROM INVERTI '+
                  'WHERE INVERTI.PROSTOR_ID=0 '+
                   ' AND INVERTI.DATUM = :DatOd'+//FormatSQLDate(dmListe.DatumOd)+
                   ' AND INVERTI.OBRAT_ID = :Obr'{+IntToStr(dmListe.TekociObrat)}), 'dbRecepc',Params2);
    end;

    while not dmSQL1.SQL.EOF do begin
      Kap  := Kap  + dmSQL1.SQL.FieldByName('KAPACITETA').AsInteger;
      Zas  := Zas  + dmSQL1.SQL.FieldByName('ZASEDENO').AsInteger;
      Rez  := Rez  + dmSQL1.SQL.FieldByName('REZERVIRANO').AsInteger;
      Prost:= Prost+ dmSQL1.SQL.FieldByName('PROSTO').AsInteger;

      QRMemo2.Lines.Text := QRMemo2.Lines.Text +
            RPad(NazivTipaSobe(dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger),22) +
            RPad(IntToStr(dmSQL1.SQL.FieldByName('KAPACITETA').AsInteger),10)+
            RPad(IntToStr(dmSQL1.SQL.FieldByName('ZASEDENO').AsInteger),10)+
            RPad(IntToStr(dmSQL1.SQL.FieldByName('REZERVIRANO').AsInteger),10)+
            RPad(IntToStr(dmSQL1.SQL.FieldByName('PROSTO').AsInteger),6)+#13;

      dmSQL1.SQL.Next;
    end;
  except
  end;

  SkupKap.Caption := IntToStr(Kap);
  SkupZas.Caption := IntToStr(Zas);
  SkupRez.Caption := IntToStr(Rez);
  SkupProst.Caption := IntToStr(Prost);
  dmSQL1.Free;
  dmSQL1:=Nil;
end;

procedure TQRSobarice.SkupSobePrint(sender: TObject; var Value: String);
begin
  Value := frmSobarice.S_Sobe.Text;
end;

procedure TQRSobarice.SkupGostiPrint(sender: TObject; var Value: String);
begin
  Value := frmSobarice.S_Osebe.Text;
end;

procedure TQRSobarice.StatusPrint(sender: TObject; var Value: String);
begin
  with frmSobarice do
    if sqlProstor['STATUS_PROSTOR'] = 1 then begin
      Value := Zased_Stat_str;

      if Zasedena_StatusSobe_prm AND (sqlProstor['STATUS_Z']<>1) then
        Value := PrevedenTekst('ZAS.-neoèiš.');
    end
    else if sqlProstor['STATUS_PROSTOR'] = 2 then
      Value := Neocis_Stat_str
    else if sqlProstor['STATUS_PROSTOR'] = 3 then
      Value := Neupor_Stat_str
    else if sqlProstor['STATUS_PROSTOR'] = 4 then
      Value := PrevedenTekst('Urgentno èišèenje')
    else begin
      Value := Prosta_Stat_str;

      if Prosta_StatusSobe_prm AND (sqlProstor['STATUS_Z']<>0) then
        Value := PrevedenTekst('Brezhibna');
    end;
end;

end.
