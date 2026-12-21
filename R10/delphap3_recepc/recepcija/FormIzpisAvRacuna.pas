unit FormIzpisAvRacuna;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  quickrpt, Qrctrls, ExtCtrls, Db, Variants, psReportQuick, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmIzpisAvRacuna = class(TForm)
    QuickReport: TQuickRep;
    Glava_rac: TQRBand;
    Slika: TQRImage;
    OpisRac_Dobav: TQRLabel;
    lblStRacun: TQRLabel;
    StevRacuna: TQRDBText;
    QRDBTextDAT_RAC: TQRDBText;
    QRDBTextBiva_od: TQRDBText;
    QRDBTextBiva_do: TQRDBText;
    lblDatumRac: TQRLabel;
    lblDatumPrihod: TQRLabel;
    lblDatumOdhod: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    Zaporedni: TQRLabel;
    OpisStorno: TQRLabel;
    DavcStev: TQRLabel;
    OpisDobavnica: TQRLabel;
    ZiroRac: TQRLabel;
    OpisGlava_1: TQRLabel;
    OpisGlava_2: TQRLabel;
    OpisGlava_3: TQRLabel;
    OpisGlava_4: TQRLabel;
    lblKrajIzdaje: TQRLabel;
    lblE_mail: TQRLabel;
    lblHotel: TQRLabel;
    lblImeHotela: TQRLabel;
    QRDBText25: TQRDBText;
    QRLabel27: TQRLabel;
    ZneskiRacuna: TQRBand;
    ZnesekPop_1: TQRLabel;
    ZnesekPop_2: TQRLabel;
    ZnesekPop_3: TQRLabel;
    ZnesekPop_4: TQRLabel;
    lblPopust: TQRLabel;
    NazivPop_1: TQRLabel;
    NazivPop_2: TQRLabel;
    NazivPop_3: TQRLabel;
    NazivPop_4: TQRLabel;
    ProcPop_1: TQRLabel;
    ProcPop_2: TQRLabel;
    ProcPop_3: TQRLabel;
    ProcPop_4: TQRLabel;
    lblSkupaj: TQRLabel;
    SkapajStorZn: TQRLabel;
    QRShape5: TQRShape;
    lblSkupajStor: TQRLabel;
    SkapajStoritve: TQRLabel;
    QRShape6: TQRShape;
    NogaRacuna: TQRBand;
    lblPodpis: TQRLabel;
    lblReceptor: TQRLabel;
    ImeReceptorja_1: TQRLabel;
    Pozdrav_11: TQRLabel;
    Pozdrav_21: TQRLabel;
    Pozdrav_31: TQRLabel;
    Pozdrav_41: TQRLabel;
    Pozdrav_51: TQRLabel;
    QRShape7: TQRShape;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel34: TQRLabel;
    Detail_storitve: TQRSubDetail;
    QRDBTextStoritev: TQRDBText;
    QRDBTextKolicina: TQRDBText;
    QRDBTextCena: TQRDBText;
    QRDBTextZnesek: TQRDBText;
    QRDBTextProcent: TQRDBText;
    QRDBRererv: TQRDBText;
    Detail_placila: TQRSubDetail;
    QRDBTextNazivPlac: TQRDBText;
    QRDBSifP: TQRDBText;
    QRDBTextPartner: TQRDBText;
    QRDBTextZnesPlac: TQRDBText;
    QRDBTextValuta: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel5: TQRLabel;
    Detail_tarife: TQRSubDetail;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel1: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    GlavaTarife: TQRBand;
    ChildBand1: TQRChildBand;
    Osnova: TQRLabel;
    NetoCena: TQRLabel;
    Davek: TQRLabel;
    Popust: TQRLabel;
    NetoZnesek: TQRLabel;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    GroupHeaderBand1: TQRBand;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRShape3: TQRShape;
    GroupFooterBand1: TQRBand;
    lblDolgRacuna: TQRLabel;
    DolgRacunaZn: TQRDBText;
    ChildBand2: TQRChildBand;
    lblZePlacano: TQRLabel;
    ZePlacanoZn: TQRLabel;
    lblPlacilo: TQRLabel;
    ZnesekRac: TQRLabel;
    DevizniZnesek: TQRLabel;
    Valuta: TQRLabel;
    ValutaS: TQRLabel;
    ChildBand3: TQRChildBand;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    Noga_rac: TQRBand;
    LFoot8: TQRLabel;
    LFoot7: TQRLabel;
    LFoot6: TQRLabel;
    LFoot5: TQRLabel;
    LFoot4: TQRLabel;
    LFoot3: TQRLabel;
    LFoot2: TQRLabel;
    LFoot1: TQRLabel;
    ImeReceptorja_2: TQRLabel;
    Klavzula1: TQRLabel;
    Klavzula2: TQRLabel;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    Pozdrav_1: TQRLabel;
    Pozdrav_2: TQRLabel;
    Pozdrav_3: TQRLabel;
    Pozdrav_4: TQRLabel;
    sqlRacuni_storitve: TFDQuery;
    sqlRacuni_storitveVRSTA_STORITVE: TFloatField;
    sqlRacuni_storitveSTORITEV_ID: TFloatField;
    sqlRacuni_storitveNAZIV: TStringField;
    sqlRacuni_storitveDAVEK_PROC: TFloatField;
    sqlRacuni_storitveKOLICINA: TFloatField;
    sqlRacuni_storitveZNESEK: TFloatField;
    sqlRacuni_storitveCenaStoritve: TFloatField;
    sqlRacuni_storitveZnesekStoritve: TFloatField;
    sqlRacuni_storitveNazivStoritve: TStringField;
    sqlRacuni_storitveProcentDavka: TStringField;
    sqlRacuni_storitveSTS_AKT: TStringField;
    sqlRacuni_storitveDATUM: TDateTimeField;
    sqlRacuni_storitveCENIK_AI: TFloatField;
    sqlRacuni_storitveVREDPOPUSTA: TFloatField;
    sqlRacuni_storitveZNESEKVLT: TFloatField;
    sqlRacuni_placila: TFDQuery;
    sqlRacuni_placilaRACUN_ID: TFloatField;
    sqlRacuni_placilaSTATUS: TFloatField;
    sqlRacuni_placilaPARTNER_ID: TFloatField;
    sqlRacuni_placilaZNESEK: TFloatField;
    sqlRacuni_placilaNETO_ZNESEK: TFloatField;
    sqlRacuni_placilaDEVIZNI_ZNESEK: TFloatField;
    sqlRacuni_placilaVALUTA_ID: TFloatField;
    sqlRacuni_placilaNAZIV: TStringField;
    sqlRacuni_placilaTIP_PLACILO: TStringField;
    sqlRacuni_placilaTIP_PLACILO_ID: TFloatField;
    sqlRacuni_placilaZAVEZANEC: TFloatField;
    sqlRacuni_placilaNazivPlacila: TStringField;
    sqlRacuni_placilaOznakaValute: TStringField;
    sqlRacuni_placilaSTEVILKA: TStringField;
    sqlRacuni_placilaPROVIZIJA: TFloatField;
    sqlRacuni_placilaTIP_PARTNER: TFloatField;
    sqlRacuni_placilaSTEVILKA_RACUNA_EMA: TFloatField;
    sqlRacuni_tarife: TFDQuery;
    sqlRacuni_tarifeTARIFA_ID: TFloatField;
    sqlRacuni_tarifeNAZIV: TStringField;
    sqlRacuni_tarifeDAVEK_PROC: TFloatField;
    sqlRacuni_tarifeBRUTO: TFloatField;
    sqlRacuni_tarifeNeto: TFloatField;
    sqlRacuni_tarifeDavek: TFloatField;
    sqlRacuni_tarifeNazivTarife: TStringField;
    sqlRacuni_tarifeLASTNOSTI: TStringField;
    sqlRacuni: TFDQuery;
    sqlRacuniRACUN_ID: TFloatField;
    sqlRacuniRACUN_ZAP: TFloatField;
    sqlRacuniHOTEL_PROST: TFloatField;
    sqlRacuniSTATUS: TFloatField;
    sqlRacuniPRIJAVA_ID: TFloatField;
    sqlRacuniGOST_ID: TFloatField;
    sqlRacuniOBRAT_ID: TFloatField;
    sqlRacuniOSEBA_ID: TFloatField;
    sqlRacuniDATUM_OD: TDateTimeField;
    sqlRacuniDATUM_DO: TDateTimeField;
    sqlRacuniDATUM_RACUNA: TDateTimeField;
    sqlRacuniPOPUST_ID_1: TFloatField;
    sqlRacuniPROC_POPUST_1: TFloatField;
    sqlRacuniVR_PROC_POPUST_1: TFloatField;
    sqlRacuniZNESEK_POPUST_1: TFloatField;
    sqlRacuniPOPUST_ID_2: TFloatField;
    sqlRacuniPROC_POPUST_2: TFloatField;
    sqlRacuniVR_PROC_POPUST_2: TFloatField;
    sqlRacuniZNESEK_POPUST_2: TFloatField;
    sqlRacuniPOPUST_ID_3: TFloatField;
    sqlRacuniPROC_POPUST_3: TFloatField;
    sqlRacuniVR_PROC_POPUST_3: TFloatField;
    sqlRacuniZNESEK_POPUST_3: TFloatField;
    sqlRacuniPOPUST_ID_4: TFloatField;
    sqlRacuniPROC_POPUST_4: TFloatField;
    sqlRacuniVR_PROC_POPUST_4: TFloatField;
    sqlRacuniZNESEK_POPUST_4: TFloatField;
    sqlRacuniVRED_DAJATEV: TFloatField;
    sqlRacuniSTARI_DOLG: TFloatField;
    sqlRacuniDOLG_RACUNA: TFloatField;
    sqlRacuniZNESEK_RACUNA: TFloatField;
    sqlRacuniTIP_PLACILO_ID: TFloatField;
    sqlRacuniPARTNER_ID: TFloatField;
    sqlRacuniNAZIV_GOST: TStringField;
    sqlRacuniDAVCNASTEVILKA: TFloatField;
    sqlRacuniNAZIV_PARTNER: TStringField;
    sqlRacuniNASLOV_PARTNER: TStringField;
    sqlRacuniKRAJ_PARTNER: TStringField;
    sqlRacuniF_STATUS: TStringField;
    sqlRacuniF_VEZA: TStringField;
    sqlRacuniSKUPINA_ID: TFloatField;
    sqlRacuniOPOMBA: TStringField;
    sqlRacuniDOKUMENT_ID: TStringField;
    sqlRacuniDAVCNAST: TStringField;
    sqlRacuniNOSILEC_ID: TFloatField;
    sqlRacuniROK_PLACILA: TFloatField;
    sqlRacuniVRSTA: TStringField;
    sqlRacuniNazivPopusta_1: TStringField;
    sqlRacuniNazivPopusta_2: TStringField;
    sqlRacuniNazivPopusta_3: TStringField;
    sqlRacuniNazivPopusta_4: TStringField;
    sqlRacuni_storitveVeza: TStringField;
    sqlRacuniNaziv_part: TStringField;
    sqlRacuniNaslov_part: TStringField;
    sqlRacuniKraj_part: TStringField;
    sqlRacuniIDST_part: TStringField;
    sqlRacuniDATUM_DDV: TDateTimeField;
    QRLabel2: TQRLabel;
    QRDBText7: TQRDBText;
    OpisCPT: TQRLabel;
    sqlRacuniIme_gost: TStringField;
    Slika1: TQRImage;
    Slika2: TQRImage;
    Child_Fisk: TQRChildBand;
    QRLabel63: TQRLabel;
    QRDBText33: TQRDBText;
    QRLabel64: TQRLabel;
    QRDBText34: TQRDBText;
    psQrBarcode1: TpsQrBarcode;
    Child_Gost: TQRChildBand;
    QRShape1: TQRShape;
    sqlRacuniF_POS_ID: TFloatField;
    sqlRacuniF_OZNAKA_DU: TStringField;
    sqlRacuniF_POSLOVNI_PROSTOR_ID: TFloatField;
    sqlRacuniF_PODPIS: TStringField;
    sqlRacuniF_STEVILKA_RACUNA: TFloatField;
    QRDBText1: TQRDBText;
    ImeGosta_2: TQRLabel;
    ImeGosta_3: TQRLabel;
    ImeGosta_4: TQRLabel;
    lblGost: TQRLabel;
    sqlRacuniFISKALIZACIJA: TFloatField;
    QrFurs2: TQRImage;
    Crta1: TQRLabel;
    Crta2: TQRLabel;
    QRLabel67: TQRLabel;
    procedure ZaporedniPrint(sender: TObject; var Value: String);
    procedure lblImeHotelaPrint(sender: TObject; var Value: String);
    procedure Detail_storitveBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure ZneskiRacunaBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkapajStoritvePrint(sender: TObject; var Value: String);
    procedure ZnesekPop_1Print(sender: TObject; var Value: String);
    procedure ZnesekPop_2Print(sender: TObject; var Value: String);
    procedure ZnesekPop_3Print(sender: TObject; var Value: String);
    procedure ZnesekPop_4Print(sender: TObject; var Value: String);
    procedure SkapajStorZnPrint(sender: TObject; var Value: String);
    procedure ZePlacanoZnPrint(sender: TObject; var Value: String);
    procedure ZnesekRacPrint(sender: TObject; var Value: String);
    procedure ValutaSPrint(sender: TObject; var Value: String);
    procedure DevizniZnesekPrint(sender: TObject; var Value: String);
    procedure ValutaPrint(sender: TObject; var Value: String);
    procedure Detail_placilaBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DolgRacunaZnPrint(sender: TObject; var Value: String);
    procedure Detail_tarifeBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure ImeReceptorja_1Print(sender: TObject; var Value: String);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure sqlRacuni_storitveCalcFields(DataSet: TDataSet);
    procedure sqlRacuni_placilaCalcFields(DataSet: TDataSet);
    procedure sqlRacuni_tarifeCalcFields(DataSet: TDataSet);
    procedure sqlRacuniCalcFields(DataSet: TDataSet);
    procedure ImeGosta_2Print(sender: TObject; var Value: String);
    procedure ImeGosta_3Print(sender: TObject; var Value: String);
    procedure ImeGosta_4Print(sender: TObject; var Value: String);
    procedure OpisCPTPrint(sender: TObject; var Value: String);
    procedure QRDBText1Print(sender: TObject; var Value: String);
    procedure Child_FiskBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickReportAfterPrint(Sender: TObject);
    procedure QRDBText25Print(sender: TObject; var Value: string);
  private
    { Private declarations }
    Racun_id, Racun_zap : LongInt;
    Rezervac : LongInt;

    JezikovnaSkupina : Integer;

    ZnesekZePlacano,Akontacija,ZnesekSkupaj,Tecaj : Double;
    Popust_1,Popust_2,Popust_3,Popust_4 : Double;
    Pr_Pop_1,Pr_Pop_2,Pr_Pop_3,Pr_Pop_4 : Double;
    JeStorno, NoviRac : boolean;
    DeviznaCena,IzpisKlavzule : boolean;
    FPrvic : Boolean;
    QrkodaPicture : Tbitmap;

    Naziv_Razbiti : string;
    Proc_Razbiti,Neto_Razbiti,PDV_Razbiti,Bruto_Razbiti : Double;

    procedure PostaviRacun;
    procedure PostaviStoritve;
    procedure PostaviPlacila;
    procedure PostaviTarife;
    procedure PostaviLabele;
    function PostaviTUJI(JS,Lab : Integer; var OK : boolean) : string;
  public
    { Public declarations }
    procedure IzpisAvansnegaRacuna(R_id,R_zap, Rez, JS : LongInt; Novi : boolean);
  end;

