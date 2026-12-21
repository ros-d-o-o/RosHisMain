unit FormOdhodiSaldo;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls, DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid;

type
  TfrmOdhodiSaldo = class(TForm)
    StatusBar1: TStatusBar;
    grdOdhodi: TDBGrid;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    EditObrat: TEdit;
    EditDatum: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    sqlSaldoOdhodi: TFDQuery;
    dssqlSaldoOdhodi: TDataSource;
    sqlSaldoOdhodiPRIJAVA_ID: TFloatField;
    sqlSaldoOdhodiPROSTOR_ID: TFloatField;
    sqlSaldoOdhodiOZNAKA: TStringField;
    sqlSaldoOdhodiDAT_PRI: TDateTimeField;
    sqlSaldoOdhodiDAT_ODH: TDateTimeField;
    sqlSaldoOdhodiTIP_OBROK_O: TStringField;
    sqlSaldoOdhodiPRIJAVLJEN: TStringField;
    sqlSaldoOdhodiDatumPrih: TDateTimeField;
    sqlSaldoOdhodiKoristi: TFloatField;
    sqlSaldoOdhodiPlaca: TFloatField;
    sqlSaldoOdhodiPopust: TFloatField;
    sqlSaldoOdhodiDolg: TFloatField;
    sqlRacun: TFDQuery;
    sqlRacunPrij: TFDQuery;
    sqlSaldoOdhodiOpisRacuna: TStringField;
    sqlPrijava: TFDQuery;
    sqlRacunRACUN_ID: TFloatField;
    sqlRacunDATUM_RACUNA: TDateTimeField;
    sqlRacunZNESEK_RACUNA: TFloatField;
    sqlRacunDOLG_RACUNA: TFloatField;
    sqlRacunVR_PROC_POPUST_1: TFloatField;
    sqlRacunVR_PROC_POPUST_2: TFloatField;
    sqlRacunVR_PROC_POPUST_3: TFloatField;
    sqlRacunVR_PROC_POPUST_4: TFloatField;
    sqlRacunZNESEK_POPUST_1: TFloatField;
    sqlRacunZNESEK_POPUST_2: TFloatField;
    sqlRacunZNESEK_POPUST_3: TFloatField;
    sqlRacunZNESEK_POPUST_4: TFloatField;
    sqlPrijavaVRSTA_STORITVE: TFloatField;
    sqlPrijavaPRIJAVLJEN: TStringField;
    sqlPrijavaSTATUS: TStringField;
    sqlPrijavaNAC_OBR_STORITEV: TFloatField;
    sqlPrijavaDAT_ZAC: TDateTimeField;
    sqlPrijavaDAT_KON: TDateTimeField;
    sqlPrijavaCENA_SIT: TFloatField;
    sqlPrijavaKOLICINA: TFloatField;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    SkupajKoristi: TEdit;
    SkupajPlaca: TEdit;
    SkupajPopust: TEdit;
    SkupajDolg: TEdit;
    SkupajGostov: TEdit;
    Label4: TLabel;
    sqlPrijavaCENA_VLT: TFloatField;
    sqlPrijavaVALUTA_ID: TFloatField;
    SkupajPosam: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label12: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    Label13: TLabel;
    Label14: TLabel;
    rgPrikaz: TRadioGroup;
    sqlSaldoOdhodiREZERVACIJA_ID: TFloatField;
    sqlSaldoOdhodiZNES_POSAMICNIH: TFloatField;
    sqlSaldoOdhodiOPOMBA: TStringField;
    sqlSaldoOdhodiIMEGOSTA: TStringField;
    sqlSaldoOdhodiSKUPINA: TStringField;
    sqlSO_mssql: TFDQuery;
    sqlPrijavaOBLIKA_STORITVE: TFloatField;
    sqlSaldoOdhodiZnesek_prosti: TFloatField;
    sqlRacunHOTEL_PROST: TFloatField;
    Label15: TLabel;
    SkupajSob: TEdit;
    sqlSaldoOdhodiPlacilo: TStringField;
    Label16: TLabel;
    rgOblika: TRadioGroup;
    sqlSaldoOdhodiTIP_PROSTOR_ID: TFloatField;
    sqlSaldoOdhodiNAZIV: TStringField;
    sqlRacunOBRAT_ID: TFloatField;
    sqlSO_osn: TFDQuery;
    sqlSaldoOdhodiPLACNIK: TStringField;
    sqlSaldoOdhodiTIP_PLACILO: TStringField;
    sqlSaldoOdhodiDOKUMENT: TStringField;
    sqlStoritveGosta: TFDQuery;
    sqlStoritveGostaVRSTA_STORITVE: TFloatField;
    sqlStoritveGostaSTORITEV_ID: TFloatField;
    sqlStoritveGostaVRSTA: TStringField;
    sqlStoritveGostaSTORITEV: TStringField;
    sqlStoritveGostaKOLICINA: TFloatField;
    sqlStoritveGostaZNESEK: TFloatField;
    sqlStoritveGostaObracun: TStringField;
    sqlStoritveGostaCena: TFloatField;
    sqlStoritveGostaDAVEK_PROC: TFloatField;
    sqlStoritveGostaVALUTA_ID: TFloatField;
    sqlStoritveGostaOZNAKA: TStringField;
    sqlStoritveGostaNAC_OBR_STORITEV: TFloatField;
    btnTiskajStor: TBitBtn;
    sqlStoritveGostaRACUN_PLACILO: TStringField;
    sqlStoritveGostaOsnova: TFloatField;
    sqlStoritveGostaV_Davek: TFloatField;
    sqlSaldoOdhodiPOGODBA_ID: TFloatField;
    sqlSaldoOdhodiCenik: TStringField;
    sqlSaldoOdhodiNOSILEC: TStringField;
    sqlSaldoOdhodiSTATUS: TStringField;
    sqlSaldoOdhodiCRM: TFloatField;
    sqlSaldoOdhodiNIVO_CLANSTVA: TFloatField;
    sqlSaldoOdhodiSTATUS_CRM: TStringField;
    sqlSaldoOdhodiPRIPADNOST: TStringField;
    sqlSaldoOdhodiWRM: TStringField;
    sqlSaldoOdhodiSTEVILO_BIVANJ: TFloatField;
    Panel1: TPanel;
    cbVsiVezaniObrati: TCheckBox;
    lblVezaniObrati: TLabel;
    sqlStoritveGosta_mssql: TFDQuery;
    sqlSaldoOdhodiTIP_STALNOSTI_ID: TFloatField;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure sqlSaldoOdhodiCalcFields(DataSet: TDataSet);
    procedure btnTiskajClick(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdOdhodiEnter(Sender: TObject);
    procedure sqlSaldoOdhodiFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure grdOdhodiTitleClick(Column: TColumn);
    procedure btnTiskajStorClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure sqlStoritveGostaCalcFields(DataSet: TDataSet);
    procedure grdOdhodiDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure cbVsiVezaniObratiClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    OdKreditor,DoKreditor, Sort : LongInt;

  public
    { Public declarations }
    procedure ObdelajOdhodeInSaldo;
  end;

var
  frmOdhodiSaldo: TfrmOdhodiSaldo;

implementation

uses
  DataListe, DataStor_Cenik, FormQR_OdhodiSaldo, OdjavaGlob, Global_params,
  UnitKonvertSQL, UnitListeREC, AppGlob, DataSQL, StrFunc, FormStylesRcp;


{$R *.DFM}

procedure TfrmOdhodiSaldo.ObdelajOdhodeInSaldo;

  procedure InitOdDoKreditor;
  begin
    OdKreditor := 0;
    DoKreditor := 0;
    edOdKred.Text := '';
    edDoKred.Text := '';
    NazivOdKred.Text := '';
    NazivDoKred.Text := '';
  end;

  procedure PostaviVidnostPolj;
  var
    I,K,P : integer;
  begin
    K := 8;
    for I:=0 to grdOdhodi.Columns.Count-1 do
      if grdOdhodi.Columns.Items[I].FieldName = 'NOSILEC' then
        K := I
      else if grdOdhodi.Columns.Items[I].FieldName = 'PRIPADNOST' then
        P := I;


    grdOdhodi.Columns.Items[K].Visible := Recepcija_prm = 'HIT';
    grdOdhodi.Columns.Items[P].Visible := (Recepcija_prm = 'HIT') OR ShowPripadnost_prm;

  end;

begin
  PostaviVidnostPolj;

  with dmListe do begin
    SeznamPoTipih := TStringList.Create;
    SeznamPoTipih.Clear;

    Sort := 1;

    EditObrat.Text := NazivObrata(TekociObrat);

    cbVsiVezaniObrati.Visible := VezaniObrati_prm;
    lblVezaniObrati.Visible := VezaniObrati_prm;
    cbVsiVezaniObratiClick(Self);

    DatumDo := Date;
    rgPrikaz.ItemIndex := 0;
    rgOblika.ItemIndex := 0;
    EditDatum.Text := DateToStr(DatumDo);
    InitOdDoKreditor;
    //ActiveControl := EditDatum;
    SkupajGostov.Text := FormatFloat('########0',0);
    SkupajSob.Text := FormatFloat('########0',0);
    SkupajKoristi.Text := FormatFloat('###,###,##0.00',0);
    SkupajPlaca.Text := FormatFloat('###,###,##0.00',0);
    SkupajPopust.Text := FormatFloat('###,###,##0.00',0);
    SkupajDolg.Text := FormatFloat('###,###,##0.00',0);
    SkupajPosam.Text := FormatFloat('###,###,##0.00',0);

    {PostaviPregled(Self);}

//   if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

  end;
end;

procedure TfrmOdhodiSaldo.PostaviPregled(Sender: TObject);
var
  Tip,OdK,DoK : LongInt;
  Stavek : string;

  procedure DolociSkupajZneske;
  var
    Index,S,G : Integer;
    SkupGostov,SkupSob,CurSoba : Integer;
    SkupKoristi,SkupPlaca,SkupPopust,SkupDolg,SkupPosam : Double;
  begin
    with dmListe do begin
      sqlSaldoOdhodi.DisableControls;
      if SeznamPoTipih=nil then
        SeznamPoTipih:=TStringList.Create;

      SeznamPoTipih.Clear;
      SeznamPoTipih.Sorted := True;

      SkupGostov := 0;
      SkupSob := 0;
      SkupKoristi := 0;
      SkupPlaca := 0;
      SkupPopust := 0;
      SkupDolg := 0;
      SkupPosam := 0;
      CurSoba := 0;

      sqlSaldoOdhodi.First;
      while not sqlSaldoOdhodi.Eof do begin

        if SeznamPoTipih.Find(sqlSaldoOdhodiTIP_PROSTOR_ID.AsString, Index) then begin
          S := Integer(SeznamPoTipih.Objects[Index]) div 1000;
          G := Integer(SeznamPoTipih.Objects[Index]) mod 1000;
          SeznamPoTipih.Delete(Index);

          if CurSoba<>sqlSaldoOdhodiPROSTOR_ID.AsInteger then
            Inc(S);
          Inc(G);
          SeznamPoTipih.AddObject(sqlSaldoOdhodiTIP_PROSTOR_ID.AsString,
                                  Pointer(S*1000+G));
        end
        else
          SeznamPoTipih.AddObject(sqlSaldoOdhodiTIP_PROSTOR_ID.AsString,
                                  Pointer(1001));

        Inc(SkupGostov);
        if CurSoba<>sqlSaldoOdhodiPROSTOR_ID.AsInteger then begin
          CurSoba := sqlSaldoOdhodiPROSTOR_ID.AsInteger;
          Inc(SkupSob);
        end;


        SkupKoristi := SkupKoristi + sqlSaldoOdhodiKoristi.AsFloat;
        SkupPlaca := SkupPlaca  + sqlSaldoOdhodiPlaca.AsFloat;
        SkupPopust := SkupPopust + sqlSaldoOdhodiPopust.AsFloat;
        SkupDolg := SkupDolg + sqlSaldoOdhodiDolg.AsFloat;
//        SkupPosam := SkupPosam + sqlSaldoOdhodiZnes_posamicnih.AsFloat;
        SkupPosam := SkupPosam + sqlSaldoOdhodiZnesek_prosti.AsFloat;

        sqlSaldoOdhodi.Next;
      end;

      SkupajGostov.Text := FormatFloat('########0',SkupGostov);
      SkupajSob.Text := FormatFloat('########0',SkupSob);
      SkupajKoristi.Text := FormatFloat('###,###,##0.00',SkupKoristi);
      SkupajPlaca.Text := FormatFloat('###,###,##0.00',SkupPlaca);
      SkupajPopust.Text := FormatFloat('###,###,##0.00',SkupPopust);
      SkupajDolg.Text := FormatFloat('###,###,##0.00',SkupDolg);
      SkupajPosam.Text := FormatFloat('###,###,##0.00',SkupPosam);

      sqlSaldoOdhodi.First;
      sqlSaldoOdhodi.EnableControls;
    end;
  end;

begin
  with dmListe do begin
    if (OdKreditor<>0) OR (DoKreditor<>0) then begin
      if (OdKreditor<>0) then
        OdK := OdKreditor
      else
        OdK := DoKreditor;
      if (DoKreditor<>0) then
        DoK := DoKreditor
      else
        DoK := OdKreditor;
    end
    else begin
      OdK := 0;
      DoK := 2147483647;
    end;

    DatumDo := Int(DatumDo) + EncodeTime(23,59,0,0);

    if rgPrikaz.ItemIndex = 0 then
      sqlSaldoOdhodi.Filtered := true
    else
      sqlSaldoOdhodi.Filtered := false;

    case rgOblika.ItemIndex of
      1 : Tip := 1;
      2 : Tip := 0;
     else Tip := 2;
    end;

    sqlSaldoOdhodi.Close;

    if MsSQL then begin
//      sqlSaldoOdhodi.SQL.Text := sqlSO_mssql.SQL.Text
      Stavek := sqlSO_mssql.SQL.Text;
      sqlSaldoOdhodi.SQL.Text := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);
    end
    else begin
