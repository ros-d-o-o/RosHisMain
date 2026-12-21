unit FormSobarice;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls, 
  MipsComp, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmSobarice = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    EditObrat: TEdit;
    EditDatumDo: TMaskEdit;
    EditDatumOd: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj_S: TBitBtn;
    Label5: TLabel;
    edtDoSobe: TEdit;
    Label6: TLabel;
    edtOdSobe: TEdit;
    grdSobarice: TStringGrid;
    btnTiskaj_P: TBitBtn;
    sqlProstor: TFDQuery;
    Label7: TLabel;
    rgOblika: TRadioGroup;
    Label8: TLabel;
    rgPrikaz: TRadioGroup;
    pnlSkupaj: TPanel;
    Label9: TLabel;
    Label10: TLabel;
    Label15: TLabel;
    S_VseSobe: TEdit;
    S_ZasSobe: TEdit;
    S_ProstSobe: TEdit;
    Label11: TLabel;
    S_Sobe: TEdit;
    Label12: TLabel;
    S_Osebe: TEdit;
    sqlGostiVSobi: TFDQuery;
    sqlGostiVSobiPRIJAVA_ID: TFloatField;
    sqlGostiVSobiSTORITEV_ID: TFloatField;
    sqlGostiVSobiDAT_KON: TDateTimeField;
    sqlGostiVSobiDAT_ZAC: TDateTimeField;
    BitBtn1: TBitBtn;
    sqlProstorPROSTOR_ID: TFloatField;
    sqlProstorSTATUS_PROSTOR: TFloatField;
    sqlProstorNAZIV: TStringField;
    sqlProstorNADSTROPJE: TFloatField;
    sqlProstorOPIS_LEGE: TStringField;
    sqlProstorRAJON: TStringField;
    cbKategorija: TComboBox;
    Label13: TLabel;
    BitBtn2: TBitBtn;
    sqlProstorSTATUS_Z: TFloatField;
    sqlGostiVSobiCENIK_AI: TFloatField;
    SpeedButton5: TSpeedButton;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnTiskaj_SClick(Sender: TObject);
    procedure grdSobariceEnter(Sender: TObject);
    procedure btnTiskaj_PClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cbKategorijaChange(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure grdSobariceDrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
  private
    { Private declarations }
    OdSobe,DoSobe : LongInt;
    St_sob,St_oseb : Integer;
  public
    { Public declarations }
    IzbranaKat : Integer;
    procedure ObdelajListoZaSobarice;
  end;

var
  frmSobarice: TfrmSobarice;

implementation

uses
  DataListe, OdjavaGlob, DataStor_Cenik, FormQR_Sobarice, DataSQL, 
  FormQR_PregledSob, UnitKonvertSQL, Global_params, UnitListeREC, UnitPrevod,
  FormOpombeCrmGost, FormStylesRcp, Appglob;

{$R *.DFM}


procedure TfrmSobarice.ObdelajListoZaSobarice;
var
  D : TDateTime;

  procedure PostaviSobe;
  begin
    with dmListe do begin
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select MIN(PROSTOR_ID) as Od_S from PROSTOR '+
                  ' where VRSTA_PROSTORA=0 AND OBRAT_ID='+IntToStr(TekociObrat)), 'dbRecepc');
      if not dmSQL.Prazno then
        OdSobe := dmSQL.SQL.FieldByName('Od_S').AsInteger
      else
        OdSobe := 0;

      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select MAX(PROSTOR_ID) as Do_S from PROSTOR '+
                  ' where VRSTA_PROSTORA=0 AND OBRAT_ID='+IntToStr(TekociObrat)), 'dbRecepc');
      if not dmSQL.Prazno then
        DoSobe := dmSQL.SQL.FieldByName('Do_S').AsInteger
      else
        DoSobe := 0;
    end;
  end;

begin
  with dmListe do begin
    SpeedButton5.Visible := SAVA_Tocka_prm;

    EditObrat.Text := NazivObrata(TekociObrat);

    cbKategorija.Visible := VecKategorij_prm;
    Label13.Visible := VecKategorij_prm;
    IzbranaKat := 0;

    if VecKategorij_prm then begin
      KreirajSeznamKategorij(0, dmListe.TekociObrat,dmListe.TekociObrat);
      with cbKategorija do begin
        Items.Assign(SeznamKategorij);
        cbKategorija.ItemIndex := 0;
      end;
    end;

    PostaviSobe;
    edtOdSobe.Text := IntToStr(OdSobe);
    edtDoSobe.Text := IntToStr(DoSobe);

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);
    //ActiveControl := edtOdSobe;

    DatumOd := Int(D);
    DatumDo := Int(D) + Frac(EncodeTime(23,59,59,0));

    if (Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'ADRIA') OR (Recepcija_prm = 'DOBRNA') then
      rgOblika.ItemIndex := 1
    else
      rgOblika.ItemIndex := 0;

    if (Recepcija_prm = 'UNIOR') OR (Recepcija_prm = 'ADRIA') OR (Recepcija_prm = 'DOBRNA') then
      rgPrikaz.ItemIndex := 1
    else
      rgPrikaz.ItemIndex := 0;

    FormActivate(Self);
   { PostaviPregled(Self); }