var
  frmIzpisAvRacuna: TfrmIzpisAvRacuna;

implementation

uses
  Global_params, AppGlob, UnitListeREC, DataStor_Cenik, DataSQL, DataTecaji, 
  UnitPrevod, StrFunc;

{$R *.DFM}

procedure TfrmIzpisAvRacuna.IzpisAvansnegaRacuna(R_id,R_zap, Rez, JS : LongInt; Novi : boolean);
begin
  Racun_id := R_id;
  Racun_zap := R_zap;
  Rezervac := Rez;

  NoviRac := Novi;

  JezikovnaSkupina := JS;
  DeviznaCena := false;
  Tecaj := 1;

  PostaviRacun;
  PostaviStoritve;
  PostaviPlacila;
  PostaviTarife;


  try
    if QuickReport.Available then begin

      try
        {QuickReport.Prepare;
        QuickReport.QRPrinter.Save('Racun'+FloatToStr(sqlRacuniRACUN_ID.value)+'_'+FloatToStr(sqlRacuniRACUN_ZAP.value)+'.QRP');}
        try
          if FiskalDLL_prm AND FiskalSI_prm AND FiskalQrKoda_prm AND (sqlRacuniFISKALIZACIJA.AsInteger=1) then begin
            if QrkodaPicture=nil then
               QrkodaPicture:=Tbitmap.Create;
            QrkodaPicture:=MakeQR(pripraviFpodatek(sqlRacuniF_PODPIS.AsString, Furs_DS,
                                                   Int(sqlRacuniDATUM_RACUNA.AsDateTime),
                                                   Frac(sqlRacuniDATUM_RACUNA.AsDateTime)));
            qrfurs2.Picture.Bitmap:=QrkodaPicture;
          end;
        except
        end;


        if PreviewRacun_prm  OR
           (UpperCase(AppGlob.UporabniskoIme) = 'ROS') then
          QuickReport.Preview
        else
          QuickReport.Print;

      except
        SplosnaNapaka('Napaka pri izpisu raèuna! ');
        QuickReport.QRPrinter.Free;
        QuickReport.QRPrinter := nil;
      end;

    end
    else begin
      SplosnaNapaka('Napaka pri povezavi na printer!');
    end;

  except
    SplosnaNapaka('Napaka pri delu s printerjem!');
  end;

  QuickReport.PrinterSettings.Copies := 1;
end;

procedure TfrmIzpisAvRacuna.ZaporedniPrint(sender: TObject;
  var Value: String);
begin
  if sqlRacuniRACUN_ZAP.value <> 0 then
    Value := '/ ' + IntToStr(sqlRacuni['RACUN_ZAP'])
  else
    Value := '';
end;

procedure TfrmIzpisAvRacuna.lblImeHotelaPrint(sender: TObject;
  var Value: String);
begin
  Value := NazivSTR_MEST(sqlRacuniOBRAT_ID.AsInteger);
end;

procedure TfrmIzpisAvRacuna.Detail_storitveBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  if (RacunDZ_prm AND
         ( (sqlRacuniDAVCNAST.AsString<>'') OR
           ((sqlRacuniTIP_PLACILO_ID.AsInteger=0) AND (sqlRacuniPARTNER_ID.AsInteger<>0)) ) ) then begin
    QRDBTextProcent.Enabled := false;
    QRDBTextKolicina.Enabled := false;
    QRDBTextCena.Enabled := false;
    QRDBTextZnesek.Enabled := false;
    ChildBand1.Enabled := true;
  end
  else begin
    QRDBTextProcent.Enabled := true;
    QRDBTextKolicina.Enabled := true;
    QRDBTextCena.Enabled := true;
    QRDBTextZnesek.Enabled := true;
    ChildBand1.Enabled := false;
  end;
end;

procedure TfrmIzpisAvRacuna.ChildBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  N_C,N_V,DDV,POP,OSN : Double;
begin
  N_C := sqlRacuni_storitveCenaStoritve.AsFloat /
         (100+sqlRacuni_storitveDAVEK_PROC.AsFloat) * 100;
  N_V := sqlRacuni_storitveZNESEK.AsFloat /
         (100+sqlRacuni_storitveDAVEK_PROC.AsFloat) * 100;

  POP := sqlRacuni_storitveVredPopusta.AsFloat;



  OSN := (sqlRacuni_storitveZNESEK.AsFloat - POP) /
         (100+sqlRacuni_storitveDAVEK_PROC.AsFloat) * 100;

  DDV := (sqlRacuni_storitveZNESEK.AsFloat - POP) - OSN;

  NetoCena.Caption := FormatFloat('##,###,##0.00', N_C);
  NetoZnesek.Caption := FormatFloat('##,###,##0.00', N_V);
  Popust.Caption := FormatFloat('##,###,##0.00', POP);
  Davek.Caption := FormatFloat('##,###,##0.00', DDV);
  Osnova.Caption := FormatFloat('##,###,##0.00', OSN);