//      sqlSaldoOdhodi.SQL.Text := sqlSO_osn.SQL.Text;
      Stavek := sqlSO_osn.SQL.Text;
      sqlSaldoOdhodi.SQL.Text := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);
    end;

    case Sort of
      0 :  sqlSaldoOdhodi.SQL.Text := sqlSaldoOdhodi.SQL.Text + ' ORDER BY GOST.NAZIV';
      1 :  sqlSaldoOdhodi.SQL.Text := sqlSaldoOdhodi.SQL.Text + ' ORDER BY PREMESTITEV.PROSTOR_ID';
      2 :  sqlSaldoOdhodi.SQL.Text := sqlSaldoOdhodi.SQL.Text + ' ORDER BY PARTNER.NAZIV,PREMESTITEV.PROSTOR_ID';
      3 :  sqlSaldoOdhodi.SQL.Text := sqlSaldoOdhodi.SQL.Text + ' ORDER BY PRIJAVA.REZERVACIJA_ID,PREMESTITEV.PROSTOR_ID';
      4 :  sqlSaldoOdhodi.SQL.Text := sqlSaldoOdhodi.SQL.Text + ' ORDER BY PLACNIK.PLACNIK,PREMESTITEV.PROSTOR_ID';
      5 :  sqlSaldoOdhodi.SQL.Text := sqlSaldoOdhodi.SQL.Text + ' ORDER BY OSEBJE.NAZIV,PREMESTITEV.PROSTOR_ID';
      6 :  sqlSaldoOdhodi.SQL.Text := sqlSaldoOdhodi.SQL.Text + ' ORDER BY PRIJAVA.PRIPADNOST,PREMESTITEV.PROSTOR_ID';
      7 :  sqlSaldoOdhodi.SQL.Text := sqlSaldoOdhodi.SQL.Text + ' ORDER BY PREMESTITEV.POGODBA_ID desc,PREMESTITEV.PROSTOR_ID';
      else sqlSaldoOdhodi.SQL.Text := sqlSaldoOdhodi.SQL.Text + ' ORDER BY PREMESTITEV.PROSTOR_ID';
    end;

    sqlSaldoOdhodi.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlSaldoOdhodi.ParamByName('VValuta').AsInteger := VodilnaValuta_prm;
    sqlSaldoOdhodi.ParamByName('OdKred').AsInteger := OdK;
    sqlSaldoOdhodi.ParamByName('DoKred').AsInteger := DoK;
    sqlSaldoOdhodi.paramByName('Datum').AsDateTime:=Int(DatumDo);
    sqlSaldoOdhodi.paramByName('Tip').AsInteger:=Tip;
    sqlSaldoOdhodi.Open;

     { PREMESTITEV.VRSTA_PROSTORA = 0  AND }

    DolociSkupajZneske;
  end;