//    if not btnCancel.Enabled then
//      Show
//    else
      ShowModal;

    sqlProstor.Close;
  end;
end;

procedure TfrmSobarice.PostaviPregled(Sender: TObject);
var
  Row,CurSoba : LongInt;
  CurRajon,Stavek : string;
  JeOtrok : boolean;
  Params2 : array[0..1] of Variant;
  Params3 : array[0..2] of Variant;
  dmSQL1:TdmSql;
  PozorCiscenje : boolean;


  procedure PostaviSkupaj;
  var
    Kap, Zas : Integer;
  begin
    S_Sobe.Text := IntToStr(St_sob);
    S_Osebe.Text := IntToStr(St_oseb);

    PodajKapacitete(dmListe.TekociObrat,dmListe.DatumDo, Kap,Zas);
    S_VseSobe.Text := IntToStr(Kap);
    S_ZasSobe.Text := IntToStr(Zas);
    S_ProstSobe.Text := IntToStr(Kap - Zas);
  end;

  function ImaPodanPopust : boolean;
  begin
    with dmListe do begin
      Result := true;

      try
        sqlPopustGosta.Close;
        sqlPopustGosta.paramByName('Prijava').AsInteger:= sqlGostiVSobiPRIJAVA_ID.AsInteger;
        sqlPopustGosta.Open;

        if not sqlPopustGosta.EOF  AND
           (sqlPopustGostaPOPUST_ID.AsInteger<>0) then
          Result := true
        else
          Result := false;
        sqlPopustGosta.Close;
      except
      end;
    end;
  end;

  function ImaRojstniDan : boolean;
  var
    Y_g,M_g,D_g,
    Y_d,M_d,D_d : word;
  begin
    with dmListe do begin
      DecodeDate(dmSQL1.SQL.FieldByName('DAT_ROJSTVA').AsDateTime, Y_g,M_g,D_g);
      DecodeDate(DatumDo, Y_d,M_d,D_d);

      Result := (M_g = M_d) AND (D_g = D_d);

      JeOtrok := (Int(DatumDo) - Int(dmSQL1.SQL.FieldByName('DAT_ROJSTVA').AsDateTime)) <
                 ({dmRec_init.tblRec_initOTROK_STAR.value}Kuhinj_otrok_prm * 365);

      if JeOtrok AND (TekociObrat=1) AND (Recepcija_prm='UNIOR') then
        if not ImaPodanPopust then
          JeOtrok := false;
    end;
  end;

  function PreveriPozorCiscenjeOK : boolean;
  var
    Dni : integer;
  begin
    Result := false;
    PozorCiscenje := false;

    with dmListe do begin
      Params2[0] := TekociObrat;
      Params2[1] := sqlProstor['PROSTOR_ID'];
      dmSQL1.QueryPrm(KonvertSQL.Prevedi_SQL(
                  'select Max(DAT_KON) as DAT_ODH '+
                  'from PREMESTITEV '+
                  'where PREMESTITEV.VRSTA_STORITVE = 3 '+
                   ' and STATUS = ''A'''+
                   ' and PRIJAVLJEN <> ''S''' +
                   ' and OBRAT_ID = :Obrat' +
                   ' and DAT_KON <= '+FormatSQLDate(DatumDo)+
                   ' and PROSTOR_ID = :Prostor'), 'dbRecepc',Params2);

      if not dmSQL1.Prazno then begin
        Dni := Trunc(Int(DatumDo) - Int(dmSQL1.SQL.FieldByName('DAT_ODH').AsDateTime));
        if (Dni>0) AND ((Dni mod SobaricaPozorCistiNaDan_prm) = 0) then begin
          Result := true;
          PozorCiscenje := true;
        end;
      end
      else begin
        Dni := Trunc(Int(DatumDo) - Int(MejniDatum_prm));
        if (Dni mod SobaricaPozorCistiNaDan_prm) = 0 then begin
          Result := true;
          PozorCiscenje := true;
        end;
      end;
    end;
  end;

  procedure ObdelajCurSobo;
  var
    CurrPrij,Skupina : LongInt;
    ZaporedniDan : Integer;
    Status : string;
    OK : boolean;
  begin
    CurrPrij := -1;

    with dmListe do begin
      if sqlProstor['STATUS_PROSTOR'] = 1 then begin
        Status := Zased_Stat_str;

        if Zasedena_StatusSobe_prm AND (sqlProstor['STATUS_Z']<>1) then
          Status := PrevedenTekst('ZAS.-neoèiš.');
      end
      else if sqlProstor['STATUS_PROSTOR'] = 2 then
        Status := Neocis_Stat_str
      else if sqlProstor['STATUS_PROSTOR'] = 3 then
        Status := Neupor_Stat_str
      else if sqlProstor['STATUS_PROSTOR'] = 4 then
        Status := PrevedenTekst('Urgentno èišèenje')
      else begin
        Status := Prosta_Stat_str;

        if Prosta_StatusSobe_prm AND (sqlProstor['STATUS_Z']<>0) then
          Status := PrevedenTekst('Brezhibna');
      end;