end;

procedure TfrmIzpisAvRacuna.ZneskiRacunaBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);

  function PostaviNazivPopusta(Popust_id : LongInt; Naziv : string) : string;
  var
    TujiNaziv : string;
  begin
    Result := Naziv;

    if JezikovnaSkupina_prm AND (JezikovnaSkupina>1) then begin
      TujiNaziv := TujiNazivStoritve(JezikovnaSkupina,
                                     Popusti, Popust_id);
      if TujiNaziv <> '' then
        Result := TujiNaziv
      else
        Result := Naziv;
    end;
  end;

  procedure PostaviVidnostPopustov;
  var
    ObstajaPopust : boolean;
  begin
    if (sqlRacuni['POPUST_ID_1'] <> Null) OR
       (sqlRacuni['POPUST_ID_2'] <> Null) OR
       (sqlRacuni['POPUST_ID_3'] <> Null) OR
       (sqlRacuni['POPUST_ID_4'] <> Null) then
      ObstajaPopust := true
    else
      ObstajaPopust := false;



    if (Recepcija_prm <> 'UNIOR') AND
       (Recepcija_prm <> 'PALACE') AND
       (Recepcija_prm <> 'DELFIN') AND
       (Recepcija_prm <> 'OLIMJE') AND
       (Recepcija_prm <> 'KRKA_ZDR') AND
       (Recepcija_prm <> 'LARIX') AND
       (Recepcija_prm <> 'CATEZ') AND
       (Recepcija_prm <> 'HIT') AND
       (Recepcija_prm <> 'BLED_GHT') then begin
      if ObstajaPopust then
        lblPopust.Enabled := true
      else

        lblPopust.Enabled := false;
    end
    else
      lblPopust.Enabled := false;

    if sqlRacuni['POPUST_ID_1'] <> Null then begin
      NazivPop_1.Enabled := true;
      NazivPop_1.Caption := PostaviNazivPopusta(sqlRacuniPOPUST_ID_1.AsInteger,
                                                sqlRacuniNazivPopusta_1.AsString);
      ZnesekPop_1.Enabled := true;
      if Pr_Pop_1<>0 then
        ProcPop_1.Enabled := true
      else
        ProcPop_1.Enabled := false;
    end
    else begin
      NazivPop_1.Enabled := false;
      NazivPop_1.Caption := '';
      ZnesekPop_1.Enabled := false;
      ProcPop_1.Enabled := false;
    end;

    if sqlRacuni['POPUST_ID_2'] <> Null then begin
      NazivPop_2.Enabled := true;
      NazivPop_2.Caption := PostaviNazivPopusta(sqlRacuniPOPUST_ID_2.AsInteger,
                                                sqlRacuniNazivPopusta_2.AsString);
      ZnesekPop_2.Enabled := true;
      if Pr_Pop_2<>0 then
        ProcPop_2.Enabled := true
      else
        ProcPop_2.Enabled := false;
    end
    else begin
      NazivPop_2.Enabled := false;
      NazivPop_2.Caption := '';
      ZnesekPop_2.Enabled := false;
      ProcPop_2.Enabled := false;
    end;

    if sqlRacuni['POPUST_ID_3'] <> Null then begin
      NazivPop_3.Enabled := true;
      NazivPop_3.Caption := PostaviNazivPopusta(sqlRacuniPOPUST_ID_3.AsInteger,
                                                sqlRacuniNazivPopusta_3.AsString);
      ZnesekPop_3.Enabled := true;
      if Pr_Pop_3<>0 then
        ProcPop_3.Enabled := true
      else
        ProcPop_3.Enabled := false;
    end
    else begin
      NazivPop_3.Enabled := false;
      NazivPop_3.Caption := '';
      ZnesekPop_3.Enabled := false;
      ProcPop_3.Enabled := false;
    end;

    if sqlRacuni['POPUST_ID_4'] <> Null then begin
      NazivPop_4.Enabled := true;
      NazivPop_4.Caption := PostaviNazivPopusta(sqlRacuniPOPUST_ID_4.AsInteger,
                                                sqlRacuniNazivPopusta_4.AsString);
      ZnesekPop_4.Enabled := true;
      if Pr_Pop_4<>0 then
        ProcPop_4.Enabled := true
      else
        ProcPop_4.Enabled := false;
    end
    else begin
      NazivPop_4.Enabled := false;
      NazivPop_4.Caption := '';
      ZnesekPop_4.Enabled := false;
      ProcPop_4.Enabled := false;
    end;


    if ObstajaPopust then begin
      QRShape5.Enabled := true;
      lblSkupaj.Enabled := true;
      SkapajStorZn.Enabled := true;
      ZneskiRacuna.Height := 100;
    end
    else begin
      QRShape5.Enabled := false;
      lblSkupaj.Enabled := false;
      SkapajStorZn.Enabled := false;
      ZneskiRacuna.Height := 26;
    end;
  end;

begin
  NazivPop_1.Enabled := true;
  NazivPop_2.Enabled := true;
  NazivPop_3.Enabled := true;
  NazivPop_4.Enabled := true;

  ZnesekPop_1.Enabled := true;
  ZnesekPop_2.Enabled := true;
  ZnesekPop_3.Enabled := true;
  ZnesekPop_4.Enabled := true;

  Pr_Pop_1 := 0;
  Pr_Pop_2 := 0;
  Pr_Pop_3 := 0;
  Pr_Pop_4 := 0;

  Akontacija := 0;

  ZnesekSkupaj := sqlRacuniZNESEK_RACUNA.AsFloat-sqlRacuniSTARI_DOLG.AsFloat;
  ZnesekZePlacano := sqlRacuniSTARI_DOLG.value;
  Popust_1 := (sqlRacuniVR_PROC_POPUST_1.AsFloat + sqlRacuniZNESEK_POPUST_1.AsFloat);
  Popust_2 := (sqlRacuniVR_PROC_POPUST_2.AsFloat + sqlRacuniZNESEK_POPUST_2.AsFloat);
  Popust_3 := (sqlRacuniVR_PROC_POPUST_3.AsFloat + sqlRacuniZNESEK_POPUST_3.AsFloat);
  Popust_4 := (sqlRacuniVR_PROC_POPUST_4.AsFloat + sqlRacuniZNESEK_POPUST_4.AsFloat);

  if sqlRacuniZNESEK_POPUST_1.AsFloat=0 then
    Pr_Pop_1 := sqlRacuniPROC_POPUST_1.AsFloat;
  if sqlRacuniZNESEK_POPUST_2.AsFloat=0 then
    Pr_Pop_2 := sqlRacuniPROC_POPUST_2.AsFloat;
  if sqlRacuniZNESEK_POPUST_3.AsFloat=0 then
    Pr_Pop_3 := sqlRacuniPROC_POPUST_3.AsFloat;
  if sqlRacuniZNESEK_POPUST_4.AsFloat=0 then
    Pr_Pop_4 := sqlRacuniPROC_POPUST_4.AsFloat;

  if (ZnesekZePlacano <> 0) OR (Akontacija <> 0) then begin
    lblZePlacano.Enabled := true;
    ZePlacanoZn.Enabled := true;
  end
  else begin
    lblZePlacano.Enabled := false;
    ZePlacanoZn.Enabled := false;
  end;


  if sqlRacuniDOLG_RACUNA.AsFloat <> 0 then begin
    lblDolgRacuna.Enabled := true;
    DolgRacunaZn.Enabled := true;
  end
  else begin
    lblDolgRacuna.Enabled := false;
    DolgRacunaZn.Enabled := false;
  end;

  if DevizniPrikaz_prm AND DeviznaCena then begin
    DevizniZnesek.Enabled := true;
    Valuta.Enabled := true;
    ValutaS.Enabled := true;
  end
  else begin
    DevizniZnesek.Enabled := false;
    Valuta.Enabled := false;
    ValutaS.Enabled := false;
  end;

  PostaviVidnostPopustov;

  if Recepcija_prm = 'ZDR_DOM' then begin
    lblPlacilo.Enabled := false;
    ZnesekRac.Enabled := false;
    DevizniZnesek.Enabled := false;
    Valuta.Enabled := false;
    ValutaS.Enabled := false;
  end;
end;

procedure TfrmIzpisAvRacuna.SkapajStoritvePrint(sender: TObject;
  var Value: String);
var
  Vrednost : Double;
begin
  Vrednost := ZnesekSkupaj+Popust_1+Popust_2+Popust_3+Popust_4;
  if DevizniPrikaz_prm AND DeviznaCena then
    Vrednost := Vrednost / Tecaj;

  Value := FormatFloat('##,###,##0.00', Vrednost);
end;

procedure TfrmIzpisAvRacuna.ZnesekPop_1Print(sender: TObject;
  var Value: String);
var P : Double;
begin
  if (Recepcija_prm = 'BLED_GHT') OR
     (Recepcija_prm = 'PALACE') OR
     (Recepcija_prm = 'DELFIN') OR
     (Recepcija_prm = 'OLIMJE') OR
     (Recepcija_prm = 'LARIX') OR
     (Recepcija_prm = 'CATEZ') OR
     (Recepcija_prm = 'HIT') then
    P := (-1) * Popust_1
  else
    P := Popust_1;

  if DevizniPrikaz_prm AND DeviznaCena then
    P := P / Tecaj;

  Value := FormatFloat('##,###,##0.00', P{opust_1});
end;

procedure TfrmIzpisAvRacuna.ZnesekPop_2Print(sender: TObject;
  var Value: String);
var P : Double;
begin
  if (Recepcija_prm = 'BLED_GHT') OR
     (Recepcija_prm = 'PALACE') OR
     (Recepcija_prm = 'DELFIN') OR
     (Recepcija_prm = 'OLIMJE') OR
     (Recepcija_prm = 'LARIX') OR
     (Recepcija_prm = 'CATEZ') OR
     (Recepcija_prm = 'HIT') then
    P := (-1) * Popust_2
  else
    P := Popust_2;

  if DevizniPrikaz_prm AND DeviznaCena then
    P := P / Tecaj;

  Value := FormatFloat('##,###,##0.00', P{opust_2});