end;

procedure TfrmOdhodiSaldo.EditDatumExit(Sender: TObject);
begin
  with dmListe do begin
    DatumDo := Int(StrToDate(EditDatum.Text));

    if DatumDo = Date then
      rgPrikaz.ItemIndex := 0
    else
      rgPrikaz.ItemIndex := 1;

    {PostaviPregled(Self);}
  end;
end;

procedure TfrmOdhodiSaldo.sqlSaldoOdhodiCalcFields(DataSet: TDataSet);
var
  Pog : Integer;
  Koristi_Prosti,
  Placa_Prosti,Popust_prosti : Double;

  function PrijavaJeNosilec(Prijava : LongInt) : boolean;
  begin
    sqlRacun.Close;
    sqlRacun.paramByName('Prijava').AsInteger:=Prijava;
    sqlRacun.Open;

    Result := not (sqlRacun.Eof AND sqlRacun.Bof);
  end;

  function PrijavaJePovezana(Prijava : LongInt) : boolean;
  begin
    sqlRacunPrij.Close;
    sqlRacunPrij.paramByName('Prijava').AsInteger:=Prijava;
    sqlRacunPrij.Open;

    Result := not (sqlRacunPrij.Eof AND sqlRacunPrij.Bof);
  end;

  procedure DolociKoriscenoVrednost(Prijava : LongInt);
  var
    KoristiVred : Double;

    function KolicinaStoritve : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      with dmListe do begin
        DatumPrijOd := Int(sqlPrijava['DAT_ZAC']);
        DatumPrijDo := Int(sqlPrijava['DAT_KON']);

        if DatumPrijOd < Int(DatumDo) then
          DatStorOd := DatumPrijOd
        else
          DatStorOd := Int(DatumDo);

        if (sqlPrijava['STATUS'] = 'A') AND (sqlPrijava['PRIJAVLJEN'] = 'D') then
          DatStorDo := Int(DatumDo)
        else begin
          if DatumPrijDo < Int(DatumDo) then
            DatStorDo := DatumPrijDo
          else
            DatStorDo := Int(DatumDo);
        end;

        Result := DatStorDo - DatStorOd;
      end;
    end;

    procedure ObdelajHotelskeStoritve;
    var
      Koliko,Cena : Double;
    begin
      Koliko := KolicinaStoritve;

      Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                            sqlPrijavaCENA_VLT.AsFloat,
                            sqlPrijavaVALUTA_ID.AsInteger,
                            Date);

      if Koliko<>0 then begin
        KoristiVred := KoristiVred + (Koliko * Cena);

        if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
          Koristi_Prosti := Koristi_Prosti + (Koliko * Cena);
      end;
    end;

    procedure ObdelajDodatneStoritve;
    var
      Cena : Double;
    begin
      with dmListe do begin
        if (sqlPrijava['DAT_ZAC'] <= DatumDo) then begin

          if (sqlPrijavaCENA_SIT.AsFloat = 0) AND (sqlPrijavaCENA_VLT.AsFloat <> 0) then
            Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                                  sqlPrijavaCENA_VLT.AsFloat,
                                  sqlPrijavaVALUTA_ID.AsInteger,
                                  Date)
          else
            Cena := sqlPrijavaCENA_SIT.AsFloat;

          KoristiVred := KoristiVred + (sqlPrijavaKOLICINA.value * Cena);

          if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
            Koristi_Prosti := Koristi_Prosti + (sqlPrijavaKOLICINA.value * Cena);

        end;
      end;
    end;

  begin
    KoristiVred := 0;
    Koristi_Prosti := 0;

    sqlPrijava.Close;
    sqlPrijava.paramByName('Prijava').AsInteger:=Prijava;
    sqlPrijava.Open;

    while not sqlPrijava.Eof do begin

      if (sqlPrijava['VRSTA_STORITVE'] = Bivanje) OR
         (sqlPrijava['VRSTA_STORITVE'] = Dajatve) then
        ObdelajHotelskeStoritve
      else begin
        if sqlPrijavaOBLIKA_STORITVE.AsInteger = 1 then
          ObdelajHotelskeStoritve
        else
          ObdelajDodatneStoritve;
      end;

      sqlPrijava.Next;
    end;

    sqlSaldoOdhodi['Koristi'] := KoristiVred;
  end;

  procedure DolociPlacanoVrednost(Prijava : LongInt);
  var
    Vrednost,PlacaVred,PopustVred : Double;
  begin
    PlacaVred := 0;
    PopustVred := 0;

    Placa_Prosti := 0;
    Popust_Prosti := 0;

    sqlRacun.First;

    while not sqlRacun.EOF do begin

      {if (tblRacuni['DATUM_RACUNA'] < DatumDo) then begin}

        Vrednost := sqlRacunZNESEK_RACUNA.AsFloat -
                    sqlRacunDOLG_RACUNA.AsFloat;

        if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND
           (not Je_v_EvroObdobju(sqlRacunOBRAT_ID.AsInteger,sqlRacunDATUM_RACUNA.Value)) then
          Vrednost := Vrednost / 239.64;

        PlacaVred := PlacaVred + Vrednost;

        if sqlRacunHOTEL_PROST.AsInteger = 1 then
          Placa_Prosti := Placa_Prosti + Vrednost;



        Vrednost := sqlRacunVR_PROC_POPUST_1.AsFloat +
                    sqlRacunZNESEK_POPUST_1.AsFloat +
                    sqlRacunVR_PROC_POPUST_2.AsFloat +
                    sqlRacunZNESEK_POPUST_2.AsFloat +
                    sqlRacunVR_PROC_POPUST_3.AsFloat +
                    sqlRacunZNESEK_POPUST_3.AsFloat +
                    sqlRacunVR_PROC_POPUST_4.AsFloat +
                    sqlRacunZNESEK_POPUST_4.AsFloat;

        if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND
           (not Je_v_EvroObdobju(sqlRacunOBRAT_ID.AsInteger,sqlRacunDATUM_RACUNA.Value)) then
          Vrednost := Vrednost / 239.64;

        PopustVred := PopustVred + Vrednost;

        if sqlRacunHOTEL_PROST.AsInteger = 1 then
          Popust_Prosti := Popust_Prosti + Vrednost;

      {end;}

      sqlRacun.Next;
    end;

    sqlSaldoOdhodi['Placa'] := PlacaVred;
    sqlSaldoOdhodi['Popust']:= PopustVred;
  end;

 { function ZnesekPosamicnihStoritev(Prijava : LongInt) : Double;
  begin
    Result := 0;

    with dmListe do begin
      SQL_Posamicne_prij.Close;
      SQL_Posamicne_prij.paramByName('Prijava').AsInteger:=Prijava;
      SQL_Posamicne_prij.Open;

      if not (SQL_Posamicne_prij.Eof AND SQL_Posamicne_prij.Bof) then
        Result := SQL_Posamicne_prijVREDNOST.AsFloat;
    end;
  end;  }