(*        { select /*+ all_rows */ ....  }

      if SqlHint_prm then
        sqlGostiVSobi.SQL.Text :=
      'select /*+ all_rows */ premestitev.prijava_id, premestitev.storitev_id, premestitev.dat_zac, premestitev.dat_kon '+
      'from premestitev, prostor '+
      'where premestitev.obrat_id=prostor.obrat_id and '+
            'premestitev.vrsta_prostora=prostor.vrsta_prostora and '+
            'premestitev.prostor_id=prostor.prostor_id and '+
            'premestitev.dat_kon >= :DatOd and '+
            'premestitev.dat_zac < :DatDo and '+
            'premestitev.status=''A'' and '+
            '(premestitev.prijavljen=''D'' or '+
            ' (premestitev.prijavljen=''N'' and (premestitev.dat_placilo>=:DatOd and premestitev.dat_placilo<=:DatDo) '+
             ' ) '+
             ') and '+
            'premestitev.vrsta_storitve=3 and '+
            'prostor.obrat_id = :Obrat and '+
            'prostor.prostor_id = :Soba '+
      'order by premestitev.prijava_id,premestitev.status ';   *)




      sqlGostiVSobi.Close;
      sqlGostiVSobi.paramByName('DatOd').AsDateTime := DatumOd;
      sqlGostiVSobi.paramByName('DatDo').AsDateTime := DatumDo;
      sqlGostiVSobi.paramByName('Soba').AsInteger := CurSoba;
      sqlGostiVSobi.paramByName('Obrat').AsInteger := TekociObrat;
      sqlGostiVSobi.Prepare;
      sqlGostiVSobi.Open;



      if not sqlGostiVSobi.Eof then begin

        Inc(St_sob);

        while not sqlGostiVSobi.Eof do begin

          if CurrPrij<>sqlGostiVSobiPRIJAVA_ID.AsInteger then begin

            CurrPrij := sqlGostiVSobiPRIJAVA_ID.AsInteger;
            JeOtrok := false;

            Inc(St_oseb);
            Inc(Row);
            grdSobarice.RowCount := Row + 1;
            grdSobarice.Cells[1,Row] := CurRajon;
            grdSobarice.Cells[2,Row] := IntToStr(CurSoba);
            grdSobarice.Cells[3,Row] := Status;
            grdSobarice.Cells[14,Row]:= sqlProstorNAZIV.AsString;

                        {'select PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH,GOST.NAZIV,'+
                               'decode(GOST.STALNOST,1,null,STATUS_GOSTA.NAZIV) as Status,'+
                               'GOST.DAT_ROJSTVA,GOST.SPOL,GOST.DRZAVA_ID from PRIJAVA,GOST,STATUS_GOSTA '+
                        'where PRIJAVA.GOST_ID=GOST.GOST_ID(+) and GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID(+) and PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+
                         ' and PRIJAVA.PRIJAVA_ID='+IntToStr(CurrPrij)), 'dbRecepc');}
// Igor 05.04.2013 >>
            Params3[0] := TekociObrat;
            Params3[1] := sqlProstor['PROSTOR_ID'];
            Params3[2] := CurrPrij;
            dmSQL1.QueryPrm(KonvertSQL.Prevedi_SQL(
                        'select Min(PREMESTITEV.DAT_ZAC) as DAT_PRI, Max(PREMESTITEV.DAT_KON) as DAT_ODH, GOST.NAZIV,'+
                               {'decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)) as Status,'+}
                               'decode(GOST.STALNOST,1,null,STATUS_GOSTA.NAZIV) as Status, TIP_GOST.NAZIV as TIP_GOSTA, TIP_GOST.PREOBLACENJE, '+
                               'GOST.DAT_ROJSTVA,GOST.SPOL,GOST.DRZAVA_ID,PRIJAVA.SKUPINA_ID,PRIJAVA.OPOMBA, GOST.GOST_ID, GOST.CRM, GOST.NIVO_CLANSTVA, GOST.TIP_STALNOSTI_ID '+
                        'from PREMESTITEV,TIP_GOST,PRIJAVA,GOST,STATUS_GOSTA '+
                        'where PRIJAVA.GOST_ID=GOST.GOST_ID(+) and GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID(+) and PRIJAVA.OBRAT_ID=:Obr'+//IntToStr(TekociObrat)+
                         ' and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '+
                         ' and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
                         ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                         ' and PREMESTITEV.PROSTOR_ID = :Prostor'+//IntToStr(CurSoba) +
                         ' and PRIJAVA.PRIJAVA_ID = :Prij'+//IntToStr(CurrPrij) +
                         ' group by PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH,GOST.NAZIV,'+
                                   'decode(GOST.STALNOST,1,null,STATUS_GOSTA.NAZIV),TIP_GOST.NAZIV,TIP_GOST.PREOBLACENJE,'+
                                   'GOST.DAT_ROJSTVA,GOST.SPOL,GOST.DRZAVA_ID,PRIJAVA.SKUPINA_ID,PRIJAVA.OPOMBA,GOST.GOST_ID,GOST.CRM,GOST.NIVO_CLANSTVA,GOST.TIP_STALNOSTI_ID'), 'dbRecepc',Params3);
            OK := not dmSQL1.Prazno;

            if not OK then begin
              Params2[0] := sqlProstor['PROSTOR_ID'];
              Params2[1] := CurrPrij;
              dmSQL1.QueryPrm(KonvertSQL.Prevedi_SQL(
                        'select Min(PREMESTITEV.DAT_ZAC) as DAT_PRI, Max(PREMESTITEV.DAT_KON) as DAT_ODH, GOST.NAZIV,'+
                               {'decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)) as Status,'+}
                               'decode(GOST.STALNOST,1,null,STATUS_GOSTA.NAZIV) as Status, TIP_GOST.NAZIV as TIP_GOSTA, TIP_GOST.PREOBLACENJE, '+
                               'GOST.DAT_ROJSTVA,GOST.SPOL,GOST.DRZAVA_ID,PRIJAVA.SKUPINA_ID,PRIJAVA.OPOMBA, GOST.GOST_ID, GOST.CRM, GOST.NIVO_CLANSTVA, GOST.TIP_STALNOSTI_ID '+
                        'from PREMESTITEV,TIP_GOST,PRIJAVA,GOST,STATUS_GOSTA '+
                        'where PRIJAVA.GOST_ID=GOST.GOST_ID(+) and GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID(+) '+{and PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+}
                         ' and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '+
                         ' and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
                         ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                         ' and PREMESTITEV.PROSTOR_ID = :Prostor'+//IntToStr(CurSoba) +
                         ' and PRIJAVA.PRIJAVA_ID = :Prij'+//IntToStr(CurrPrij) +
                         ' group by PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH,GOST.NAZIV,'+
                                   'decode(GOST.STALNOST,1,null,STATUS_GOSTA.NAZIV),TIP_GOST.NAZIV,TIP_GOST.PREOBLACENJE,'+
                                   'GOST.DAT_ROJSTVA,GOST.SPOL,GOST.DRZAVA_ID,PRIJAVA.SKUPINA_ID,PRIJAVA.OPOMBA,GOST.GOST_ID,GOST.CRM,GOST.NIVO_CLANSTVA,GOST.TIP_STALNOSTI_ID'), 'dbRecepc',Params2);