end;

procedure TfrmIzpisAvRacuna.ZnesekPop_3Print(sender: TObject;
  var Value: String);
var P : Double;
begin
  if (Recepcija_prm = 'BLED_GHT') OR
     (Recepcija_prm = 'PALACE') OR
     (Recepcija_prm = 'DELFIN') OR
     (Recepcija_prm = 'OLIMJE') OR
     (Recepcija_prm = 'LARIX') OR
     (Recepcija_prm = 'CATEZ') OR
     (Recepcija_prm = 'HIT') then
    P := (-1) * Popust_3
  else
    P := Popust_3;

  if DevizniPrikaz_prm AND DeviznaCena then
    P := P / Tecaj;

  Value := FormatFloat('##,###,##0.00', P{opust_3});
end;

procedure TfrmIzpisAvRacuna.ZnesekPop_4Print(sender: TObject;
  var Value: String);
var P : Double;
begin
  if (Recepcija_prm = 'BLED_GHT') OR
     (Recepcija_prm = 'PALACE') OR
     (Recepcija_prm = 'DELFIN') OR
     (Recepcija_prm = 'OLIMJE') OR
     (Recepcija_prm = 'LARIX') OR
     (Recepcija_prm = 'CATEZ') OR
     (Recepcija_prm = 'HIT') then
    P := (-1) * Popust_4
  else
    P := Popust_4;

  if DevizniPrikaz_prm AND DeviznaCena then
    P := P / Tecaj;

  Value := FormatFloat('##,###,##0.00', P{opust_4});
end;

procedure TfrmIzpisAvRacuna.SkapajStorZnPrint(sender: TObject;
  var Value: String);
var
  Vrednost : Double;
begin
  Vrednost := ZnesekSkupaj;
  if DevizniPrikaz_prm AND DeviznaCena then
    Vrednost := Vrednost / Tecaj;

  Value := FormatFloat('##,###,##0.00', Vrednost);
end;

procedure TfrmIzpisAvRacuna.ZePlacanoZnPrint(sender: TObject;
  var Value: String);
var
  Vrednost : Double;
begin
  Vrednost := ABS(Akontacija - ZnesekZePlacano);
  if DevizniPrikaz_prm AND DeviznaCena then
    Vrednost := Vrednost / Tecaj;

  Value := FormatFloat('##,###,##0.00', Vrednost);
end;

procedure TfrmIzpisAvRacuna.ZnesekRacPrint(sender: TObject;
  var Value: String);
var
  Vrednost : Double;
begin
  Vrednost := sqlRacuniZNESEK_RACUNA.AsFloat-Akontacija;
  if DevizniPrikaz_prm AND DeviznaCena then
    Vrednost := Vrednost / Tecaj;

  Value := FormatFloat('##,###,##0.00', Vrednost);
end;

procedure TfrmIzpisAvRacuna.ValutaSPrint(sender: TObject;
  var Value: String);
begin
  if DevizniPrikaz_prm AND DeviznaCena then
    Value := 'SIT'{OznakaValute};
end;

procedure TfrmIzpisAvRacuna.DevizniZnesekPrint(sender: TObject;
  var Value: String);
begin
  if DevizniPrikaz_prm AND DeviznaCena then
    Value := FormatFloat('##,###,##0.00', (sqlRacuniZNESEK_RACUNA.AsFloat-Akontacija)  / Tecaj);
end;

procedure TfrmIzpisAvRacuna.ValutaPrint(sender: TObject;
  var Value: String);
begin
  if DevizniPrikaz_prm AND DeviznaCena then
    Value := 'SIT'{OznakaValute};
end;

procedure TfrmIzpisAvRacuna.Child_FiskBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if FiskalQrKoda_prm then begin
    Child_Fisk.Height := 60;
    QRLabel63.Top := 5;
    QRDBText33.Top := 5;
    QRLabel64.Top := 30;
    QRDBText34.Top := 30;

    QRLabel63.Left := 120;
    QRDBText33.Left := 144;
    QRLabel64.Left := 120;
    QRDBText34.Left := 144;

    psQrBarcode1.Enabled := false;

    QrFurs2.Enabled := true;
    if Recepcija_prm='HIT' then
      QrFurs2.Left := 48
    else
      QrFurs2.Left := 30;

  end
  else begin
    Child_Fisk.Height := 40;
    QRLabel63.Top := 2;
    QRDBText33.Top := 2;
    QRLabel64.Top := 2;
    QRDBText34.Top := 2;

    if Recepcija_prm='HIT' then begin
      QRLabel63.Left := 48;
      QRDBText33.Left := QRLabel63.Left + 24;
    end
    else begin
      QRLabel63.Left := 12;
      QRDBText33.Left := 36;
    end;
    QRLabel64.Left := 276;
    QRDBText34.Left := 300;

    QrFurs2.Enabled := false;

    psQrBarcode1.Enabled := true;
    psQrBarcode1.Barcode := '41'+ pripraviFpodatek(sqlRacuniF_PODPIS.AsString, Furs_DS,
                                                   Int(sqlRacuniDATUM_RACUNA.AsDateTime),
                                                   Frac(sqlRacuniDATUM_RACUNA.AsDateTime));
  end;
end;

procedure TfrmIzpisAvRacuna.Detail_placilaBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  if JeStorno OR ((not JeStorno) AND (sqlRacuni_placila['STATUS'] <> 3)) then
    PrintBand := true
  else
    PrintBand := false;

  if DeviznaPlacila_prm then
    QRDBTextValuta.Enabled := true
  else
    QRDBTextValuta.Enabled := false;

  if (sqlRacuni_placilaZAVEZANEC.AsInteger = 1) AND (sqlRacuni_placilaTIP_PARTNER.AsInteger <> TipKreditor_prm) AND
     (Recepcija_prm <> 'HIT') AND (sqlRacuni_placilaZNESEK.AsFloat <> sqlRacuni_placilaNETO_ZNESEK.AsFloat) then begin
    QRDBText11.Enabled := true;
    QRLabel5.Enabled := true;
    QRLabel5.Caption := FloatToStr(sqlRacuni_placilaPROVIZIJA.AsFloat) + '%';
  end
  else begin
    QRDBText11.Enabled := false;
    QRLabel5.Enabled := false;
    QRLabel5.Caption := '';
  end;
end;

procedure TfrmIzpisAvRacuna.DolgRacunaZnPrint(sender: TObject;
  var Value: String);
var
  Vrednost : Double;
begin
  if DevizniPrikaz_prm AND DeviznaCena then
    Value := FormatFloat('##,###,##0.00', sqlRacuniDOLG_RACUNA.AsFloat / Tecaj);
end;

procedure TfrmIzpisAvRacuna.Detail_tarifeBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DDV_prm;
  ChildBand3.Enabled := false;

  Proc_Razbiti := 0;
  Neto_Razbiti := 0;
  PDV_Razbiti := 0;
  Bruto_Razbiti := 0;

  try
    if DDV_prm AND ((SIT_str = 'KN') OR (SIT_str = 'EUR')) AND (sqlRacuni_tarifeLASTNOSTI.AsInteger <> 0) then begin

      dmSQL.Query('select NAZIV,DAVEK_PROC from TARIFA where TARIFA_ID='+IntToStr(sqlRacuni_tarifeLASTNOSTI.AsInteger), 'dbRecepc');

      if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat<>0) then begin
        ChildBand3.Enabled := true;

        Naziv_Razbiti := dmSQL.SQL.FieldByName('NAZIV').AsString;
        Proc_Razbiti := dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat;

        Neto_Razbiti := sqlRacuni_tarifeNETO.AsFloat * Proc_Razbiti / sqlRacuni_tarifeDAVEK_PROC.AsFloat;
        Bruto_Razbiti := sqlRacuni_tarifeBRUTO.AsFloat * Proc_Razbiti / sqlRacuni_tarifeDAVEK_PROC.AsFloat;
        PDV_Razbiti := Bruto_Razbiti - Neto_Razbiti;
      end;
    end;
  except
  end;
end;

procedure TfrmIzpisAvRacuna.ImeReceptorja_1Print(sender: TObject;
  var Value: String);
begin
  Value := NazivOsebja(sqlRacuni['OSEBA_ID']);
end;