begin
  sqlSaldoOdhodi['DatumPrih'] := Int(sqlSaldoOdhodiDAT_PRI.AsDateTime);

  DolociKoriscenoVrednost(sqlSaldoOdhodiPRIJAVA_ID.AsInteger);

  if PrijavaJeNosilec(sqlSaldoOdhodiPRIJAVA_ID.AsInteger) then begin
    sqlSaldoOdhodi['OpisRacuna'] := IntToStr(sqlRacun['RACUN_ID'])+' - nosilec';
    DolociPlacanoVrednost(sqlSaldoOdhodiPRIJAVA_ID.AsInteger);
  end
  else if PrijavaJePovezana(sqlSaldoOdhodiPRIJAVA_ID.AsInteger) then
    sqlSaldoOdhodi['OpisRacuna'] := IntToStr(sqlRacunPrij['RACUN_ID'])+' - povezan'
  else
    sqlSaldoOdhodi['OpisRacuna'] := '';

  if (sqlSaldoOdhodiPOGODBA_ID.Value=0) OR (sqlSaldoOdhodiPOGODBA_ID.Value>IND_CENIK) then
    Pog := IND_CENIK
  else
    Pog := sqlSaldoOdhodiPOGODBA_ID.AsInteger;
  sqlSaldoOdhodi['Cenik'] := NazivCenika(Pog);

  sqlSaldoOdhodi['Dolg'] := sqlSaldoOdhodiKoristi.AsFloat -
                            sqlSaldoOdhodiPlaca.AsFloat -
                            sqlSaldoOdhodiPopust.AsFloat;

  sqlSaldoOdhodi['Znesek_prosti'] :=  Koristi_Prosti - Placa_Prosti - Popust_Prosti;
  {sqlSaldoOdhodi['Znesek_prosti'] := ZnesekPosamicnihStoritev(sqlSaldoOdhodiPRIJAVA_ID.AsInteger);}

  if sqlSaldoOdhodiREZERVACIJA_ID.AsInteger <> 0 then begin
    try
      sqlSaldoOdhodi['Placilo'] := Trim(sqlSaldoOdhodiPLACNIK.AsString) + ' ' +
                                   Trim(sqlSaldoOdhodiTIP_PLACILO.AsString) + ' ' +
                                   Trim(sqlSaldoOdhodiDOKUMENT.AsString);

      {dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select REZERVACIJA.NAR_PARTNER_ID, PARTNER.NAZIV, PLACILO.TIP_PLACILO,REZERVACIJA.DOKUMENT '+
                  'from REZERVACIJA,PLACILO,PARTNER '+
                  'where REZERVACIJA.NAR_PARTNER_ID=PARTNER.PARTNER_ID(+) '+
                   ' and REZERVACIJA.PLACILO_ID=PLACILO.TIP_PLACILO_ID(+) '+
                   ' and REZERVACIJA.REZERVACIJA_ID='+IntToStr(sqlSaldoOdhodiREZERVACIJA_ID.AsInteger)), 'dbRecepc');

      if not dmSQL.Prazno AND ((Trim(dmSQL.SQL.FieldByName('NAZIV').AsString)<>'')OR
                               (Trim(dmSQL.SQL.FieldByName('TIP_PLACILO').AsString)<>'')OR
                               (Trim(dmSQL.SQL.FieldByName('DOKUMENT').AsString)<>''))  then
        sqlSaldoOdhodi['Placilo'] := Trim(dmSQL.SQL.FieldByName('NAZIV').AsString) + ' ' +
                                     Trim(dmSQL.SQL.FieldByName('TIP_PLACILO').AsString) + ' ' +
                                     Trim(dmSQL.SQL.FieldByName('DOKUMENT').AsString);}
    except
    end;
  end;

  if SAVA_Tocka_prm AND (sqlSaldoOdhodiCRM.AsInteger=1) then begin
    sqlSaldoOdhodiSTATUS_CRM.AsString := NazivCRM_razreda(sqlSaldoOdhodiNIVO_CLANSTVA.AsInteger) + ' ' +
                                         sqlSaldoOdhodiSTATUS.AsString;
  end

  else if (Recepcija_prm = 'KRKA_ZDR') AND (sqlSaldoOdhodiTIP_STALNOSTI_ID.AsInteger>=1) then begin
    sqlSaldoOdhodiSTATUS_CRM.AsString := Trim(NazivTipStalnosti(sqlSaldoOdhodiTIP_STALNOSTI_ID.AsInteger) + ' ' +
                                         sqlSaldoOdhodiSTATUS.AsString);
  end

  else if (Recepcija_prm = 'LARIX') AND (sqlSaldoOdhodiWRM.AsString='D') then begin
    sqlSaldoOdhodiSTATUS_CRM.AsString := 'WRM '+ sqlSaldoOdhodiSTATUS.AsString;
  end

  else
    sqlSaldoOdhodiSTATUS_CRM.AsString := sqlSaldoOdhodiSTATUS.AsString;