// Igor 05.04.2013 <<
              OK := not dmSQL1.Prazno;
            end;

            if OK then begin
              grdSobarice.Cells[4,Row] := dmSQL1.SQL.FieldByName('NAZIV').AsString;

              if SAVA_Tocka_prm AND (dmSQL1.SQL.FieldByName('CRM').AsInteger=1) then begin
                grdSobarice.Cells[5,Row] := {'CRM '+} NazivCRM_razreda(dmSQL1.SQL.FieldByName('NIVO_CLANSTVA').AsInteger) + ' ' +
                                            dmSQL1.SQL.FieldByName('STATUS').AsString;
                grdSobarice.Cells[18,Row] := FloatToStr(dmSQL1.SQL.FieldByName('GOST_ID').AsFloat);
              end
              else if (Recepcija_prm = 'KRKA_ZDR') AND (dmSQL1.SQL.FieldByName('TIP_STALNOSTI_ID').AsInteger>=1) then begin
                grdSobarice.Cells[5,Row] := Trim(NazivTipStalnosti(dmSQL1.SQL.FieldByName('TIP_STALNOSTI_ID').AsInteger) + ' ' +
                                                 dmSQL1.SQL.FieldByName('STATUS').AsString);
                grdSobarice.Cells[18,Row] := '';
              end
              else begin
                grdSobarice.Cells[5,Row] := dmSQL1.SQL.FieldByName('STATUS').AsString;
                grdSobarice.Cells[18,Row] := '';
              end;
              grdSobarice.Cells[19,Row] := IntToStr(sqlGostiVSobiPRIJAVA_ID.AsInteger);

              ZaporedniDan := Trunc(Int(DatumDo) - Int(dmSQL1.SQL.FieldByName('DAT_PRI').AsDateTime));
              if SobaricaPreoblacenje_prm AND (ZaporedniDan > 0) AND
                 (Trunc(Int(dmSQL1.SQL.FieldByName('DAT_ODH').AsDateTime) - Int(dmSQL1.SQL.FieldByName('DAT_PRI').AsDateTime))>=10) AND
                 (dmSQL1.SQL.FieldByName('PREOBLACENJE').AsInteger <> 0) AND
                 ((ZaporedniDan mod dmSQL1.SQL.FieldByName('PREOBLACENJE').AsInteger) = 0) then begin
                grdSobarice.Cells[8,Row] := IntToStr(ZaporedniDan)+ ' POSTELJNINA';
              end
              else
                grdSobarice.Cells[8,Row] := IntToStr(ZaporedniDan);

              grdSobarice.Cells[9,Row]  := DateToStr(Int(dmSQL1.SQL.FieldByName('DAT_PRI').AsDateTime));
              grdSobarice.Cells[10,Row] := DateToStr(Int(dmSQL1.SQL.FieldByName('DAT_ODH').AsDateTime));

              if ImaRojstniDan then begin
                grdSobarice.Cells[11,Row] := DateToStr(Int(dmSQL1.SQL.FieldByName('DAT_ROJSTVA').AsDateTime));
                grdSobarice.Cells[12,Row] := dmSQL1.SQL.FieldByName('SPOL').AsString;
              end
              else begin
                grdSobarice.Cells[11,Row] := '';
                grdSobarice.Cells[12,Row] := '';
              end;

              if JeOtrok then
                grdSobarice.Cells[13,Row] := PrevedenTekst('DA')
              else
                grdSobarice.Cells[13,Row] := '';


              Skupina := dmSQL1.SQL.FieldByName('SKUPINA_ID').AsInteger;
              grdSobarice.Cells[17,Row] := dmSQL1.SQL.FieldByName('OPOMBA').AsString;

              grdSobarice.Cells[7,Row] := OznakaDrzave(dmSQL1.SQL.FieldByName('DRZAVA_ID').AsInteger);


              if PredponaNazivCenikov_prm then
                grdSobarice.Cells[6,Row] := NazivCenika_C(sqlGostiVSobi['CENIK_AI']) +
                                            NazivStoritve(Bivanje,sqlGostiVSobi['STORITEV_ID'])
              else
                grdSobarice.Cells[6,Row] := NazivStoritve(Bivanje,sqlGostiVSobi['STORITEV_ID']);

              grdSobarice.Cells[15,Row] := dmSQL1.SQL.FieldByName('TIP_GOSTA').AsString;
              if Skupina<>0 then
                grdSobarice.Cells[16,Row] := NazivPartnerja(Skupina)
              else
                grdSobarice.Cells[16,Row] := '';

            end;
          end;

          sqlGostiVSobi.Next;
        end;

      end
      else begin
        if (rgPrikaz.ItemIndex = 1) OR
           (sqlProstor['STATUS_PROSTOR'] = 1) OR
           (sqlProstor['STATUS_PROSTOR'] = 2) OR
           ((SobaricaPozorCistiNaDan_prm<>0) {AND (DatumOd=Date)}) then begin

          if (rgPrikaz.ItemIndex = 1) OR
             (sqlProstor['STATUS_PROSTOR'] = 1) OR
             (sqlProstor['STATUS_PROSTOR'] = 2) then begin
            OK := true;
            if ((SobaricaPozorCistiNaDan_prm<>0) {AND (DatumOd=Date)}) then
              PreveriPozorCiscenjeOK;
          end
          else
            OK := PreveriPozorCiscenjeOK;

          if OK then begin

            Inc(Row);
            grdSobarice.RowCount := Row + 1;
            grdSobarice.Cells[1,Row] := CurRajon;
            grdSobarice.Cells[2,Row] := IntToStr(CurSoba);
            grdSobarice.Cells[3,Row] := Status;
            grdSobarice.Cells[4,Row] := '';
            grdSobarice.Cells[5,Row] := '';
            grdSobarice.Cells[6,Row] := '';
            grdSobarice.Cells[7,Row] := '';
            grdSobarice.Cells[8,Row] := '';
            grdSobarice.Cells[9,Row] := '';
            grdSobarice.Cells[10,Row] := '';
            grdSobarice.Cells[11,Row] := '';
            grdSobarice.Cells[12,Row] := '';
            grdSobarice.Cells[13,Row] := '';
            grdSobarice.Cells[14,Row] := sqlProstorNAZIV.AsString;
            grdSobarice.Cells[15,Row] := '';
            grdSobarice.Cells[16,Row] := '';
            grdSobarice.Cells[17,Row] := '';
            grdSobarice.Cells[18,Row] := '';
            grdSobarice.Cells[19,Row] := '';

            if (SobaricaPozorCistiNaDan_prm<>0) {AND (DatumOd=Date)} AND PozorCiscenje then begin
              grdSobarice.Cells[8,Row] := 'IZPIRANJE';   //'ÈIŠÈENJE';