procedure TfrmIzpisAvRacuna.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TfrmIzpisAvRacuna.QuickReportAfterPrint(Sender: TObject);
begin
  if FiskalDLL_prm AND FiskalSI_prm AND (not JeStorno) then
    try
      dmSQL.Exec('update RACUNI set STKOPIJ = coalesce(STKOPIJ,-1)+1 '+
                   ' where RACUN_ID='+IntToStr(sqlRacuniRACUN_ID.AsInteger)+
                     ' and RACUN_ZAP='+IntToStr(sqlRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
    except
    end;
end;

procedure TfrmIzpisAvRacuna.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  if (Recepcija_prm = 'HIT') then begin
    QRShape5.Left := 48;
    QRShape5.Width := 465;
    QRShape6.Left := 48;
    QRShape6.Width := 465;
    QRDBTextStoritev.Left := 48;
    QRDBTextStoritev.Width := 200;
    QRDBTextProcent.Left := 251;
    QRDBTextProcent.Width := 33;
    QRDBTextKolicina.Left := 292;
    QRDBTextKolicina.Width := 41;
    QRDBTextCena.Left := 336;
    QRDBTextCena.Width := 73;
    QRDBTextZnesek.Left := 414;
    QRDBTextZnesek.Width := 100;

    Detail_placila.Font.Size := 8;
    Detail_placila.Font.Style := [fsItalic];
    QRDBTextNazivPlac.left := 48;
    QRDBSifP.left := 130;
    QRDBTextPartner.left := 170;

    QRDBText2.Left := 48;
    QRDBText2.Width := 148;
  end;


  if OutputBin_Rac_prm <> 0 then
    QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Rac_prm);

  PostaviLabele;

{  PostaviRacun;
  PostaviStoritve;
  PostaviPlacila;
  PostaviTarife;}

  JeStorno := sqlRacuni['STATUS'] = 3;
  if JeStorno then begin
    OpisStorno.Enabled := true;
    QuickReport.PrinterSettings.Copies := 1;
  end
  else begin
    OpisStorno.Enabled := false;
    if NoviRac then
      QuickReport.PrinterSettings.Copies := StKopijAvansRac_prm;   //StKopijRac_prm;
  end;


  GroupHeaderBand1.Enabled := false;

  GroupHeaderBand1.Enabled := (Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'DELFIN');



  if sqlRacuni['TIP_PLACILO_ID']=1 {PlaciloZavezanec} then begin
    if (Recepcija_prm = 'ZDR_DOM') OR (Recepcija_prm = 'GARNI') then
      OpisDobavnica.Enabled := true
    else begin
      OpisRac_Dobav.Caption := Dobavnica_str;
      QRLabel10.Enabled := false;
      {QRLabel11.Enabled := false;
      QRLabel12.Enabled := false;}
      OpisDobavnica.Enabled := false;
    end;
    Child_Fisk.Enabled := false;

    if NoviRac then
      QuickReport.PrinterSettings.Copies := StKopijAvansRac_prm;    //StKopijDob_prm;

  end
  else begin
    OpisRac_Dobav.Caption := 'RAÈUN';
    if Recepcija_prm <> 'ZDR_DOM' then begin
      QRLabel10.Enabled := true;
      {QRLabel11.Enabled := true;
      QRLabel12.Enabled := true;}
    end;

    OpisDobavnica.Enabled := false;
  end;

  Child_Fisk.Enabled :=  FiskalDLL_prm AND FiskalSI_prm AND (sqlRacuniFISKALIZACIJA.AsInteger=1);

  if (not JeStorno) AND (sqlRacuniZNESEK_RACUNA.AsFloat < 0) then begin
    OpisRac_Dobav.Caption := 'DOBROPIS';
    QRLabel10.Enabled := true;
    {QRLabel11.Enabled := false;
    QRLabel12.Enabled := false;}
  end;

  if FiskalDLL_prm AND FiskalSI_prm  AND (sqlRacuniFISKALIZACIJA.AsInteger=1) AND (sqlRacuniF_PODPIS.AsString='') then begin
    Crta1.Enabled := true;
    Crta2.Enabled := true;

    Crta1.Top := 250;
    Crta2.Top := 250;
    Crta1.Left := 100;
    Crta2.Left := -35;
  end;

  if sqlRacuniPARTNER_ID.AsInteger<>0 then begin
    Glava_rac.Height := 285;
    GroupHeaderBand1.Enabled := true;
  end
  else begin
    Glava_rac.Height := 285{238};
  end;


  if (not (sqlRacuni_placila.EOF AND sqlRacuni_placila.BOF)) AND (sqlRacuni_placila['RACUN_ID']<>Null) AND
     (sqlRacuniRACUN_ID.AsInteger <> sqlRacuni_placilaRACUN_ID.AsInteger) then
    Application.MessageBox(PChar(PrevedenTekst('Napaèna plaèila raèuna. Raè:')+IntToStr(sqlRacuniRACUN_ID.AsInteger)+
                                 PrevedenTekst(' - plaèila:')+IntToStr(sqlRacuni_placilaRACUN_ID.AsInteger)+
                                 PrevedenTekst('. PONOVI IZPIS PREKO OBDELAVE!')),
                           PChar(PrevedenTekst('Napaka')),
                           MB_ICONHAND+MB_OK);

  FPrvic := True;
end;

procedure TfrmIzpisAvRacuna.FormCreate(Sender: TObject);

  procedure DolociOpisGlave;
  begin
    try
      if (OpisGlava_1_prm <> '') OR (OpisGlava_2_prm <> '') then begin
        OpisGlava_1.Caption := OpisGlava_1_prm;
        OpisGlava_2.Caption := OpisGlava_2_prm;
        OpisGlava_3.Caption := OpisGlava_3_prm;
        OpisGlava_4.Caption := OpisGlava_4_prm;
      end
      else if Recepcija_prm = 'LARIX' then begin
        OpisGlava_1.Caption := 'HTP GORENJKA';
        OpisGlava_2.Caption := 'Hotelsko turistièno podjetje Kranjska Gora d.d.';
        OpisGlava_3.Caption := 'Borovška 99, 4280 Kranjska Gora';
        OpisGlava_4.Caption := 'S L O V E N I J A';
      end
      else begin
        dmSQL.Query('select NAZIV1,NAZIV2,NAZIV3,NAZIV4 '+
                    'from INI_PRINTER', 'dbRecepc');

        if not dmSQL.SQL.Eof then begin
          OpisGlava_1.Caption := dmSQL.SQL.FieldByName('NAZIV1').AsString;
          OpisGlava_2.Caption := dmSQL.SQL.FieldByName('NAZIV2').AsString;
          OpisGlava_3.Caption := dmSQL.SQL.FieldByName('NAZIV3').AsString;
          OpisGlava_4.Caption := dmSQL.SQL.FieldByName('NAZIV4').AsString;
        end;
      end;
      OpisGlava_1.Enabled := true;
      OpisGlava_2.Enabled := true;
      OpisGlava_3.Enabled := true;
      OpisGlava_4.Enabled := true;
    except
    end;
  end;

begin
  Detail_placila.Font.Size := 10;
  Detail_placila.Font.Style := [];

  //Glava_rac.Height := 238;

  if Dokument_id_prm then begin
    QRDBText25.Enabled := true;
    QRDBText25.Top := 107;
    QRLabel27.Enabled := false;
    QRLabel27.Top := 107;
    {StevRacuna.Left := 205;
    StevRacuna.Font.Size := 8;
    Zaporedni.Left := 254;
    Zaporedni.Font.Size := 8;}
  end
  else begin
    QRDBText25.Enabled := false;
    QRLabel27.Enabled := false;
  end;

  if (Recepcija_prm = 'HIT') then begin
    QRShape5.Left := 48;
    QRShape5.Width := 465;
    QRShape6.Left := 48;
    QRShape6.Width := 465;
    QRDBTextStoritev.Left := 48;
    QRDBTextStoritev.Width := 200;
    QRDBTextProcent.Left := 251;
    QRDBTextProcent.Width := 33;
    QRDBTextKolicina.Left := 292;
    QRDBTextKolicina.Width := 41;
    QRDBTextCena.Left := 336;
    QRDBTextCena.Width := 73;
    QRDBTextZnesek.Left := 414;
    QRDBTextZnesek.Width := 100;

    Detail_placila.Font.Size := 8;
    Detail_placila.Font.Style := [fsItalic];
    QRDBTextNazivPlac.left := 48;
    QRDBSifP.left := 130;
    QRDBTextPartner.left := 170;

    QRDBText2.Left := 48;
    QRDBText2.Width := 148;
  end
  else begin
    QRShape5.Left := 30;
    QRShape5.Width := 483;
    QRShape6.Left := 30;
    QRShape6.Width := 483;
    QRDBTextStoritev.Left := 30;
    QRDBTextStoritev.Width := 218;
    {QRDBTextProcent.Left := 251;
    QRDBTextProcent.Width := 33;
    QRDBTextKolicina.Left := 292;
    QRDBTextKolicina.Width := 41;
    QRDBTextCena.Left := 336;
    QRDBTextCena.Width := 73;
    QRDBTextZnesek.Left := 414;
    QRDBTextZnesek.Width := 100;}
  end;

  if (Recepcija_prm <> 'HIT') then begin
    QRShape7.Enabled := false;
    QRExpr1.Enabled := false;
    QRExpr2.Enabled := false;
    QRExpr3.Enabled := false;
  end;

  lblKrajIzdaje.Enabled := false;
  Pozdrav_11.Enabled := false;
  Pozdrav_21.Enabled := false;
  Pozdrav_31.Enabled := false;
  Pozdrav_41.Enabled := false;
  Pozdrav_51.Enabled := false;
  QRLabel34.Enabled := false;

  { FONT TARIFE }
  Detail_tarife.Height := 16;
  Detail_tarife.Font.Size := 8;
  Detail_tarife.Font.Style := [fsItalic];

  lblHotel.Enabled := false;
  lblImeHotela.Enabled := false;

  if (Recepcija_prm = 'UNIOR') OR
     (Recepcija_prm = 'DOBRNA') OR
     (Recepcija_prm = 'KRKA') then begin
    QuickReport.Page.TopMargin := 13{40};
    QuickReport.Page.LeftMargin := 33;
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;
    ZiroRac.Enabled := false;
    DavcStev.Enabled := false;
    lblE_mail.Enabled := false;
    Noga_rac.Enabled := false;

    if OpisGlava_prm then begin
      DolociOpisGlave;

      ZiroRac.Enabled := true;
      DavcStev.Enabled := true;
      ZiroRac.Caption  := 'Trans. raèun: 04430-0000876606';
      DavcStev.Caption := 'ID dav. št. : SI85378135';

      OpisRac_Dobav.Font.Size := 12;
    end;
  end
  else if Recepcija_prm = 'GOLF' then begin
    QuickReport.Page.TopMargin := 13{40};
    QuickReport.Page.LeftMargin := 33;
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;
    ZiroRac.Enabled := false;
    DavcStev.Enabled := false;
    lblE_mail.Enabled := false;

    Noga_rac.Enabled := false;
    Pozdrav_11.Enabled := true;
    Pozdrav_21.Enabled := true;
    Pozdrav_31.Enabled := true;
    Pozdrav_41.Enabled := true;
    Pozdrav_51.Enabled := true;
  end
  else if Recepcija_prm = 'KAMP' then begin
    QuickReport.Page.TopMargin := 13{40};
    QuickReport.Page.LeftMargin := 33;

    ZiroRac.Enabled := true;
    DavcStev.Enabled := true;
    lblE_mail.Enabled := true;
    DavcStev.Caption := 'Tel.: +386 (0)4 5752000';
    ZiroRac.Caption := 'Internet: http://camping.bled.si';
    lblE_mail.Caption := 'E-mail : info@camping.bled.si';


    Noga_rac.Enabled := false;
    Pozdrav_11.Enabled := true;
    Pozdrav_21.Enabled := true;
    Pozdrav_31.Enabled := true;
    Pozdrav_41.Enabled := true;
    Pozdrav_51.Enabled := true;

    DolociOpisGlave;
  end
  else if (Recepcija_prm = 'BLED_GHT')OR(Recepcija_prm = 'PALACE')OR(Recepcija_prm = 'OLIMJE')OR(Recepcija_prm = 'KRKA_ZDR')OR(Recepcija_prm = 'LARIX')OR(Recepcija_prm='CATEZ')OR(Recepcija_prm='DELFIN') then begin
    QuickReport.Page.TopMargin := 13{40};
    QuickReport.Page.LeftMargin := 33;
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;

    if OpisGlava_prm then
      DolociOpisGlave;

    ZiroRac.Enabled := false;
    DavcStev.Enabled := false;
    lblE_mail.Enabled := false;
    DavcStev.Caption := 'Tel.: +386 (0)4 -----';
    ZiroRac.Caption := 'Internet: http://cmpingbled.s5.net';
    lblE_mail.Caption := 'E-mail : cmpingbled@s5.net';


    Noga_rac.Enabled := false;
    Pozdrav_11.Enabled := false;
    Pozdrav_21.Enabled := false;
    Pozdrav_31.Enabled := false;
    Pozdrav_41.Enabled := false;
    Pozdrav_51.Enabled := false;

    if (Recepcija_prm <> 'OLIMJE') then begin
      { FONT TARIFE }
      Detail_tarife.Height := 12;
      Detail_tarife.Font.Size := 6;
      Detail_tarife.Font.Style := [];
    end;

    {DolociOpisGlave;}
    if Recepcija_prm = 'LARIX' then begin

      ZiroRac.Enabled := true;
      DavcStev.Enabled := true;
      DavcStev.Caption := 'ID ŠT: SI39467481';
      ZiroRac.Caption := 'Telefon ( 04 ) 588 41 00';


      Pozdrav_11.Enabled := true;
      Pozdrav_21.Enabled := true;
      Pozdrav_31.Enabled := true;
      Pozdrav_41.Enabled := true;
      Pozdrav_41.Caption := 'Grazie, arrivederci!';
      Pozdrav_51.Enabled := false;

      DolociOpisGlave;
    end;

    if (Recepcija_prm = 'BLED_GHT')OR(Recepcija_prm = 'PALACE')OR(Recepcija_prm = 'OLIMJE')OR(Recepcija_prm = 'LARIX')OR(Recepcija_prm='CATEZ')OR(Recepcija_prm='DELFIN') then begin
      lblHotel.Enabled := true;
      lblImeHotela.Enabled := true;
      {lblHotel.Top := 106;
      lblImeHotela.Top := 108;
      lblDatumRac.Top := 126;
      QRDBTextDAT_RAC.Top := 126;
      lblDatumPrihod.Top := 144;
      QRDBTextBiva_od.Top := 144;
      lblDatumOdhod.Top := 162;
      QRDBTextBiva_do.Top := 162;}
    end;
    if Recepcija_prm = 'KRKA_ZDR' then begin
      Pozdrav_11.Enabled := true;
      Pozdrav_21.Enabled := true;
      Pozdrav_31.Enabled := true;
      Pozdrav_41.Enabled := true;
      Pozdrav_41.Caption := 'Grazie, arrivederci!';
      Pozdrav_51.Enabled := false;
      NogaRacuna.Height := 68;
    end;
    if Recepcija_prm = 'OLIMJE' then begin
      OpisRac_Dobav.Font.Size := 12;
      {Pozdrav_11.Enabled := true;
      Pozdrav_21.Enabled := true;
      Pozdrav_31.Enabled := true;
      Pozdrav_41.Enabled := true;
      Pozdrav_41.Caption := 'Grazie, arrivederci!';}
      Pozdrav_51.Enabled := true;
      Pozdrav_51.Caption := 'Turistièna taksa je zaraèunana v imenu in za raèun obèine Podèetrtek';

    end;
  end
  else if Recepcija_prm = 'ZDR_DOM' then begin
    QuickReport.Page.TopMargin := 20;
    QuickReport.Page.LeftMargin := 33;
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;
    ZiroRac.Enabled := false;
    DavcStev.Enabled := false;
    lblE_mail.Enabled := false;

    lblKrajIzdaje.Enabled := true;
    lblKrajIzdaje.Top := 65;
    lblKrajIzdaje.Left := 350;

    lblHotel.Enabled := true;
    lblImeHotela.Enabled := true;

    OpisRac_Dobav.Enabled := false;
    QRLabel10.Enabled := false;
    QRLabel11.Enabled := false;
    QRLabel12.Enabled := false;

    StevRacuna.Left := 54;
    StevRacuna.Top := 86;
    Zaporedni.Left := 101;
    Zaporedni.Top := 86;

    lblStRacun.Enabled := false;
    lblDatumRac.Enabled := false;
    lblDatumPrihod.Enabled := false;
    lblDatumOdhod.Enabled := false;
    QRShape1.Enabled := false;

    {NogaRacuna.Enabled := false;
    lblPodpis.Enabled := false;
    lblReceptor.Enabled := false;
    ImeReceptorja_1.Enabled := false;}
    Detail_tarife.Bands.HasFooter := false;


    lblDolgRacuna.Top := 90;
    DolgRacunaZn.Top := 90;
    ZneskiRacuna.Height := 112;

    Noga_rac.Enabled := true;
    Noga_rac.Height := 385;
    Pozdrav_1.Enabled := false;
    Pozdrav_2.Enabled := false;
    Pozdrav_3.Enabled := false;
    Pozdrav_4.Enabled := false;
  end
  else if Recepcija_prm = 'GARNI' then begin
    QuickReport.Page.TopMargin := 35;
    QuickReport.Page.LeftMargin := 28;

    ZiroRac.Enabled := true;
    ZiroRac.Caption := 'Trans. raèun: 90672-0000000352';
    DavcStev.Enabled := true;
    lblKrajIzdaje.Enabled := true;
    lblKrajIzdaje.Caption := 'Kraj izdaje: MARIBOR';
    lblKrajIzdaje.Font.Size := 10;
    lblKrajIzdaje.Font.Style := [fsItalic];
    lblE_mail.Enabled := false;

    Noga_rac.Enabled := true;
    ImeReceptorja_2.Enabled := false;
    DolociOpisGlave;
  end
  else begin
    QuickReport.Page.TopMargin := 38{65};
    QuickReport.Page.LeftMargin := 28;
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;
    ZiroRac.Enabled := false;
    lblE_mail.Enabled := false;
    DavcStev.Enabled := true;
    DavcStev.Caption := 'ID ŠT: SI50534220';
    DavcStev.Left := 260;
    DavcStev.Top := 40;
    Noga_rac.Enabled := true;
    ImeReceptorja_2.Enabled := false;
  end;

  LFoot1.Enabled := Recepcija_prm = 'CATEZ';
  LFoot2.Enabled := Recepcija_prm = 'CATEZ';
  LFoot3.Enabled := Recepcija_prm = 'CATEZ';
  LFoot4.Enabled := Recepcija_prm = 'CATEZ';
  LFoot5.Enabled := Recepcija_prm = 'CATEZ';
  LFoot6.Enabled := Recepcija_prm = 'CATEZ';
  LFoot7.Enabled := Recepcija_prm = 'CATEZ';
  LFoot8.Enabled := Recepcija_prm = 'CATEZ';
  QRShape8.Enabled := Recepcija_prm = 'CATEZ';
  QRShape9.Enabled := Recepcija_prm = 'CATEZ';
  QRShape10.Enabled := Recepcija_prm = 'CATEZ';

  if (Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'DELFIN') then begin
    QRLabel11.Caption := 'INVOICE';
    lblHotel.Caption := 'Objekt :';

    {GroupHeaderBand1}
    QRLabel16.Caption := PrevedenTekst('Storitev');
    QRLabel16.Left := QRDBTextStoritev.Left;

    QRLabel18.Caption := 'Rezerv.';
    QRLabel18.Left := QRDBRererv.Left;


    QRLabel21.Left := QRDBTextProcent.Left + QRDBTextProcent.Width - QRLabel21.Width;

    QRLabel13.Left := QRDBTextKolicina.Left + QRDBTextKolicina.Width - QRLabel13.Width;

    QRLabel17.Caption := PrevedenTekst('Cena');
    QRLabel17.Left := QRDBTextCena.Left + QRDBTextCena.Width - QRLabel17.Width;

    QRLabel22.Enabled := false;
    QRLabel20.Enabled := false;


    Noga_rac.Enabled := true;
    ImeReceptorja_2.Enabled := false;
    Pozdrav_1.Enabled := false;
    Pozdrav_2.Enabled := false;
    Pozdrav_3.Enabled := false;
    Pozdrav_4.Enabled := false;

    QRDBSifP.DataField := 'STEVILKA';
    QRDBSifP.Enabled := false;
    QRDBTextNazivPlac.Width := 80+49;
  end;


  if Extrafoot_prm then begin
    Noga_rac.Enabled := true;
    ImeReceptorja_2.Enabled := false;
    Pozdrav_1.Enabled := false;
    Pozdrav_2.Enabled := false;
    Pozdrav_3.Enabled := false;
    Pozdrav_4.Enabled := false;

    LFoot7.Enabled := false;
    LFoot8.Enabled := false;
    QRShape8.Enabled := false;
    QRShape9.Enabled := false;
    QRShape10.Enabled := false;


    LFoot1.font.Size:=FontSizeFoot_prm;
    LFoot2.font.Size:=FontSizeFoot_prm;
    LFoot3.font.Size:=FontSizeFoot_prm;
    LFoot4.font.Size:=FontSizeFoot_prm;
    LFoot5.font.Size:=FontSizeFoot_prm;
    LFoot6.font.Size:=FontSizeFoot_prm;

    LFoot1.Caption:=foot1_prm;
    LFoot2.Caption:=foot2_prm;
    LFoot3.Caption:=foot3_prm;
    LFoot4.Caption:=foot4_prm;
    LFoot5.Caption:=foot5_prm;
    LFoot6.Caption:=foot6_prm;

    LFoot1.Enabled := foot1_prm <> '';
    LFoot2.Enabled := foot2_prm <> '';
    LFoot3.Enabled := foot3_prm <> '';
    LFoot4.Enabled := foot4_prm <> '';
    LFoot5.Enabled := foot5_prm <> '';
    LFoot6.Enabled := foot6_prm <> '';

    if VisinaFoot_prm<>0 then
      Noga_rac.Height:=VisinaFoot_prm;
  end;


  if TopMargin_prm <> 0 then
    QuickReport.Page.TopMargin := TopMargin_prm;

  if LeftMargin_prm <> 0 then
    QuickReport.Page.LeftMargin := LeftMargin_prm;

  if BottomMargin_prm <> 0 then
    QuickReport.Page.BottomMargin := BottomMargin_prm; {115;}

  ChildBand3.Height := Detail_tarife.Height;
  ChildBand3.Font.Size := Detail_tarife.Font.Size;
  ChildBand3.Font.Style := Detail_tarife.Font.Style;

  QRLabel36.Left := QRDBText2.Left;
  QRLabel36.Width := QRDBText2.Width;

  if Recepcija_prm='DELFIN' then begin


    {if FiskalDLL_prm then begin
      QRDBText25.Enabled := true;
      QRDBText25.AutoSize := true;
      QRDBText25.Top := 107;
      QRLabel27.Enabled := false;
      QRLabel27.Top := 107;
      StevRacuna.Top := 127;
      StevRacuna.Alignment := taLeftJustify;
      StevRacuna.Font.Size := 8;
      Zaporedni.Top := 127;
      Zaporedni.Font.Size := 8;
    end;}

    OpisRac_Dobav.Top := OpisRac_Dobav.Top-80;
    lblStRacun.Top := lblStRacun.Top-80;
    QRDBText25.Top := QRDBText25.Top-80;
    {QRLabel27.Top := QRLabel27.Top-80;
    StevRacuna.Top := StevRacuna.Top-80;
    Zaporedni.Top := Zaporedni.Top-80;}
    QRLabel10.Top := QRLabel10.Top-80;

    OpisRac_Dobav.Left := OpisRac_Dobav.Left+340;
    lblStRacun.Left := lblStRacun.Left+340;
    QRDBText25.Left := QRDBText25.Left+340;
    {QRLabel27.Left := QRLabel27.Left+340;
    StevRacuna.Left := StevRacuna.Left+340;
    Zaporedni.Left := Zaporedni.Left+340;}
    QRLabel10.Left := QRLabel10.Left+340;

    QRShape1.Enabled := false;
    lblGost.Enabled := false;

    QRDBText1.Left := 30;
    ImeGosta_2.Left := 30;
    ImeGosta_3.Left := 30;
    ImeGosta_4.Left := 30;

    QRDBText1.Width := 320;
    ImeGosta_2.Width := 320;
    ImeGosta_3.Width := 320;
    ImeGosta_4.Width := 320;

    QRDBText1.Top := QRDBText1.Top - 60;
    ImeGosta_2.Top := ImeGosta_2.Top - 60;
    ImeGosta_3.Top := ImeGosta_3.Top - 60;
    ImeGosta_4.Top := ImeGosta_4.Top - 60;

  end;


  slika.Enabled := False;
  slika1.Enabled := False;
  slika2.Enabled := False;

// slika v glavi
  if (GSlikaZaGlavo <> '') and (FileExists(GSlikaZaGlavo)) then begin
    slika.top := GSlikaRacTop;
    slika.Left:= GSlikaRacLevo;
    slika.Picture.LoadFromFile(GSlikaZaGlavo);
    slika.enabled := True;
  end;

// slika na raèunu
  if (GSlikaZaRacun <> '') and (FileExists(GSlikaZaRacun)) then begin
    slika1.Top   := GSlikaRacTop;
    slika1.Left  := GSlikaRacLevo;
    Slika1.Width := GSlikaRacWidth;
    Slika1.Height:= GSlikaRacHeight;
    slika1.Picture.LoadFromFile(GSlikaZaRacun);
    slika1.enabled := True;
  end;

// slika na raèunu 2
  if (GSlikaZaRacun2 <> '') and (FileExists(GSlikaZaRacun2)) then begin
    slika2.Top   := GSlikaRacTop2;
    slika2.Left  := GSlikaRacLevo2;
    Slika2.Width := GSlikaRacWidth2;
    Slika2.Height:= GSlikaRacHeight2;
    slika2.Picture.LoadFromFile(GSlikaZaRacun2);
    slika2.enabled := True;
  end;


  OpisCPT.Enabled := PrintCPT_prm;

end;

procedure TfrmIzpisAvRacuna.PostaviRacun;
begin
  sqlRacuni.Close;
  sqlRacuni.paramByName('Rac').AsInteger := Racun_id;
  sqlRacuni.Open;
end;

procedure TfrmIzpisAvRacuna.PostaviStoritve;
begin
  sqlRacuni_storitve.Close;
  sqlRacuni_storitve.paramByName('Rac').AsInteger := Racun_id;
  sqlRacuni_storitve.Open;
end;

procedure TfrmIzpisAvRacuna.PostaviPlacila;
begin
  sqlRacuni_placila.Close;
  sqlRacuni_placila.paramByName('Rac').AsInteger := Racun_id;
  sqlRacuni_placila.Open;
end;

procedure TfrmIzpisAvRacuna.PostaviTarife;
begin
  sqlRacuni_tarife.Close;
  sqlRacuni_tarife.paramByName('Rac').AsInteger := Racun_id;
  sqlRacuni_tarife.Open;
end;

function TfrmIzpisAvRacuna.PostaviTUJI(JS,Lab : Integer; var OK : boolean) : string;
begin
  OK := false;
  Result := '';

  Result := TujiNazivStoritve(JS, Labele, Lab);

  if Result <> '' then
    OK := true;
end;

procedure TfrmIzpisAvRacuna.PostaviLabele;
var
  OK : boolean;

  procedure PostaviSLO;
  begin
    lblStRacun.Caption := 'št.:';
    if Recepcija_prm = 'TERME_MB' then
      lblDatumRac.Caption := 'datum opr.stor.:'
    else
      lblDatumRac.Caption := 'datum raèuna :';
    lblDatumPrihod.Caption := 'datum prihoda :';
    lblDatumOdhod.Caption := 'datum odhoda :';
    lblGost.Caption := 'gost : ';
    lblSkupaj.Caption := 'Skupaj';
    lblSkupajStor.Caption := 'Skupaj storitve';
    if sqlRacuni['RACUN_ZAP'] = 0 then
      lblZePlacano.Caption := 'Že plaèano'
    else
      lblZePlacano.Caption := 'Stari dolg';
    lblPlacilo.Caption := 'Za plaèilo';
    lblDolgRacuna.Caption := 'Dolg raèuna';
    lblPopust.Caption := 'Popust :';

    if Recepcija_prm <> 'ZDR_DOM' then begin
      lblPodpis.Caption := 'Podpis';
      lblReceptor.Caption := 'Receptor';
    end;
    if (Recepcija_prm <> 'BLED_BHT') AND (Recepcija_prm <> 'ZDR_DOM') then
      lblReceptor.Caption := 'Blagajnik';
  end;

begin
  PostaviSLO;

    if JezikovnaSkupina_prm AND (JezikovnaSkupina>1) then begin

      OK := true;
      if OK then
        lblStRacun.Caption     := PostaviTUJI(JezikovnaSkupina, 1, OK);
      if OK then
        lblDatumRac.Caption    := PostaviTUJI(JezikovnaSkupina, 2, OK);
      if OK then
        lblDatumPrihod.Caption := PostaviTUJI(JezikovnaSkupina, 3, OK);
      if OK then
        lblDatumOdhod.Caption  := PostaviTUJI(JezikovnaSkupina, 4, OK);

      if OK then
        lblGost.Caption        := PostaviTUJI(JezikovnaSkupina, 5, OK);

      if OK then
        lblSkupaj.Caption      := PostaviTUJI(JezikovnaSkupina, 15, OK);
      if OK then
        lblSkupajStor.Caption  := PostaviTUJI(JezikovnaSkupina, 15, OK);
      if OK then
        if sqlRacuni['RACUN_ZAP'] = 0 then
          lblZePlacano.Caption := PostaviTUJI(JezikovnaSkupina, 7, OK)
        else
          lblZePlacano.Caption := PostaviTUJI(JezikovnaSkupina, 8, OK);
      if OK then begin
        lblPlacilo.Caption     := PostaviTUJI(JezikovnaSkupina, 9, OK);
      end;
      if OK then
        lblDolgRacuna.Caption  := PostaviTUJI(JezikovnaSkupina, 10, OK);
      if OK then
        lblPopust.Caption      := PostaviTUJI(JezikovnaSkupina, 11, OK);

      if Recepcija_prm <> 'ZDR_DOM' then begin
        if OK then
          lblPodpis.Caption      := PostaviTUJI(JezikovnaSkupina, 12, OK);
        if OK then
          lblReceptor.Caption    := PostaviTUJI(JezikovnaSkupina, 13, OK);
      end;

      if not OK then
        PostaviSLO;
    end;
end;

procedure TfrmIzpisAvRacuna.sqlRacuni_storitveCalcFields(
  DataSet: TDataSet);
var
  TujiNaziv : string;
begin
  {sqlRacuni_storitve['ZnesekStoritve'] := sqlRacuni_storitveCENA_SIT.AsFloat *
                                          sqlRacuni_storitveKOLICINA.AsFloat;}

  if DevizniPrikaz_prm AND DeviznaCena then
    sqlRacuni_storitve['ZnesekStoritve'] := sqlRacuni_storitveZNESEKVLT.AsFloat
  else
    sqlRacuni_storitve['ZnesekStoritve'] := sqlRacuni_storitveZNESEK.AsFloat;

  if sqlRacuni_storitveKOLICINA.AsFloat<>0 then
    sqlRacuni_storitve['CenaStoritve'] := sqlRacuni_storitveZnesekStoritve.AsFloat /
                                          sqlRacuni_storitveKOLICINA.AsFloat
  else
    sqlRacuni_storitve['CenaStoritve'] := 0;


  if JezikovnaSkupina_prm AND (JezikovnaSkupina>1) then begin
    TujiNaziv := TujiNazivStoritve(JezikovnaSkupina,
                                   sqlRacuni_storitveVRSTA_STORITVE.AsInteger,
                                   sqlRacuni_storitveSTORITEV_ID.AsInteger);
    if TujiNaziv <> '' then
      sqlRacuni_storitve['NazivStoritve'] := TujiNaziv
    else
      sqlRacuni_storitve['NazivStoritve'] := sqlRacuni_storitveNAZIV.AsString;
  end
  else
    sqlRacuni_storitve['NazivStoritve'] := sqlRacuni_storitveNAZIV.AsString;

  sqlRacuni_storitve['ProcentDavka'] := FloatToStr(sqlRacuni_storitveDAVEK_PROC.AsFloat)+'%';

  if sqlRacuni_storitveVRSTA_STORITVE.AsInteger = Akontac then begin
    dmSQL.Query('select REZERVACIJA_ID from RACUNI_PLACILA '+
                ' where RACUN_ID = '+IntToStr(Racun_id), 'dbRecepc');

    if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger <> 0) then
      sqlRacuni_storitve['VEZA'] := IntToStr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger);
  end;