end;

procedure TfrmOdhodiSaldo.btnTiskajClick(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila na tiskalnik?') then }
    try
      if QROdhodiSaldo = nil then begin
        QROdhodiSaldo:=TQROdhodiSaldo.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QROdhodiSaldo');
        Prevedi_formo(16, QROdhodiSaldo);
      end;

      TiskajListoOdhodovSaldi(0);
    finally
      QROdhodiSaldo.Free;
      QROdhodiSaldo:=Nil;
    end;
end;

procedure TfrmOdhodiSaldo.btnTiskajStorClick(Sender: TObject);
begin
    try
      if QROdhodiSaldo = nil then begin
        QROdhodiSaldo:=TQROdhodiSaldo.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QROdhodiSaldo');
        Prevedi_formo(16, QROdhodiSaldo);
      end;

      TiskajListoOdhodovSaldi(1);
    finally
      QROdhodiSaldo.Free;
      QROdhodiSaldo:=Nil;
    end;
end;

procedure TfrmOdhodiSaldo.cbVsiVezaniObratiClick(Sender: TObject);
begin
  if cbVsiVezaniObrati.Checked then
    lblVezaniObrati.Caption := SeznamVezanihObratov(dmListe.TekociObrat)
  else
    lblVezaniObrati.Caption := '';
  PostaviPregled(Self);
end;

procedure TfrmOdhodiSaldo.edOdKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  OdKreditor := SifK;
                  edOdKred.Text := IntToStr(SifK);
                  NazivOdKred.Text := NazK;
                end;
    VK_BACK   : begin
                  OdKreditor := 0;
                  edOdKred.Text := '';
                  NazivOdKred.Text := '';
                end;
  end;
end;

procedure TfrmOdhodiSaldo.edDoKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  DoKreditor := SifK;
                  edDoKred.Text := IntToStr(SifK);
                  NazivDoKred.Text := NazK;
                end;
    VK_BACK   : begin
                  DoKreditor := 0;
                  edDoKred.Text := '';
                  NazivDoKred.Text := '';
                end;
  end;
end;

procedure TfrmOdhodiSaldo.FormCloseQuery(Sender: TObject; var CanClose:
    Boolean);
begin
try
  sqlSaldoOdhodi.Close;
  if dmListe.SeznamPoTipih<>nil then
    dmListe.SeznamPoTipih.Free;
except
end;

end;

procedure TfrmOdhodiSaldo.FormCreate(Sender: TObject);
begin
  if MsSql then
    sqlStoritveGosta.SQL.Text := sqlStoritveGosta_mssql.SQL.Text;
end;

procedure TfrmOdhodiSaldo.FormShow(Sender: TObject);
begin
    EditDatum.SetFocus;
end;

procedure TfrmOdhodiSaldo.grdOdhodiDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  if (SAVA_Tocka_prm AND (sqlSaldoOdhodiCRM.AsInteger=1)) OR
     ((Recepcija_prm = 'LARIX') AND (sqlSaldoOdhodiWRM.AsString='D')) then
    with Sender as TDBGrid do begin
   //   Canvas.Brush.Color:= clRed;
      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
        Canvas.Font.Color:= clGreen;
  //    Canvas.Font.Color:= clBlue;
      Canvas.Font.Style := [fsBold];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;

end;

procedure TfrmOdhodiSaldo.grdOdhodiEnter(Sender: TObject);
begin
  PostaviPregled(Self);
end;

procedure TfrmOdhodiSaldo.sqlSaldoOdhodiFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  Accept := (sqlSaldoOdhodiPRIJAVLJEN.AsString = 'D') or
            (sqlSaldoOdhodiZnes_posamicnih.AsFloat <> 0);
end;

procedure TfrmOdhodiSaldo.grdOdhodiTitleClick(Column: TColumn);
var
  I : integer;
begin
  if Column.FieldName = 'IMEGOSTA' then
    Sort := 0
  else if Column.FieldName = 'PROSTOR_ID' then
    Sort := 1
  else if Column.FieldName = 'SKUPINA' then
    Sort := 2
  else if Column.FieldName = 'REZERVACIJA_ID' then
    Sort := 3
  else if Column.FieldName = 'Placilo' then
    Sort := 4
  else if Column.FieldName = 'NOSILEC' then
    Sort := 5
  else if Column.FieldName = 'PRIPADNOST' then
    Sort := 6
  else if Column.FieldName = 'Cenik' then
    Sort := 7
  else
    Exit;

  for I:=0 to grdOdhodi.Columns.Count-1 do
    grdOdhodi.Columns.Items[I].Title.Color := clBtnFace;

  Column.Title.Color := clHighlightText;

  PostaviPregled(Self);
end;

procedure TfrmOdhodiSaldo.sqlStoritveGostaCalcFields(DataSet: TDataSet);
begin
  if sqlStoritveGostaNAC_OBR_STORITEV.AsInteger = 1 then
    sqlStoritveGosta['Obracun'] := Prosti_rac_str
  else
    sqlStoritveGosta['Obracun'] := Hotelski_rac_str;

  if sqlStoritveGostaKOLICINA.AsFloat <> 0 then
    sqlStoritveGosta['Cena'] := sqlStoritveGostaZNESEK.AsFloat /
                                sqlStoritveGostaKOLICINA.AsFloat
  else
    sqlStoritveGosta['Cena'] := 0;

  sqlStoritveGosta['Osnova'] := sqlStoritveGostaZNESEK.AsFloat / (100 + sqlStoritveGostaDAVEK_PROC.AsFloat) * 100;

  sqlStoritveGosta['V_Davek'] := sqlStoritveGostaZNESEK.AsFloat - sqlStoritveGostaOsnova.AsFloat;

end;

end.