//              Params2[0] := TekociObrat;
//              Params2[1] := sqlProstor['PROSTOR_ID'];
//              dmSQL1.QueryPrm(KonvertSQL.Prevedi_SQL(
//                          'select Max(DAT_KON) as DAT_ODH '+
//                          'from PREMESTITEV '+
//                          'where PREMESTITEV.VRSTA_STORITVE = 3 '+
//                           ' and STATUS = ''A'''+
//                           ' and PRIJAVLJEN <> ''S''' +
//                           ' and OBRAT_ID = :Obrat' +
//                           ' and PROSTOR_ID = :Prostor'), 'dbRecepc',Params2);
//
//              if not dmSQL1.Prazno then begin
//                ZaporedniDan := Trunc(Int(DatumDo) - Int(dmSQL1.SQL.FieldByName('DAT_ODH').AsDateTime));
//                if (ZaporedniDan mod SobaricaPozorCistiNaDan_prm) = 0 then
//                  grdSobarice.Cells[8,Row] := 'IZPIRANJE';   //'ÈIŠÈENJE';
//
//                grdSobarice.Cells[9,Row]  := 'Zadnja prijava';
//                grdSobarice.Cells[10,Row] := DateToStr(Int(dmSQL1.SQL.FieldByName('DAT_ODH').AsDateTime));
//              end
//              else begin
//                ZaporedniDan := Trunc(Int(DatumDo) - Int(MejniDatum_prm));
//                if (ZaporedniDan mod SobaricaPozorCistiNaDan_prm) = 0 then
//                  grdSobarice.Cells[8,Row] := 'IZPIRANJE';   //'ÈIŠÈENJE';
//                grdSobarice.Cells[9,Row]  := 'Zadnja prijava';
//                grdSobarice.Cells[10,Row] := 'NI ZNANA';
//              end;
            end;
          end;

        end;
      end;
    end;
  end;