end;

procedure TfrmIzpisAvRacuna.sqlRacuni_placilaCalcFields(DataSet: TDataSet);
var
  TujiNaziv : string;
begin
  if JezikovnaSkupina_prm AND (JezikovnaSkupina>1) then begin
    TujiNaziv := TujiNazivStoritve(JezikovnaSkupina, Placila,
                                   sqlRacuni_placilaTIP_PLACILO_ID.AsInteger);
    if TujiNaziv <> '' then
      sqlRacuni_placila['NazivPlacila'] := TujiNaziv
    else
      sqlRacuni_placila['NazivPlacila'] := sqlRacuni_placilaTIP_PLACILO.AsString;
  end
  else
    sqlRacuni_placila['NazivPlacila'] := sqlRacuni_placilaTIP_PLACILO.AsString;

  if (sqlRacuni_placilaVALUTA_ID.AsInteger = 0) OR
     (sqlRacuni_placilaVALUTA_ID.AsInteger = VodilnaValuta_prm) then
    sqlRacuni_placilaOznakaValute.AsString := SIT_str
  else
    sqlRacuni_placilaOznakaValute.AsString := dmTecaji.VrniOznakoValute(sqlRacuni_placilaVALUTA_ID.AsInteger);
end;

procedure TfrmIzpisAvRacuna.sqlRacuni_tarifeCalcFields(DataSet: TDataSet);
var
  TujiNaziv : string;