begin
  dmSQL1:=TdmSql.Create(self);

  with dmListe do begin
    Row := 0;
    grdSobarice.RowCount := 2;
    grdSobarice.Cells[1,1] := '';
    grdSobarice.Cells[2,1] := '';
    grdSobarice.Cells[3,1] := '';
    grdSobarice.Cells[4,1] := '';
    grdSobarice.Cells[5,1] := '';
    grdSobarice.Cells[6,1] := '';
    grdSobarice.Cells[7,1] := '';
    grdSobarice.Cells[8,1] := '';
    grdSobarice.Cells[9,1] := '';
    grdSobarice.Cells[10,1] := '';
    grdSobarice.Cells[11,1] := '';
    grdSobarice.Cells[12,1] := '';
    grdSobarice.Cells[13,1] := '';
    grdSobarice.Cells[14,1] := '';
    grdSobarice.Cells[15,1] := '';
    grdSobarice.Cells[16,1] := '';
    grdSobarice.Cells[17,1] := '';
    grdSobarice.Cells[18,1] := '';
    grdSobarice.Cells[19,1] := '';

    St_sob := 0;
    St_oseb := 0;
    PozorCiscenje := false;

    if IzbranaKat <> 0 then
      Stavek := 'select PROSTOR.PROSTOR_ID, PROSTOR.STATUS_PROSTOR, TIP_PROSTOR.NAZIV,'+
                       'PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.RAJON, PROSTOR.STATUS_Z '+
                'from PROSTOR, TIP_PROSTOR '+
                'where TIP_PROSTOR.KATEGORIJA_ID='+IntToStr(IzbranaKat)+
                 ' and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA '+
                 ' and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID '+
                 ' and PROSTOR.OBRAT_ID='+IntToStr(TekociObrat)+
                 ' and PROSTOR.VRSTA_PROSTORA=0 '+
                 ' and PROSTOR.PROSTOR_ID>='+IntToStr(OdSobe)+
                 ' and PROSTOR.PROSTOR_ID<='+IntToStr(DoSobe)
    else
      Stavek := 'select PROSTOR.PROSTOR_ID, PROSTOR.STATUS_PROSTOR, TIP_PROSTOR.NAZIV,'+
                       'PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.RAJON, PROSTOR.STATUS_Z '+
                'from PROSTOR, TIP_PROSTOR '+
                'where PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA '+
                 ' and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID '+
                 ' and PROSTOR.OBRAT_ID='+IntToStr(TekociObrat)+
                 ' and PROSTOR.VRSTA_PROSTORA=0 '+
                 ' and PROSTOR.PROSTOR_ID>='+IntToStr(OdSobe)+
                 ' and PROSTOR.PROSTOR_ID<='+IntToStr(DoSobe);


    if rgOblika.ItemIndex = 0 then
      Stavek := Stavek + ' order by PROSTOR.PROSTOR_ID'
    else
      Stavek := Stavek + ' order by PROSTOR.RAJON,PROSTOR.PROSTOR_ID';

    sqlProstor.Close;
    sqlProstor.SQL.Clear;
    sqlProstor.SQL.Add(Stavek);
    sqlProstor.Open;

    sqlGostiVSobi.Close;
    if DatumOd=Date then begin
      if (Recepcija_prm = 'HIT') then
        sqlGostiVSobi.SQL.Text := KonvertSQL.Prevedi_SQL(
        'select premestitev.prijava_id, premestitev.storitev_id, premestitev.cenik_ai, premestitev.dat_zac, premestitev.dat_kon '+
        'from premestitev '+
        {'where (premestitev.prijavljen=''D'' OR '+
             '  (premestitev.prijavljen=''N'' and premestitev.dat_kon>=:DatOd and premestitev.dat_kon<=:DatDo) '+
             '  ) and '+}
        'where premestitev.prijavljen<>''S'' and '+
             ' premestitev.dat_kon >= :DatOd and '+
             ' premestitev.dat_zac <= :DatDo and '+
             ' premestitev.status=''A'' and '+
             ' premestitev.vrsta_storitve=3 and '+
             ' premestitev.obrat_id = :Obrat and '+
             ' premestitev.prostor_id = :Soba '+
        ' order by premestitev.prijava_id')
      else
        sqlGostiVSobi.SQL.Text := KonvertSQL.Prevedi_SQL(
        'select premestitev.prijava_id, premestitev.storitev_id, premestitev.cenik_ai, premestitev.dat_zac, premestitev.dat_kon '+
        'from premestitev '+
        'where (premestitev.prijavljen=''D'' OR '+
             '  (premestitev.prijavljen=''N'' and premestitev.dat_placilo>=:DatOd and premestitev.dat_placilo<=:DatDo) '+
             '  ) and '+
             ' premestitev.dat_kon >= :DatOd and '+
             ' premestitev.dat_zac <= :DatDo and '+
             ' premestitev.status=''A'' and '+
             ' premestitev.vrsta_storitve=3 and '+
             ' premestitev.obrat_id = :Obrat and '+
             ' premestitev.prostor_id = :Soba '+
        ' order by premestitev.prijavljen,premestitev.prijava_id')

(*
select   PREMESTITEV.PRIJAVA_ID, PREMESTITEV.STORITEV_ID, PREMESTITEV.DAT_ZAC,
         PREMESTITEV.DAT_KON, R.RACUN_ID, R.DATUM_ODH
    from PREMESTITEV,
	     (select racun_id, max(trunc(datum_racuna)) as datum_odh from racuni
          group by racun_id) R
   where (   PREMESTITEV.PRIJAVLJEN = 'D'
          or (    PREMESTITEV.PRIJAVLJEN = 'N'
              and R.DATUM_ODH >= :DATOD
              and R.DATUM_ODH <= :DATDO
             )
         )
	 and PREMESTITEV.RACUN_ID_PLACILO = R.RACUN_ID(+)
     and PREMESTITEV.DAT_KON >= :DATOD
     and PREMESTITEV.DAT_ZAC <= :DATDO
     and PREMESTITEV.STATUS = 'A'
     and PREMESTITEV.VRSTA_STORITVE = 3
     and PREMESTITEV.OBRAT_ID = :OBRAT
     and PREMESTITEV.PROSTOR_ID = :SOBA
order by PREMESTITEV.PRIJAVA_ID
*)
    end
    else
      sqlGostiVSobi.SQL.Text := KonvertSQL.Prevedi_SQL(
        'select PRIJAVA_ID, MAX(STORITEV_ID) as STORITEV_ID, MAX(CENIK_AI) as CENIK_AI, MIN(DAT_ZAC) as DAT_ZAC, MAX(DAT_KON) as DAT_KON '+
        'from PREMESTITEV '+
        'where TRUNC(DAT_ZAC) <> TRUNC(DAT_KON) '+
       {  ' and premestitev.status=''A''' + }
         ' and (PRIJAVLJEN=''D'' OR '+
             '  PRIJAVLJEN=''N'' ) '+
         ' and DAT_KON >= :DatOd '+
         ' and DAT_ZAC <= :DatDo '+
         ' and VRSTA_STORITVE=3 '+
         ' and OBRAT_ID= :Obrat '+
         ' and PROSTOR_ID= :Soba '+
        ' group by PRIJAVA_ID '+
        ' order by PRIJAVA_ID');


    while not sqlProstor.Eof do begin
      CurSoba := sqlProstorPROSTOR_ID.AsInteger;
      CurRajon := sqlProstorRAJON.AsString;
      ObdelajCurSobo;

      sqlProstor.Next;
    end;

    PostaviSkupaj;
  end;

  dmSQL1.Free;
  dmSQL1:=Nil;
end;

procedure TfrmSobarice.EditDatumExit(Sender: TObject);
begin
  with dmListe do begin
    OdSobe := StrToInt(edtOdSobe.Text);
    DoSObe := StrToInt(edtDoSobe.Text);

    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text)) +
               Frac(EncodeTime(23,59,59,0));
  end;
end;

procedure TfrmSobarice.grdSobariceEnter(Sender: TObject);
begin
  with dmListe do begin
    OdSobe := StrToInt(edtOdSobe.Text);
    DoSObe := StrToInt(edtDoSobe.Text);

    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text)) +
               Frac(EncodeTime(23,59,59,0));
  end;

  PostaviPregled(Self);
end;

procedure TfrmSobarice.FormActivate(Sender: TObject);
begin
  grdSobarice.ColWidths[0] := 10;
  grdSobarice.ColWidths[1] := 40;
  grdSobarice.ColWidths[2] := 55;
  grdSobarice.ColWidths[3] := 60;
  grdSobarice.ColWidths[4] := 200;
  if SAVA_Tocka_prm OR (Recepcija_prm = 'KRKA_ZDR') then
    grdSobarice.ColWidths[5] := 100
  else
    grdSobarice.ColWidths[5] := 55;
  grdSobarice.ColWidths[6] := 200;
  grdSobarice.ColWidths[7] := 45;
  if SobaricaPreoblacenje_prm then
    grdSobarice.ColWidths[8] := 100
  else
    grdSobarice.ColWidths[8] := 75;
  grdSobarice.ColWidths[9] := 70;
  grdSobarice.ColWidths[10] := 70;
  grdSobarice.ColWidths[11] := 70;
  grdSobarice.ColWidths[12] := 40;
  grdSobarice.ColWidths[13] := 40;
  grdSobarice.ColWidths[14] := 150;
  grdSobarice.ColWidths[15] := 150;
  grdSobarice.ColWidths[16] := 180;
  grdSobarice.ColWidths[17] := 180;
  grdSobarice.ColWidths[18] := 100;
  grdSobarice.ColWidths[19] := 100;

  grdSobarice.Cells[1,0] := PrevedenTekst('Rajon');
  grdSobarice.Cells[2,0] := PrevedenTekst('Soba');
  grdSobarice.Cells[3,0] := PrevedenTekst('Status');
  grdSobarice.Cells[4,0] := PrevedenTekst('Ime gosta');
  grdSobarice.Cells[5,0] := PrevedenTekst('Status g.');
  grdSobarice.Cells[6,0] := PrevedenTekst('Tip gosta');
  grdSobarice.Cells[6,0] := PrevedenTekst('Naziv storitve');
  grdSobarice.Cells[7,0] := PrevedenTekst('Država');
  grdSobarice.Cells[8,0] := PrevedenTekst('Zaporedni dan');
  grdSobarice.Cells[9,0] := PrevedenTekst('Prihod');
  grdSobarice.Cells[10,0] := PrevedenTekst('Odhod');
  grdSobarice.Cells[11,0] := PrevedenTekst('Rojstni dan');
  grdSobarice.Cells[12,0] := PrevedenTekst('Spol');
  grdSobarice.Cells[13,0] := PrevedenTekst('Otrok');
  grdSobarice.Cells[14,0] := PrevedenTekst('Tip prostora');
  grdSobarice.Cells[15,0] := PrevedenTekst('Tip gosta');
  grdSobarice.Cells[16,0] := PrevedenTekst('Skupina');
  grdSobarice.Cells[17,0] := PrevedenTekst('Opomba');
  grdSobarice.Cells[18,0] := PrevedenTekst('Gost');
  grdSobarice.Cells[19,0] := PrevedenTekst('Prjava');

  grdSobarice.RowCount := 2;
  grdSobarice.Cells[1,1] := '';
  grdSobarice.Cells[2,1] := '';
  grdSobarice.Cells[3,1] := '';
  grdSobarice.Cells[4,1] := '';
  grdSobarice.Cells[5,1] := '';
  grdSobarice.Cells[6,1] := '';
  grdSobarice.Cells[7,1] := '';
  grdSobarice.Cells[8,1] := '';
  grdSobarice.Cells[9,1] := '';
  grdSobarice.Cells[10,1] := '';
  grdSobarice.Cells[11,1] := '';
  grdSobarice.Cells[12,1] := '';
  grdSobarice.Cells[13,1] := '';
  grdSobarice.Cells[14,1] := '';
  grdSobarice.Cells[15,1] := '';
  grdSobarice.Cells[16,1] := '';
  grdSobarice.Cells[17,1] := '';
  grdSobarice.Cells[18,1] := '';
  grdSobarice.Cells[19,1] := '';