begin
  sqlRacuni_tarife['Neto'] := sqlRacuni_tarifeBRUTO.AsFloat /
                             (100 + sqlRacuni_tarifeDAVEK_PROC.AsFloat) * 100;
  sqlRacuni_tarife['Davek'] := sqlRacuni_tarifeBRUTO.AsFloat - sqlRacuni_tarifeNeto.AsFloat;

  if JezikovnaSkupina_prm AND (JezikovnaSkupina>1) then begin
    TujiNaziv := TujiNazivStoritve(JezikovnaSkupina, Tarife,
                                   sqlRacuni_tarifeTARIFA_ID.AsInteger);
    if TujiNaziv <> '' then
      sqlRacuni_tarife['NazivTarife'] := TujiNaziv
    else
      sqlRacuni_tarife['NazivTarife'] := sqlRacuni_tarifeNAZIV.AsString;
  end
  else
    sqlRacuni_tarife['NazivTarife'] := sqlRacuni_tarifeNAZIV.AsString;
end;

procedure TfrmIzpisAvRacuna.sqlRacuniCalcFields(DataSet: TDataSet);
var
  proc : Double;
begin
  if sqlRacuni['POPUST_ID_1'] <> null then
    sqlRacuni['NazivPopusta_1'] := NazivPopusta(0,sqlRacuni['POPUST_ID_1'],proc);
  if sqlRacuni['POPUST_ID_2'] <> null then
    sqlRacuni['NazivPopusta_2'] := NazivPopusta(0,sqlRacuni['POPUST_ID_2'],proc);
  if sqlRacuni['POPUST_ID_2'] <> null then
    sqlRacuni['NazivPopusta_3'] := NazivPopusta(0,sqlRacuni['POPUST_ID_3'],proc);
  if sqlRacuni['POPUST_ID_2'] <> null then
    sqlRacuni['NazivPopusta_4'] := NazivPopusta(0,sqlRacuni['POPUST_ID_4'],proc);


  if sqlRacuniPARTNER_ID.AsInteger<>0 then begin

    dmsql.query('SELECT NAZIV, NAS_ULICA, POSTA_ID, NAZIVPOSTA, DAVCNAST FROM PARTNER '+
                'WHERE PARTNER_ID='+IntToStr(sqlRacuniPARTNER_ID.AsInteger),'dbRecepc');
    if not dmsql.Prazno then begin
      sqlRacuniNaziv_part.AsString := dmSQL.sql.fieldbyname('NAZIV').AsString;
      sqlRacuniNaslov_part.AsString := dmSQL.sql.fieldbyname('NAS_ULICA').AsString;
      sqlRacuniKraj_part.AsString := Trim(dmSQL.sql.FieldByName('POSTA_ID').AsString)+'  '+
                                     Trim(dmSQL.sql.FieldByName('NAZIVPOSTA').AsString);
      sqlRacuniIDST_part.AsString := dmSQL.sql.fieldbyname('DAVCNAST').AsString;
    end;

    dmsql.query('SELECT NAZIV_OSEBA, NAS_ULICA, POSTA_ID, NAS_POSTA FROM REZERVACIJA '+
                'WHERE REZERVACIJA_ID='+IntToStr(Rezervac),'dbRecepc');
    if not dmsql.Prazno then begin
      sqlRacuniIme_gost.AsString := dmSQL.sql.fieldbyname('NAZIV_OSEBA').AsString;
    end;
  end
  else begin
    dmsql.query('SELECT NAZIV_OSEBA, NAS_ULICA, POSTA_ID, NAS_POSTA FROM REZERVACIJA '+
                'WHERE REZERVACIJA_ID='+IntToStr(Rezervac),'dbRecepc');
    if not dmsql.Prazno then begin
      sqlRacuniIme_gost.AsString := dmSQL.sql.fieldbyname('NAZIV_OSEBA').AsString;
      sqlRacuniNaslov_part.AsString := AnsiUpperCase(dmSQL.sql.fieldbyname('NAS_ULICA').AsString);
      sqlRacuniKraj_part.AsString := Trim(dmSQL.sql.FieldByName('POSTA_ID').AsString)+'  '+
                                     Trim(AnsiUpperCase(dmSQL.sql.FieldByName('NAS_POSTA').AsString));
    end;
  end;