end;

procedure TfrmSobarice.btnTiskaj_SClick(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila na tiskalnik?') then}
 if not (sqlProstor.Eof AND sqlProstor.Bof) then
    try
      if QRSobarice = nil then begin
        QRSobarice:=TQRSobarice.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRSobarice');
        Prevedi_formo(16, QRSobarice);
      end;

      TiskajSobarice(OdSobe,DoSobe, 1);
    finally
      QRSobarice.Free;
      QRSobarice:=Nil;
    end;
end;

procedure TfrmSobarice.BitBtn2Click(Sender: TObject);
begin
 if not (sqlProstor.Eof AND sqlProstor.Bof) then
    try
      if QRSobarice = nil then begin
        QRSobarice:=TQRSobarice.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRSobarice');
        Prevedi_formo(16, QRSobarice);
      end;

      TiskajSobarice(OdSobe,DoSobe, 2);
    finally
      QRSobarice.Free;
      QRSobarice:=Nil;
    end;
end;

procedure TfrmSobarice.btnTiskaj_PClick(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila na tiskalnik?') then}
    try
      if QRPregledSob = nil then begin
        QRPregledSob:=TQRPregledSob.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPregledSob');
        Prevedi_formo(16, QRPregledSob);
      end;

      TiskajPregledSob(grdSobarice,0);
    finally
      QRPregledSob.Free;
      QRPregledSob:=Nil;
    end;
end;

procedure TfrmSobarice.BitBtn1Click(Sender: TObject);
begin
    try
      if QRPregledSob = nil then begin
        QRPregledSob:=TQRPregledSob.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPregledSob');
        Prevedi_formo(16, QRPregledSob);
      end;

      TiskajPregledSob(grdSobarice,1);
    finally
      QRPregledSob.Free;
      QRPregledSob:=Nil;
    end;
end;

procedure TfrmSobarice.cbKategorijaChange(Sender: TObject);
begin
  with dmListe do
    IzbranaKat := dmListe.SifraKategorijeIzPozicije(cbKategorija.ItemIndex);
end;

procedure TfrmSobarice.SpeedButton5Click(Sender: TObject);
var
  Gost_id : double;
begin
  if SAVA_Tocka_prm AND (grdSobarice.Cells[17,grdSobarice.Row]<>'') then
    try
      Gost_id := StrToFloat(grdSobarice.Cells[17,grdSobarice.Row]);
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(Gost_id, 4);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;
end;

procedure TfrmSobarice.grdSobariceDrawCell(Sender: TObject; Col,
  Row: Integer; Rect: TRect; State: TGridDrawState);
var
  S : string;
  Bold : booleaN;
begin
  if (Col>0) AND (Row>0) AND
     SAVA_Tocka_prm AND (grdSobarice.Cells[18,Row]<>'') then begin

    S := grdSobarice.Cells[Col, Row];
    Bold := Col in [4,5];

    with Sender as TStringGrid do begin
      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
        Canvas.Font.Color:= clGreen;
//    if Bold then
      Canvas.Font.Style := [fsBold];

      ExtTextOut(Canvas.Handle, Rect.Left + 2, Rect.Top + 2, ETO_CLIPPED or
      ETO_OPAQUE, @Rect, PChar(S), Length(S), nil);

    end;
  end;
end;

end.