end;

procedure TfrmIzpisAvRacuna.QRDBText1Print(sender: TObject;
  var Value: String);
begin
  if sqlRacuniIme_gost.AsString <> '' then
    Value := sqlRacuniIme_gost.AsString;
end;

procedure TfrmIzpisAvRacuna.QRDBText25Print(sender: TObject; var Value: string);
begin
  if FiskalDLL_prm  then begin
    if FiskalSI_prm then
      Value :=       IntToStr(sqlRacuniF_POSLOVNI_PROSTOR_ID.AsInteger) +
               '-' + IntToStr(sqlRacuniF_POS_ID.AsInteger) +
               '-' + StrFunc.Replace(Value, 'A', '', False)   
    else if (sqlRacuni['TIP_PLACILO_ID']=0) AND (sqlRacuniFISKALIZACIJA.AsInteger=1) then
      Value :=       Value +
               '/' + IntToStr(sqlRacuniF_POSLOVNI_PROSTOR_ID.AsInteger) +
               '/' + IntToStr(sqlRacuniF_POS_ID.AsInteger);
  end;

  if FiskalDLL_prm AND FiskalSI_prm then
    try
      dmSQL.Query('select STKOPIJ from RACUNI '+
                   ' where RACUN_ID='+IntToStr(sqlRacuniRACUN_ID.AsInteger)+
                     ' and RACUN_ZAP='+IntToStr(sqlRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
      if not dmSQL.SQL.Eof AND (dmSQL.SQL.FieldByName('STKOPIJ').Value <> null) then
        Value := Value + ' kopija ' +IntToStr(dmSQL.SQL.FieldByName('STKOPIJ').AsInteger + 1);

    except
    end;
end;

procedure TfrmIzpisAvRacuna.ImeGosta_2Print(sender: TObject;
  var Value: String);
begin
  if sqlRacuniPARTNER_ID.AsInteger<>0 then
    Value := sqlRacuniNAZIV_PART.AsString
  else
    Value := '';
end;

procedure TfrmIzpisAvRacuna.ImeGosta_3Print(sender: TObject;
  var Value: String);
begin
  if sqlRacuniPARTNER_ID.AsInteger<>0 then
    Value := sqlRacuniNASLOV_PART.AsString
  else
    Value := sqlRacuniNASLOV_PART.AsString;
end;

procedure TfrmIzpisAvRacuna.ImeGosta_4Print(sender: TObject;
  var Value: String);
begin
  if sqlRacuniPARTNER_ID.AsInteger<>0 then
    Value := Trim(sqlRacuniKRAJ_PART.AsString) + '   - ' + IdSt_str + sqlRacuniIDST_PART.AsString
  else
    Value := sqlRacuniKRAJ_PART.AsString;
end;

procedure TfrmIzpisAvRacuna.OpisCPTPrint(sender: TObject;
  var Value: String);
var
  CPT_valuta : string;
begin
  if PrintCPT_prm then begin

    Value   := CPT_string_prm;

    if Je_v_EvroObdobju(sqlRacuniOBRAT_ID.AsInteger,sqlRacuniDATUM_RACUNA.Value) then
      CPT_valuta := 'SIT'
    else
      CPT_valuta := 'EUR';

    if EuroAktiven_prm then   { euro - teèajnica }
      Value   := Value +
                 ' ( '+ Trim(FormatFloat('##,###,##0.000', CPT_tecaj_prm)) +' ) = ' +
                 CPT_Valuta + ' ' +
                 Trim(FormatFloat('##,###,##0.00', (sqlRacuniZNESEK_RACUNA.AsFloat-Akontacija)  * CPT_tecaj_prm))
    else
      Value   := Value +
                 ' ( '+ Trim(FormatFloat('##,###,##0.000', CPT_tecaj_prm)) +' ) = ' +
                 CPT_Valuta + ' ' +
                 Trim(FormatFloat('##,###,##0.00', (sqlRacuniZNESEK_RACUNA.AsFloat-Akontacija)  / CPT_tecaj_prm));

  end;
end;

end.
