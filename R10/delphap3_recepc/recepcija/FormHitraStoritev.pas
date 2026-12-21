unit FormHitraStoritev;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, ComCtrls, DBCtrls, Buttons, Mask, MipsComp,
  wwdbedit, Wwdotdot, Wwdbcomb, wwdblook, Db, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, vcl.Wwdbdatetimepicker;

type
  TfrmHitraStoritev = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    sqlCeniki: TFDQuery;
    sqlCenikiNAZIV: TStringField;
    sqlCenikiCENIK_ID: TFloatField;
    Panel2: TPanel;
    Label8: TLabel;
    Label15: TLabel;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    Panel3: TPanel;
    Label2: TLabel;
    cbVrstaC: TwwDBLookupCombo;
    cbCenikiTG: TCheckBox;
    Label11: TLabel;
    cbVrstaStor: TwwDBComboBox;
    Label9: TLabel;
    cbValute: TDBLookupComboBox;
    Label1: TLabel;
    edStoritev: TEdit;
    edOpis: TEdit;
    Panel4: TPanel;
    Label5: TLabel;
    edCena: TEdit;
    Label3: TLabel;
    edPopust: TEdit;
    Label6: TLabel;
    edCena2: TEdit;
    Label4: TLabel;
    Panel5: TPanel;
    Label12: TLabel;
    edKolicina: TEdit;
    Label10: TLabel;
    OblikaStor: TComboBox;
    Label14: TLabel;
    edObracun: TComboBox;
    Panel6: TPanel;
    Label13: TLabel;
    edPlacnikID: TEdit;
    edPlacnik: TEdit;
    Panel7: TPanel;
    ed_Z: TEdit;
    edNazivZ: TEdit;
    Label7: TLabel;
    Label16: TLabel;
    ed_K: TEdit;
    edNazivK: TEdit;
    Label17: TLabel;
    ed_V: TEdit;
    edNazivV: TEdit;
    Label33: TLabel;
    cbObroki: TComboBox;
    edStZ: TEdit;
    edStK: TEdit;
    edStV: TEdit;
    edDatum: TwwDBDateTimePicker;
    Label18: TLabel;
    edDatum2: TwwDBDateTimePicker;
    Label19: TLabel;
    procedure edStoritevExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
    procedure cbVrstaChange(Sender: TObject);
    procedure edPopustChange(Sender: TObject);
    procedure edPopustExit(Sender: TObject);
    procedure cbVrstaStorChange(Sender: TObject);
    procedure OblikaStorChange(Sender: TObject);
    procedure edKolicinaExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edPlacnikIDExit(Sender: TObject);
    procedure cbVrstaCChange(Sender: TObject);
    procedure edCenaChange(Sender: TObject);
    procedure edCena2Change(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cbVrstaStorExit(Sender: TObject);
    procedure cbCenikiTGClick(Sender: TObject);
    procedure cbObrokiEnter(Sender: TObject);
    procedure cbObrokiExit(Sender: TObject);
    procedure edStKExit(Sender: TObject);
    procedure edStVExit(Sender: TObject);
    procedure edStZExit(Sender: TObject);
    procedure ed_KExit(Sender: TObject);
    procedure ed_VExit(Sender: TObject);
    procedure ed_ZExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Panel5Exit(Sender: TObject);
    procedure StevilskiKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    FNova, FKat : Integer;
    FVrsta : Integer;
    OsnObrat,TekociObrat : Integer;
    FTekocaPogodba,TekocaPogodba : Integer;
    TekociDatum : TDateTime;
    TekociPopust : Double;
    OsnCena,ZnizCena : Double;
    TekociC_AI,TekocaKol,TekocaOblika,TekociPlacnik : Integer;
    Curr_obroki,save_obroki,save_obroki1  : string;
    Curr_SM_Z, Curr_SM_K, Curr_SM_V, Curr_Kol_Z, Curr_Kol_K, Curr_Kol_V : integer;
    NacObrStor : Integer;
    procedure PodajCeno;
    procedure ObdelajStrMestoExit(AEdit, ANazivEdit: TEdit; var AStrMesto: Integer);
    function ParsirajZnesek(const ATekst: string; out AZnesek: Double): Boolean;
    function ParsirajKolObroka(AEdit: TEdit; var AKol: Integer): Boolean;
    procedure OdpriCenike;
    function PozicijaVrste(V:Integer):Integer;
    procedure OdpriPanele;
    procedure PodajObroke_SM;
    procedure PodajObroke_Stev;
    function DatumskaOmejitev_OK : boolean;
  public
    { Public declarations }
    function IzbiraStoritve(Nova, Kat : integer;
                            var Vrsta:Integer;const Glava:string;
                            var Storitev,Pogodba,Cenik_ai,Valuta,Oblika,Kol:Integer;
                            var Cena, Popust : Double;
                            var NacObrS, Placnik, Obrat : Integer;
                            var DatOd, DatDo : TDateTime;
                            var Obroki : string;
                            var SM_Z, SM_K, SM_V : integer;
                            var Kol_Z,Kol_K,Kol_V : integer) : Boolean;
  end;

var
  frmHitraStoritev: TfrmHitraStoritev;

implementation

uses
  DialogOsnova, AppGlob, DataStor_Cenik, DataDolocila, Global_params, DataSQL,
  DataRezervacije, UnitListeREC, DataValutaIzbira, UnitPrevod, formStylesRcp;

{$R *.DFM}

function TfrmHitraStoritev.IzbiraStoritve(Nova, Kat : integer;
                                          var Vrsta:Integer;const Glava:string;
                                          var Storitev,Pogodba,Cenik_ai,Valuta,Oblika,Kol:Integer;
                                          var Cena, Popust : Double;
                                          var NacObrS, Placnik, Obrat : Integer;
                                          var DatOd, DatDo : TDateTime;
                                          var Obroki : string;
                                          var SM_Z, SM_K, SM_V : integer;
                                          var Kol_Z,Kol_K,Kol_V : integer) : Boolean;
begin
  {Caption := Glava;}
  Label3.Visible := (not SkrijAgPopust_prm) OR Glob_ShowAgPopust;
  edPopust.Visible := (not SkrijAgPopust_prm) OR Glob_ShowAgPopust;
  Label4.Visible := (not SkrijAgPopust_prm) OR Glob_ShowAgPopust;
  Label6.Visible := (not SkrijAgPopust_prm) OR Glob_ShowAgPopust;
  edCena2.Visible := (not SkrijAgPopust_prm) OR Glob_ShowAgPopust;

  FNova := Nova;
  FKat := Kat;
  FVrsta := Vrsta;
  edStoritev.Clear;
  edStoritev.ReadOnly := Recepcija_prm = 'CATEZ';
  edOpis.Clear;
  edPlacnikID.Clear;
  edPlacnik.Clear;
  ActiveControl := cbVrstaC;
  {ActiveControl := edStoritev;}
  edOpis.Enabled := False;
  edPlacnik.Enabled := False;
  edCena.ReadOnly := true;

  Curr_Obroki := '';
  save_obroki := Curr_Obroki;
  Curr_SM_Z := 0; Curr_SM_K := 0; Curr_SM_V := 0;
  Curr_Kol_Z:= 0; Curr_Kol_K:= 0; Curr_Kol_V:= 0;


  edDatumOd.MinDate := 0;
  edDatumOd.MaxDate := 0;
  edDatumDo.MinDate := 0;
  edDatumDo.MaxDate := 0;
  edDatumOd.Date := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
  edDatumDo.Date := dmDolocila.tblDolocilaDATUM_KON.AsDateTime;
  edDatumOd.MinDate := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
  edDatumOd.MaxDate := dmDolocila.tblDolocilaDATUM_KON.AsDateTime-1;
  edDatumDo.MinDate := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime+1;
  edDatumDo.MaxDate := dmDolocila.tblDolocilaDATUM_KON.AsDateTime;

  edDatum.MinDate := 0;
  edDatum.MaxDate := 0;
  edDatum.Date := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
  edDatum.MinDate := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
  edDatum.MaxDate := dmDolocila.tblDolocilaDATUM_KON.AsDateTime;

  edDatum2.MinDate := 0;
  edDatum2.MaxDate := 0;
  edDatum2.Date := dmDolocila.tblDolocilaDATUM_KON.AsDateTime;
  edDatum2.MinDate := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime+1;
  edDatum2.MaxDate := dmDolocila.tblDolocilaDATUM_KON.AsDateTime;


  if FNova = 1 then begin   // nova
    if (Vrsta=3) then
      TekocaKol := Kol
    else
      TekocaKol := 1;
    edKolicina.text:=IntToStr(TekocaKol);
  end

  else begin //if FNova <> 1 then begin  // spreminjanje

    if (Vrsta = 3) AND (DatOd<>0) then begin
      edDatumOd.Date := DatOd;
      edDatumDo.Date := DatDo;
    end
    else if (Vrsta > Dajatve) AND (DatOd<>0) then begin
      edDatum.Date := DatOd;

      if DatOd<>DatDo then
        edDatum2.Date := DatDo;
    end;

    FVrsta := Vrsta;
    edStoritev.Text := IntToStr(Storitev);
    FTekocaPogodba:= Pogodba;
    TekocaPogodba := Pogodba;
    TekociC_AI := Cenik_ai;
    ZnizCena := Cena;
    TekociPopust := Popust;
    if TekociPopust = 100 then
      OsnCena := 0
    else
      OsnCena := ZnizCena * 100 / (100-TekociPopust);
    cbValute.KeyValue := Valuta;
    TekocaOblika := Oblika;
    OblikaStor.ItemIndex := TekocaOblika;
    OblikaStorChange(Self);

    TekocaKol := Kol;
    edKolicina.text:=IntToStr(TekocaKol);
    edObracun.ItemIndex := NacObrS;
    TekociPlacnik := Placnik;
    TekociObrat := Obrat;

    Curr_Obroki := Obroki;
    save_obroki := Curr_Obroki;
    Curr_SM_Z := SM_Z;
    Curr_SM_K := SM_K;
    Curr_SM_V := SM_V;

    Curr_Kol_Z := Kol_Z;
    Curr_Kol_K := Kol_K;
    Curr_Kol_V := Kol_V;

  end;

  cbObroki.ItemIndex := dmDolocila.IndeksOdObrokov(Curr_Obroki);

  if FVrsta = Bivanje then begin
    ed_Z.Text := IntToStr(Curr_SM_Z);
    edNazivZ.Text := NazivSTR_MEST(Curr_SM_Z);
    ed_K.Text := IntToStr(Curr_SM_K);
    edNazivK.Text := NazivSTR_MEST(Curr_SM_K);
    ed_V.Text := IntToStr(Curr_SM_V);
    edNazivV.Text := NazivSTR_MEST(Curr_SM_V);

    edStZ.Text := IntToStr(Curr_Kol_Z);
    edStK.Text := IntToStr(Curr_Kol_K);
    edStV.Text := IntToStr(Curr_Kol_V);
    cbObroki.Enabled := true;
    edStZ.ReadOnly := true;
    edStK.ReadOnly := not ((Curr_Obroki='101') or (Curr_Obroki='110'));
    edStV.ReadOnly := not ((Curr_Obroki='101') or (Curr_Obroki='110'));
  end
  else if FVrsta = dodatne then begin
    ed_Z.Text := IntToStr(Curr_SM_Z);
    edNazivZ.Text := NazivSTR_MEST(Curr_SM_Z);
    ed_Z.ReadOnly := not (Copy(Curr_Obroki,1,1)='1');
    ed_K.Text := IntToStr(Curr_SM_K);
    edNazivK.Text := NazivSTR_MEST(Curr_SM_K);
    ed_K.ReadOnly := not (Copy(Curr_Obroki,2,1)='1');
    ed_V.Text := IntToStr(Curr_SM_V);
    edNazivV.Text := NazivSTR_MEST(Curr_SM_V);
    ed_V.ReadOnly := not (Copy(Curr_Obroki,3,1)='1');

    edStZ.Text := IntToStr(Curr_Kol_Z);
    edStK.Text := IntToStr(Curr_Kol_K);
    edStV.Text := IntToStr(Curr_Kol_V);
    cbObroki.Enabled := false;
    edStZ.ReadOnly := true;
    edStK.ReadOnly := true;
    edStV.ReadOnly := true;
  end;


  Result := (ShowModal=mrOK) and TryStrToInt(Trim(edStoritev.Text), Storitev);

  if Result then begin
    Vrsta := FVrsta;
    Pogodba := TekocaPogodba;
    {if TekocaPogodba < SKU_CENIK then begin}
    {if (Vrsta = Bivanje) AND (Recepcija_prm='PALACE') then begin}
      Cenik_ai := TekociC_AI;
      Cena := ZnizCena {OsnCena};
    {end
    else begin
      Cenik_ai := 0;
      Cena := 0;
    end;}
    Valuta := cbValute.KeyValue;
    Popust := TekociPopust;
    Oblika := TekocaOblika;
    Kol := TekocaKol;
    NacObrS := edObracun.ItemIndex;
    Placnik := TekociPlacnik;
    Obrat := TekociObrat;

    DatOd := edDatumOd.Date;
    DatDo := edDatumDo.Date;

    if FVrsta > Dajatve then begin
      DatOd := edDatum.Date;
      if TekocaOblika = 0 then
        DatDo := edDatum.Date
      else
        DatDo := edDatum2.Date;
    end;


    Obroki := Curr_Obroki;
    SM_Z := Curr_SM_Z;
    SM_K := Curr_SM_K;
    SM_V := Curr_SM_V;
    Kol_Z := Curr_Kol_Z;
    Kol_K := Curr_Kol_K;
    Kol_V := Curr_Kol_V;
  end;
end;

procedure TfrmHitraStoritev.FormActivate(Sender: TObject);
begin
  Screen.Cursor := crDefault;
end;

procedure TfrmHitraStoritev.FormShow(Sender: TObject);
var
  jezik,valuta : integer;
  NacObrac,vrstacenik:integer;
begin
  Screen.Cursor := crDefault;
  cbVrstaStor.Enabled := FNova = 1;

  if Recepcija_prm = 'BLED_GHT' then begin
    cbCenikiTG.Visible := true;
    cbCenikiTG.Caption := PrevedenTekst('Ceniki tipa gosta: ') + NazivTipaGosta(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
  end
  else begin
    cbCenikiTG.Visible := false;
    cbCenikiTG.Checked := false;
  end;

  OdpriCenike;


//  OdpriPanele;
//  cbVrstaStor.Enabled := FNova = 1;

  if FNova = 1 then begin
    if FVrsta = Bivanje then
      cbVrstaStor.ItemIndex := 0
    else if (FVrsta = Dajatve) AND (Recepcija_prm<>'KRKA_ZDR') AND (Recepcija_prm<>'OLIMJE') AND ((ZahtevaDajatve_prm)OR(ZahtevaDajatve2_prm)) then
      cbVrstaStor.ItemIndex := 1
    else
      cbVrstaStor.ItemIndex := 2;

    NacObrStor := 0;
  {  dmSQL.Query('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST'+
                ' where TIP_GOST.TIP_GOST_ID = '+IntToStr(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger), 'DBRECEPC');
    if (not dmSQL.Prazno) then
      NacObrStor := dmSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;}


    OblikaStor.Enabled := true;
    OblikaStor.ItemIndex := 0;
    TekocaOblika := OblikaStor.ItemIndex;

    cbVrstaStorChange(Self);

    //    edDatum.Enabled := OblikaStor.ItemIndex=0;

//    edKolicina.text:='1';
//    TekocaKol := 1;
    edKolicina.Enabled := true;


    TekociPlacnik := 0;

    NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger,jezik,valuta);
    if DefValuta_prm <> 0 then
      cbValute.KeyValue := DefValuta_prm
    else
      cbValute.KeyValue := valuta;

    if (FVrsta=Dajatve) AND ValutaDajatveSIT_prm then
      cbValute.KeyValue := VodilnaValuta_prm;

    OsnObrat := dmDolocila.tblDolocilaOBRAT_ID.AsInteger;
    TekociObrat := dmDolocila.tblDolocilaOBRAT_ID.AsInteger;
    TekociDatum := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
    TekociPopust := 0;
    TekociC_AI := 0;
    OsnCena := 0;
    ZnizCena := 0;
    edCena.Text := '';
    edCena2.Text := '';
    edPopust.Text := '';
  end
  else begin
    if TekocaPogodba <> FTekocaPogodba then begin
      TekocaPogodba := FTekocaPogodba;
      sqlCeniki.Locate('CENIK_ID',TekocaPogodba,[]);
      cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
    end;

    OsnObrat := dmDolocila.tblDolocilaOBRAT_ID.AsInteger;
    TekociDatum := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
    OblikaStor.ItemIndex := TekocaOblika;

    cbVrstaStor.ItemIndex := PozicijaVrste(FVrsta);
    cbVrstaStorChange(Self);
    edOpis.Text := NazivStoritve(FVrsta,StrToInt(Trim(edStoritev.Text)));

//    edDatum.Enabled := OblikaStor.ItemIndex=0;

    edCena.Text := FormatFloat('###,###,##0.00',OsnCena);
    edCena2.Text := FormatFloat('###,###,##0.00',ZnizCena);
    edPopust.Text := FloatToStr(TekociPopust);
  end;

  if (FNova <> 1) AND (FVrsta=3) AND edDatumOd.CanFocus then
    edDatumOd.SetFocus
  else if (FNova <> 1) AND (FVrsta<>3) AND edStoritev.CanFocus then
    edStoritev.SetFocus;
end;

procedure TfrmHitraStoritev.PodajCeno;
var
  Oblika,TipProstora,StorId : integer;
  PaketDS : Double;
  Params : array[0..0] of Variant;
begin
  if not TryStrToInt(Trim(edStoritev.Text), StorId) then Exit;
  Oblika := TekocaOblika;
  if FVrsta = 3 then begin
    TipProstora := dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger;
  end
  else
    TipProstora := 0;

//  OsnCena := CenaStoritveNaDan_Paket(TekocaPogodba,TekociObrat,FVrsta,StrToInt(Trim(edStoritev.Text)),cbValute.KeyValue,
//                                     TekociDatum,dmDolocila.tblDolocilaDATUM_KON.AsDateTime,
//                                     TekociC_AI, Oblika);


  OsnCena := CenaStoritveNaDan_DnevneCene(TekocaPogodba,TekociObrat,TipProstora,
                                             FVrsta,StorId,
                                             cbValute.KeyValue,edDatumOd.Date,edDatumOd.Date,TekociC_AI,PaketDS);

  if FVrsta = 3 then begin
    Params[0] := TekociC_AI;
    dmSQL.QueryPrm('select coalesce(KOLICINA,1) Dni_Paket '+
                   ' from CENIK_SEST '+
                  ' where CENIK_AI = :Cenik_ai '+
                    ' and VRSTA_STORITVE = 1','dbRecepc', Params);
    OsnCena := (OsnCena * dmSQL.SQL.FieldByName('Dni_Paket').AsFloat) + PaketDS;
  end;


  ZnizCena := OsnCena * (100-TekociPopust) / 100;
//  TekociPopust := 0;
//  edPopust.Text := '0';
  edCena.Text := FormatFloat('###,###,##0.00',OsnCena);
  edCena2.Text := FormatFloat('###,###,##0.00',ZnizCena);

  OblikaStor.Enabled := true;
  if FVrsta = Paketi then begin
    OblikaStor.ItemIndex := Oblika;
    OblikaStorChange(Self);
    OblikaStor.Enabled := false;
  end;
end;


procedure TfrmHitraStoritev.PodajObroke_SM;
var
  SM, StorId : integer;
  Params : array[0..0] of Variant;
begin
  if FVrsta = Bivanje then begin
    dmStor_cenik.sqlObroki_SM.Close;
    dmStor_cenik.sqlObroki_SM.ParamByName('Cenik_ai').AsInteger := TekociC_AI;
    dmStor_cenik.sqlObroki_SM.Open;
    if not (dmStor_cenik.sqlObroki_SM.Eof AND dmStor_cenik.sqlObroki_SM.Bof) then begin
      Curr_obroki := dmStor_cenik.sqlObroki_SMOBROKI.AsString;
      save_obroki := Curr_Obroki;
      Curr_SM_Z := dmStor_cenik.sqlObroki_SMKUHINJA_ID.AsInteger;
      Curr_SM_K := dmStor_cenik.sqlObroki_SMKUHINJA_ID_K.AsInteger;
      Curr_SM_V := dmStor_cenik.sqlObroki_SMKUHINJA_ID_V.AsInteger;

      cbObroki.ItemIndex := dmDolocila.IndeksOdObrokov(Curr_Obroki);
      cbObroki.Enabled := true;

      ed_Z.Text := IntToStr(Curr_SM_Z);
      edNazivZ.Text := NazivSTR_MEST(Curr_SM_Z);
      ed_K.Text := IntToStr(Curr_SM_K);
      edNazivK.Text := NazivSTR_MEST(Curr_SM_K);
      ed_V.Text := IntToStr(Curr_SM_V);
      edNazivV.Text := NazivSTR_MEST(Curr_SM_V);

      PodajObroke_Stev;

    end;
    dmStor_cenik.sqlObroki_SM.Close;
  end
  else if FVrsta=dodatne then begin
    if not TryStrToInt(Trim(edStoritev.Text), StorId) then Exit;
    Params[0] := StorId;
    dmsql.QueryPrm('select OBROKI, OBLIKA_STORITVE from STORITEV where vrsta_storitve=5 and STORITEV_ID = :StorId','DBRECEPC', Params);
    if (not dmsql.Prazno) then begin

      if dmsql.sql.fieldbyname('OBLIKA_STORITVE').AsInteger = 1 then begin
        TekocaOblika := 1;
        OblikaStor.ItemIndex := 1;
      end;

      if (dmsql.sql.fieldbyname('OBROKI').AsString <> '') then begin
        Curr_Obroki := dmsql.sql.fieldbyname('OBROKI').AsString;
        save_obroki := Curr_Obroki;

        PostaviStrMestoStoritve(TekociObrat,FVrsta,StorId, SM);
        if SM<>0 then begin
          if (Copy(Curr_Obroki,1,1)='1') then begin
            Curr_Kol_Z := TekocaKol;
            Curr_SM_Z := SM;
          end
          else begin
            Curr_Kol_Z:= 0;
            Curr_SM_Z := 0;
          end;

          if (Copy(Curr_Obroki,2,1)='1') then begin
            Curr_Kol_K := TekocaKol;
            Curr_SM_K := SM;
          end
          else begin
            Curr_Kol_K:= 0;
            Curr_SM_K := 0;
          end;

          if (Copy(Curr_Obroki,3,1)='1') then begin
            Curr_Kol_V := TekocaKol;
            Curr_SM_V := SM;
          end
          else begin
            Curr_Kol_V:= 0;
            Curr_SM_V := 0;
          end;


          ed_Z.Text := IntToStr(Curr_SM_Z);
          edNazivZ.Text := NazivSTR_MEST(Curr_SM_Z);
          ed_Z.ReadOnly := not (Copy(Curr_Obroki,1,1)='1');
          ed_K.Text := IntToStr(Curr_SM_K);
          edNazivK.Text := NazivSTR_MEST(Curr_SM_K);
          ed_K.ReadOnly := not (Copy(Curr_Obroki,2,1)='1');
          ed_V.Text := IntToStr(Curr_SM_V);
          edNazivV.Text := NazivSTR_MEST(Curr_SM_V);
          ed_V.ReadOnly := not (Copy(Curr_Obroki,3,1)='1');

          edStZ.Text := IntToStr(Curr_Kol_Z);
          edStK.Text := IntToStr(Curr_Kol_K);
          edStV.Text := IntToStr(Curr_Kol_V);
          cbObroki.Enabled := false;
          edStZ.ReadOnly := true;
          edStK.ReadOnly := true;
          edStV.ReadOnly := true;

        end;
      end
      else begin
        Curr_Obroki := '';
        save_obroki := Curr_Obroki;
        Curr_SM_Z := 0; Curr_SM_K := 0; Curr_SM_V := 0;
        Curr_Kol_Z:= 0; Curr_Kol_K:= 0; Curr_Kol_V:= 0;
      end;


    end;

  end;
end;

procedure TfrmHitraStoritev.PodajObroke_Stev;
begin
  if Copy(Curr_Obroki,1,1) = '1' then
    Curr_Kol_Z := TekocaKol
  else
    Curr_Kol_Z := 0;

  if Copy(Curr_Obroki,2,1) = '1' then
    Curr_Kol_K := TekocaKol
  else
    Curr_Kol_K := 0;

  if Copy(Curr_Obroki,3,1) = '1' then
    Curr_Kol_V := TekocaKol
  else
    Curr_Kol_V := 0;

  edStZ.Text := IntToStr(Curr_Kol_Z);
  edStK.Text := IntToStr(Curr_Kol_K);
  edStV.Text := IntToStr(Curr_Kol_V);

  edStZ.ReadOnly := true;
  edStK.ReadOnly := not ((Curr_Obroki='101') or (Curr_Obroki='110'));
  edStV.ReadOnly := not ((Curr_Obroki='101') or (Curr_Obroki='110'));
end;

procedure TfrmHitraStoritev.edStoritevExit(Sender: TObject);
var
  StorStr,Naziv : string;
  StorId : Integer;
begin
  if (ActiveControl=btnCancel) OR
     (ActiveControl=cbVrstaC) OR
     (ActiveControl=cbValute) then Exit;

  StorStr := Trim(edStoritev.Text);


  if not TryStrToInt(StorStr, StorId) then begin
    ActiveControl := edStoritev;
    edStoritev.Clear;
    edOpis.Clear;
  end
  else begin
    Naziv := NazivStoritve(FVrsta,StorId);

    if Naziv='' then begin
      ActiveControl := edStoritev;
      edStoritev.Clear;
      edOpis.Clear;
    end
    else begin
      edOpis.Text := Naziv;

      if edStoritev.Modified then begin
        PodajCeno;
        PodajObroke_SM;
        cbVrstaStorChange(Self);
      end;

      if TekociC_AI=0 then begin
        MessageDlg(PrevedenTekst('Izbrana storitev ne obstaja v ceniku!'),mtError,[mbOk],0);
        edStoritev.SetFocus;
        edStoritev.SelectAll;
      end;

      if (FVrsta > Dajatve) AND (OsnCena=0) then
        edCena.ReadOnly := false
      else
        edCena.ReadOnly := true;
    end;
  end;
end;

procedure TfrmHitraStoritev.FormKeyPress(Sender: TObject; var Key: Char);
begin
  dlgOsnova.FormKeyPress(Sender,Key);
end;

function TfrmHitraStoritev.PozicijaVrste(V:Integer):Integer;
var
  I, ParsedID : integer;
  S,ID : string;
begin
  Result := -1;

  for I:=0 to cbVrstaStor.Items.Count -1  do begin
    S := Copy(cbVrstaStor.Items[I],1, Pos(#9,cbVrstaStor.Items[I])-1 );
    ID := cbVrstaStor.GetComboValue(S);
    if TryStrToInt(ID, ParsedID) and (ParsedID = V) then begin
      Result := I;
      Exit;
    end;
  end;
end;

function TfrmHitraStoritev.DatumskaOmejitev_OK : boolean;
var
  Params : array[0..1] of Variant;
begin
  Result := true;

  if (FNova = 1) and (FVrsta = 3) then begin
    Params[0] := TekociObrat;
    Params[1] := TekocaPogodba;

    dmsql.QueryPrm('select DAT_MAX_VPIS from CENIK_GL_HIS '+
                   ' where OBRAT_ID = :Obrat '+
                     ' and POGODBA_ID = :Cenik '+
                     ' and '+FormatSQLDate(edDatumOd.Date)+' between DAT_VELJ_OD and DAT_VELJ_DO','DBRECEPC', Params);

    if (not dmsql.Prazno) and
       (dmsql.sql.fieldbyname('DAT_MAX_VPIS').Value <> null) and
       (dmsql.sql.fieldbyname('DAT_MAX_VPIS').AsDateTime < dmGlaveRezervacij.tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime) then begin
      Result := false;
      SplosnaNapaka(PrevedenTekst('Izbira cenika ni dovoljeno. Datum vpisa nove rezervacije na ceniku je poteklo!'))
    end;
  end;
end;


procedure TfrmHitraStoritev.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  {DovoljeneVrsteStoritev : TMnozicaVrstStoritev;}
  TekocaVrsta,Vrsta,Sifra,Cenik_ai,Valuta,TipProstora : Integer;
  Cena : Double;
  Cenik, SM_id, CurStor : Integer;
  P_id,Naziv : string;
  Params : array[0..0] of Variant;
begin
  if Key=VK_F2 then
    if (ActiveControl = edPlacnikID) then begin
      if ListaZDR_Placnikov(P_id,Naziv) then begin
        TekociPlacnik := StrToInt(P_id);
        edPlacnikID.Text := IntToStr(TekociPlacnik);
        edPlacnik.Text := Naziv;
      end;
    end
    else if (ActiveControl = ed_Z) then begin
      if ListaSTR_MEST_omeji(SM_id,Naziv) then begin
        Curr_SM_Z := SM_id;
        ed_Z.Text := IntToStr(Curr_SM_Z);
        edNazivZ.Text := Naziv;
      end;
    end
    else if (ActiveControl = ed_K) then begin
      if ListaSTR_MEST_omeji(SM_id,Naziv) then begin
        Curr_SM_K := SM_id;
        ed_K.Text := IntToStr(Curr_SM_K);
        edNazivK.Text := Naziv;
      end;
    end
    else if (ActiveControl = ed_V) then begin
      if ListaSTR_MEST_omeji(SM_id,Naziv) then begin
        Curr_SM_V := SM_id;
        ed_V.Text := IntToStr(Curr_SM_V);
        edNazivV.Text := Naziv;
      end;
    end
    else begin
      Vrsta := 0;
      Sifra := 0;

      {DovoljeneVrsteStoritev := [FVrsta];}
      TekocaVrsta := FVrsta;

      if (TekocaVrsta = Zdravstvo) AND (ZDR_Cenik_prm <> 0) then begin
        TekociObrat := ZDR_Cenik_prm;
        Cenik := IND_CENIK;
      end
      else begin
        TekociObrat := OsnObrat;
        Cenik := TekocaPogodba;
      end;

      if TekocaVrsta = 3 then begin
        TipProstora := dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger;
      end
      else
        TipProstora := 0;


      if not DatumskaOmejitev_OK then exit;

      if IzberiStoritevCenika(TekocaVrsta,Cenik,TekociObrat,cbValute.KeyValue,TipProstora,edDatumOd.Date,false,
                              Vrsta,Sifra,Valuta,Cenik_ai,Cena) then begin

        Params[0] := Cenik_ai;
        dmsql.QueryPrm('select POGODBA_ID,OBRAT_ID from CENIK where CENIK_AI = :Cenik_ai','DBRECEPC', Params);
        if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('POGODBA_ID').AsInteger <> 0)
                              AND (dmsql.sql.fieldbyname('OBRAT_ID').AsInteger <> 0) then begin
          TekociObrat := dmsql.sql.fieldbyname('OBRAT_ID').AsInteger;
          TekocaPogodba := dmsql.sql.fieldbyname('POGODBA_ID').AsInteger;
        end;

        if (not TryStrToInt(Trim(edStoritev.Text), CurStor)) OR (CurStor <> Sifra) then begin
          TekociPopust := 0;
          edPopust.Text := FloatToStr(TekociPopust);
        end;

        edStoritev.Text := IntToStr(Sifra);

        FVrsta := Vrsta;
        cbVrstaStor.ItemIndex := PozicijaVrste(FVrsta);

        edOpis.Text := NazivStoritve(FVrsta,Sifra);
        TekociC_AI := Cenik_ai;

        if cbValute.KeyValue<>Valuta then
          cbValute.KeyValue := Valuta;

        PodajCeno;
        PodajObroke_SM;

        cbVrstaStorChange(Self);

        if (FVrsta > Dajatve) AND (OsnCena=0) then
          edCena.ReadOnly := false
        else
          edCena.ReadOnly := true;

        if (FVrsta = Dajatve) OR
           ((FVrsta > Dajatve) AND (OsnCena<>0)) then
          edKolicina.SetFocus;
//        else if edDatumOd.CanFocus then
//          edDatumOd.SetFocus
//        else
//          btnOK.SetFocus;
      end;
    end;
end;

procedure TfrmHitraStoritev.OdpriCenike;
var
  VrstaCenika,cenik : integer;
  Stavek : string;
  Params1 : array[0..0] of Variant;

  function TipGostaSkupinski(sifra:integer) : boolean;
  var
    Params : array[0..0] of Variant;
  begin
    Result := false;

    Params[0] := sifra;
    dmsql.QueryPrm('SELECT VRSTA_CENIK FROM TIP_GOST WHERE TIP_GOST_ID = :TipGostId','dbRecepc', Params);

    if not dmsql.Prazno then
      Result := dmSQL.sql.fieldbyname('VRSTA_CENIK').AsInteger = 1;
  end;

  function PredlagajCenik(Kat : integer) : integer;
  var
    Params : array[0..2] of Variant;
  begin
    Result := IND_CENIK;

    try
      Params[0] := dmDolocila.tblDolocilaOBRAT_ID.AsInteger;
      Params[1] := Kat;
      Params[2] := Kat;
      dmsql.QueryPrm('select VRSTA_CENIKA.CENIK_ID, VRSTA_CENIKA.NAZIV '+
                   ' from VRSTA_CENIKA,VRSTA_CENIKA_OBRAT '+
                  ' where VRSTA_CENIKA.VRSTA < 2 '+
                    ' and VRSTA_CENIKA.CENIK_ID = VRSTA_CENIKA_OBRAT.CENIK_ID '+
                    ' and VRSTA_CENIKA_OBRAT.OBRAT_ID = :Obrat '+
                    ' and decode(VRSTA_CENIKA_OBRAT.KATEGORIJA_ID,0,:Kat1,VRSTA_CENIKA_OBRAT.KATEGORIJA_ID) = :Kat2','dbRecepc', Params);

      if not dmsql.Prazno then
        Result := dmSQL.sql.fieldbyname('CENIK_ID').AsInteger;
    except
    end;
  end;

begin
  if (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger<>0) AND
     (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger<MAX_POG_CENIK) then
    Stavek := 'select NAZIV,CENIK_ID from VRSTA_CENIKA '+
                          ' where VRSTA<=2 '+
                          '   and REC_ZDR='+IntToStr(1)+
                          '   and (CENIK_ID in (999999,999998,:MaxPogCen) OR '+
                          '        CENIK_ID in (select distinct POGODBA_ID from CENIK '+
                          '                      where CENIK.OBRAT_ID = :Obrat '+
                          '                        and CENIK.DAT_VELJ_OD <= :DatDo '+
                          '                        and CENIK.DAT_VELJ_DO >= :DatOd '+
                          '                        and CENIK.POGODBA_ID >= :MaxPogCen)) '
  else
    Stavek := 'select NAZIV,CENIK_ID from VRSTA_CENIKA '+
                          ' where VRSTA<2 '+
                          '   and REC_ZDR='+IntToStr(1)+
                          '   and (CENIK_ID in (999999,999998,:MaxPogCen) OR '+
                          '        CENIK_ID in (select distinct POGODBA_ID from CENIK '+
                          '                      where CENIK.OBRAT_ID = :Obrat '+
                          '                        and CENIK.DAT_VELJ_OD <= :DatDo '+
                          '                        and CENIK.DAT_VELJ_DO >= :DatOd '+
                          '                        and CENIK.POGODBA_ID >= :MaxPogCen)) ';

  if cbCenikiTG.Checked then
    Stavek := Stavek + ' and (TIP_GOST_ID = 0 or TIP_GOST_ID = :TipGostId) ';

  Stavek := Stavek + ' order by NAZIV ';

  sqlCeniki.Close;
  sqlCeniki.SQL.Text := Stavek;
  sqlCeniki.paramByName('MaxPogCen').AsInteger:=MAX_POG_CENIK;
  sqlCeniki.paramByName('Obrat').AsInteger:=dmDolocila.tblDolocilaOBRAT_ID.AsInteger;
  sqlCeniki.paramByName('DatOd').AsDateTime:=dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
  sqlCeniki.paramByName('DatDo').AsDateTime:=dmDolocila.tblDolocilaDATUM_KON.AsDateTime;
  if cbCenikiTG.Checked then
    sqlCeniki.paramByName('TipGostId').AsInteger:=dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger;
  sqlCeniki.Open;

  if (((Recepcija_prm='KRKA_ZDR') and (FVrsta<>Dajatve)) OR
      ((Recepcija_prm<>'KRKA_ZDR') and (FVrsta=Bivanje))) AND //(FVrsta<>Dajatve)  AND
     (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger<>0) AND
     (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger<MAX_POG_CENIK) then begin

    Params1[0] := dmDolocila.tblDolocilaPOGODBA_ID.AsInteger;
    dmsql.QueryPrm('select CENIK_ID from POGODBA where POGODBA_ID = :PogodbaId','dbRecepc', Params1);
    if (not dmsql.Prazno) AND (dmSQL.sql.fieldbyname('CENIK_ID').AsInteger<>MAX_POG_CENIK) then begin
      sqlCeniki.Locate('CENIK_ID',dmSQL.sql.fieldbyname('CENIK_ID').AsInteger,[]);
      cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
      TekocaPogodba := dmSQL.sql.fieldbyname('CENIK_ID').AsInteger;
    end
    else begin
      sqlCeniki.Locate('CENIK_ID',MAX_POG_CENIK,[]);
      cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
      TekocaPogodba := dmDolocila.tblDolocilaPOGODBA_ID.AsInteger;
    end;
  end

  else begin

    if CenikKategorija_prm AND (FVrsta=Bivanje) then begin
      cenik := PredlagajCenik(FKat);
      sqlCeniki.Locate('CENIK_ID',cenik,[]);
      cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
      TekocaPogodba := cenik;
    end
    else if (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger>MAX_POG_CENIK) AND
            (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger<>IND_CENIK) AND
            (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger<>SKU_CENIK) AND (FVrsta=Bivanje) AND
            (sqlCeniki.Locate('CENIK_ID',dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,[])) then begin
      cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
      TekocaPogodba := dmDolocila.tblDolocilaPOGODBA_ID.AsInteger;
    end
    else if (TipGostaSkupinski(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger) AND (FVrsta=Bivanje)) then begin
      TekocaPogodba := PostaviPrivzetiCenik(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,SKU_CENIK);
      if not sqlCeniki.Locate('CENIK_ID',TekocaPogodba,[]) then begin
        sqlCeniki.Locate('CENIK_ID',SKU_CENIK,[]);
        TekocaPogodba := SKU_CENIK;
      end;
      cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
    end
    else if (FVrsta=Bivanje) then begin
      TekocaPogodba := PostaviPrivzetiCenik(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,IND_CENIK);
      if not sqlCeniki.Locate('CENIK_ID',TekocaPogodba,[]) then begin
        sqlCeniki.Locate('CENIK_ID',IND_CENIK,[]);
        TekocaPogodba := IND_CENIK;
      end;
      cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
    end
    else begin
      sqlCeniki.Locate('CENIK_ID',IND_CENIK,[]);
      TekocaPogodba := IND_CENIK;
      cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
    end;

    if PrikazCenikov_prm AND (FVrsta=Bivanje) then begin
      NazivTipaPrograma(dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger,VrstaCenika);
      if VrstaCenika<>0 then begin
        TekocaPogodba:=VrstaCenika;
        sqlCeniki.Locate('CENIK_ID',VrstaCenika,[]);
        cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
      end;
    end;
  end;

end;


procedure TfrmHitraStoritev.OdpriPanele;
var
  i, NewHeight : integer;
begin
  DisableAlign;
  try
    Panel2.Visible := (FVrsta = Bivanje) AND (FNova <> 1) and DnevneCene_prm;
    Panel7.Visible := (((FVrsta = Bivanje) {AND (FNova <> 1)}) OR ((FVrsta = dodatne) AND (Curr_Obroki<>''))) and DnevneCene_prm;
    Panel5.Visible := {(FNova = 1) OR} (FVrsta > Bivanje);
    Panel6.Visible := {(FNova = 1) OR} ((FVrsta >= Zdr_stor) AND (FVrsta <= Zdravstvo));

    Panel7.Align := alNone;  //alBottom;
    Panel7.Height := 120;

    NewHeight := 55;
    for i := 0 to Self.ComponentCount-1 do
      if Self.Components[i] is TPanel then
        if (Self.Components[i] as TPanel).Visible then
          NewHeight := NewHeight + (Self.Components[i] as TPanel).Height;

    Self.Height := NewHeight;

    if Panel7.Visible then
      Panel7.Align := alClient;
  finally
    EnableAlign;
  end;
end;


procedure TfrmHitraStoritev.cbCenikiTGClick(Sender: TObject);
begin
  OdpriCenike;
end;

procedure TfrmHitraStoritev.cbObrokiEnter(Sender: TObject);
begin
  save_obroki1 := Curr_Obroki;
end;

procedure TfrmHitraStoritev.cbObrokiExit(Sender: TObject);
begin
  if not ( ((dmDolocila.IndeksOdObrokov(save_obroki) in [2,3]) AND
            (cbObroki.ItemIndex in [2,3])) OR
           (dmDolocila.IndeksOdObrokov(save_obroki) >= cbObroki.ItemIndex) ) then begin

    if BlokadaNedolovljenObrok_prm then begin
      cbObroki.ItemIndex := dmDolocila.IndeksOdObrokov(save_obroki);
    end
    else begin
      if MessageDlg(PrevedenTekst('Postrežba ni pravilna! Ali obdržim izbiro?'),mtConfirmation,[mbYes,mbNo],0)<>mrYes then
        cbObroki.ItemIndex := dmDolocila.IndeksOdObrokov(save_obroki);
    end;
  end;


  Curr_Obroki := dmDolocila.ObrokiOdIndeksa(cbObroki.ItemIndex);
  if save_obroki1 <> Curr_Obroki then
    PodajObroke_Stev;
end;

procedure TfrmHitraStoritev.cbVrstaCChange(Sender: TObject);
begin
  if sqlCenikiCENIK_ID.AsInteger = MAX_POG_CENIK then
    TekocaPogodba :=  dmDolocila.tblDolocilaPOGODBA_ID.AsInteger
  else
    TekocaPogodba := sqlCenikiCENIK_ID.AsInteger;
end;

procedure TfrmHitraStoritev.cbVrstaChange(Sender: TObject);
begin
 { if cbVrsta.ItemIndex < cbVrsta.Items.Count - 1 then
    TekocaPogodba := IND_CENIK - cbVrsta.ItemIndex
  else begin
    if dmDolocila.tblDolocilaPOGODBA_ID.AsInteger<>0 then
      TekocaPogodba := dmDolocila.tblDolocilaPOGODBA_ID.AsInteger
    else begin
      cbVrsta.ItemIndex := 0;
      TekocaPogodba := IND_CENIK;
    end;
  end; }
end;

function TfrmHitraStoritev.ParsirajZnesek(const ATekst: string; out AZnesek: Double): Boolean;
var
  S: string;
begin
  S := Trim(ATekst);
  if S = '' then begin
    AZnesek := 0;
    Result := True;
    Exit;
  end;
  if FormatSettings.ThousandSeparator <> #0 then
    S := StringReplace(S, FormatSettings.ThousandSeparator, '', [rfReplaceAll]);
  Result := TryStrToFloat(S, AZnesek);
end;

procedure TfrmHitraStoritev.edPopustChange(Sender: TObject);
begin
  if ActiveControl = edPopust then
    if ParsirajZnesek(edPopust.Text, TekociPopust) then begin
      ZnizCena := OsnCena * (100-TekociPopust) / 100;
      edCena2.Text := FormatFloat('###,###,##0.00',ZnizCena);
    end;
end;

procedure TfrmHitraStoritev.edCena2Change(Sender: TObject);
begin
  if ActiveControl = edCena2 then
    if ParsirajZnesek(edCena2.Text, ZnizCena) then begin
      if OsnCena = 0 then
        TekociPopust := 0
      else
        TekociPopust := (OsnCena - ZnizCena) * 100 / OsnCena;
      edPopust.Text := FloatToStr(TekociPopust);
    end;
end;

procedure TfrmHitraStoritev.StevilskiKeyPress(Sender: TObject; var Key: Char);
var
  Edit: TEdit;
begin
  if Key < #32 then Exit;
  if CharInSet(Key, ['0'..'9']) then Exit;

  if not (Sender is TEdit) then begin
    Key := #0;
    Exit;
  end;
  Edit := TEdit(Sender);

  if (Key = '.') or (Key = ',') then begin
    Key := FormatSettings.DecimalSeparator;
    if (Pos(Key, Edit.Text) > 0) and (Pos(Key, Edit.SelText) = 0) then
      Key := #0;
    Exit;
  end;

  if Key = '-' then begin
    if (Edit.SelStart <> 0) or ((Pos('-', Edit.Text) > 0) and (Pos('-', Edit.SelText) = 0)) then
      Key := #0;
    Exit;
  end;

  Key := #0;
end;

procedure TfrmHitraStoritev.edPopustExit(Sender: TObject);
begin
  if (FVrsta = Bivanje) then
    ActiveControl := btnOk;
end;

procedure TfrmHitraStoritev.Panel5Exit(Sender: TObject);
begin
  ActiveControl := btnOk;
end;

procedure TfrmHitraStoritev.cbVrstaStorChange(Sender: TObject);
var
 s:string;
begin
  if (cbVrstaStor.ItemIndex < 0) or (cbVrstaStor.ItemIndex >= cbVrstaStor.Items.Count) then Exit;

  S := Copy(cbVrstaStor.Items[cbVrstaStor.ItemIndex],1, Pos(#9,cbVrstaStor.Items[cbVrstaStor.ItemIndex])-1 );
  if not TryStrToInt(cbVrstaStor.GetComboValue(S), FVrsta) then Exit;



//  edPopust.Enabled := edPopust.Visible AND (FVrsta < Dajatve);
//  edCena2.Enabled := edPopust.Visible AND (FVrsta < Dajatve);
  edPopust.Enabled := edPopust.Visible AND (FVrsta <> Dajatve);
  edCena2.Enabled := edPopust.Visible AND (FVrsta <> Dajatve);

  if FVrsta > Dajatve then begin
    Label10.Visible := true;
    OblikaStor.Visible := true;

    Label18.Visible := true;
    edDatum.Visible := true;
    Label19.Visible := OblikaStor.ItemIndex=1;
    edDatum2.Visible := OblikaStor.ItemIndex=1;
    if OblikaStor.ItemIndex=0 then
      Label18.Caption := PrevedenTekst('Na dan')
    else
      Label18.Caption := PrevedenTekst('Od');

    Label12.Visible := true;
    edKolicina.Visible := true;
    Label14.Visible := true;
    edObracun.Visible := true;
//    OblikaStor.ItemIndex := 0;
  end
  else if FVrsta = Dajatve then begin
    Label10.Visible := false;
    OblikaStor.Visible := false;
    Label18.Visible := false;
    edDatum.Visible := false;
    Label19.Visible := false;
    edDatum2.Visible := false;
    Label12.Visible := true;
    edKolicina.Visible := true;
    Label14.Visible := true;
    edObracun.Visible := true;
  end
  else begin
    Label10.Visible := false;
    OblikaStor.Visible := false;
    Label18.Visible := false;
    edDatum.Visible := false;
    Label19.Visible := false;
    edDatum2.Visible := false;
    Label12.Visible := false;
    edKolicina.Visible := false;
    Label14.Visible := false;
    edObracun.Visible := false;
  end;

  cbObroki.Enabled := FVrsta = Bivanje;
  edStZ.Visible := FVrsta = Bivanje;
  edStK.Visible := FVrsta = Bivanje;
  edStV.Visible := FVrsta = Bivanje;

  if FVrsta = Bivanje then begin
    ed_Z.Left := cbObroki.Left + 32;
    ed_Z.Width := 68;
    ed_K.Left := cbObroki.Left + 32;
    ed_K.Width := 68;
    ed_V.Left := cbObroki.Left + 32;
    ed_V.Width := 68;
  end
  else begin
    ed_Z.Left := cbObroki.Left;
    ed_Z.Width := cbObroki.Width;
    ed_K.Left := cbObroki.Left;
    ed_K.Width := cbObroki.Width;
    ed_V.Left := cbObroki.Left;
    ed_V.Width := cbObroki.Width;
  end;


  if FNova = 1 then begin
    if FVrsta = Dajatve then
      edObracun.ItemIndex := dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger
    else
      edObracun.ItemIndex := NacObrStor;

//    if (FVrsta = dodatne) AND (Curr_Obroki<>'') then
//      OblikaStor.ItemIndex := 1;
    OblikaStorChange(Self);
  end;


  OblikaStor.Enabled := FVrsta<>Paketi;

  if (FVrsta >= Zdr_stor) AND (FVrsta <= Zdravstvo) then begin
    Label13.Visible := true;
    edPlacnikID.Visible := true;
    edPlacnik.Visible := true;

    if TekociPlacnik = 0 then begin
      if (dmGlaveRezervacij.tblGlaveRezervacijPLACILO_ID.AsInteger = 0) OR
         (FVrsta = Zdravstvo) then
        TekociPlacnik := SifPlacSam_prm
      else
        TekociPlacnik := SifPlacAgen_prm;
    end;
    edPlacnikID.Text := IntToStr(TekociPlacnik);
    edPlacnik.Text := NazivZDR_Placnikov(edPlacnikID.Text);
  end
  else begin
    Label13.Visible := false;
    edPlacnikID.Visible := false;
    edPlacnik.Visible := false;
    TekociPlacnik := 0;
  end;

  OdpriPanele;
end;

procedure TfrmHitraStoritev.cbVrstaStorExit(Sender: TObject);
begin
  if (FVrsta = Paketi) AND (TekocaKol = 1) then begin
    edKolicina.text:='0';
    TekocaKol := 0;
  end
  else if (FVrsta <> Paketi) AND (TekocaKol = 0) then begin
    edKolicina.text:='1';
    TekocaKol := 1;
  end;
end;


procedure TfrmHitraStoritev.OblikaStorChange(Sender: TObject);
begin
  TekocaOblika := OblikaStor.ItemIndex;
  if FVrsta <= Dajatve then Exit;

//  edDatum.Enabled := OblikaStor.ItemIndex=0;

  Label18.Visible := true;
  edDatum.Visible := true;
  Label19.Visible := OblikaStor.ItemIndex=1;
  edDatum2.Visible := OblikaStor.ItemIndex=1;
  if OblikaStor.ItemIndex=0 then
    Label18.Caption := PrevedenTekst('Na dan')
  else
    Label18.Caption := PrevedenTekst('Od');


{  if OblikaStor.ItemIndex=0 then         //kolièina se prikaže vedno, tudi pri trajajoèih
    edKolicina.Enabled := true
  else
    edKolicina.Enabled := false;}
end;

procedure TfrmHitraStoritev.edKolicinaExit(Sender: TObject);
var koliko,err:integer;
begin
  if ActiveControl = btnCancel then Exit;
  val(edKolicina.text,koliko,err);
  if err=0 then
    TekocaKol := koliko
  else begin
    MessageDlg(PrevedenTekst('Vnešena kolièina ni ustrezna!'),mtError,[mbOk],0);
    ActiveControl:=edKolicina;
    edKolicina.SelectAll;
  end;
end;

procedure TfrmHitraStoritev.FormCreate(Sender: TObject);
var
  i: Integer;
begin
  DoubleBuffered := True;
  for i := 0 to ComponentCount - 1 do
    if Components[i] is TPanel then
      TPanel(Components[i]).DoubleBuffered := True;
  if Recepc_Zdrav_prm='RZ' then
    dmsql.Query('select NAZIV,VRSTA_STORITVE from VRSTA_STORITVE '+
                ' where VRSTA_STORITVE in (3,4,5,6,7,11,12) '+
                ' order by VRSTA_STORITVE','dbRecepc')
  else
    dmsql.Query('select NAZIV,VRSTA_STORITVE from VRSTA_STORITVE '+
                ' where VRSTA_STORITVE in (3,4,5,6,7,9,11,12) '+
                ' order by VRSTA_STORITVE','dbRecepc');

  if not dmSQL.Prazno then begin

    cbVrstaStor.Items.Clear;

    while not dmsql.SQL.Eof do begin

      cbVrstaStor.Items.Add(dmSQL.SQL.FieldByName('NAZIV').AsString + #9 +
                              dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsString);

      dmSQL.SQL.Next;
    end;
  end
  else begin
    if Recepc_Zdrav_prm='RZ' then
      cbVrstaStor.Items.Add('ZDRAVSTVO'+ #9 +'7');
  end;

  if Prevedi_prm then begin
    edObracun.Items.Delete(1);
    edObracun.Items.Add(Prosti_rac_str);
  end;
end;

procedure TfrmHitraStoritev.edPlacnikIDExit(Sender: TObject);
var
  Naz : string;
begin
  if ActiveControl = btnCancel then Exit;
  if not TryStrToInt(Trim(edPlacnikID.Text), TekociPlacnik) then begin
    ActiveControl := edPlacnikID;
    Exit;
  end;
  Naz := NazivZDR_Placnikov(edPlacnikID.Text);
  if Naz = '' then
    ActiveControl := edPlacnikID
  else
    edPlacnik.Text := Naz;
end;

procedure TfrmHitraStoritev.edCenaChange(Sender: TObject);
begin
  if not edCena.ReadOnly then
    if ParsirajZnesek(edCena.Text, OsnCena) then begin
      ZnizCena := OsnCena * (100-TekociPopust) / 100;
      edCena2.Text := FormatFloat('###,###,##0.00',ZnizCena);
    end;
end;

function TfrmHitraStoritev.ParsirajKolObroka(AEdit: TEdit; var AKol: Integer): Boolean;
var
  Vrednost: Integer;
begin
  Result := False;
  if ActiveControl = btnCancel then Exit;

  if Trim(AEdit.Text) = '' then
    Vrednost := 0
  else if not TryStrToInt(Trim(AEdit.Text), Vrednost) then begin
    ActiveControl := AEdit;
    Exit;
  end;

  if Vrednost > TekocaKol then begin
    Vrednost := TekocaKol;
    AEdit.Text := IntToStr(Vrednost);
  end;

  AKol := Vrednost;
  Result := True;
end;

procedure TfrmHitraStoritev.edStKExit(Sender: TObject);
begin
  if ParsirajKolObroka(edStK, Curr_Kol_K) and ((Curr_Obroki='101') or (Curr_Obroki='110')) then begin
    Curr_Kol_V := TekocaKol - Curr_Kol_K;
    edStV.Text := IntToStr(Curr_Kol_V);
  end;
end;

procedure TfrmHitraStoritev.edStVExit(Sender: TObject);
begin
  if ParsirajKolObroka(edStV, Curr_Kol_V) and ((Curr_Obroki='101') or (Curr_Obroki='110')) then begin
    Curr_Kol_K := TekocaKol - Curr_Kol_V;
    edStK.Text := IntToStr(Curr_Kol_K);
  end;
end;

procedure TfrmHitraStoritev.edStZExit(Sender: TObject);
begin
  ParsirajKolObroka(edStZ, Curr_Kol_Z);
end;

procedure TfrmHitraStoritev.ObdelajStrMestoExit(AEdit, ANazivEdit: TEdit; var AStrMesto: Integer);
var
  SMId: Integer;
  Naz: string;
begin
  if ActiveControl = btnCancel then Exit;
  if Trim(AEdit.Text) = '' then Exit;
  if not TryStrToInt(Trim(AEdit.Text), SMId) then begin
    ActiveControl := AEdit;
    Exit;
  end;
  if SMId = 0 then Exit;

  Naz := NazivSTR_MEST(SMId);
  if Naz = '' then
    ActiveControl := AEdit
  else begin
    ANazivEdit.Text := Naz;
    AStrMesto := SMId;
  end;
end;

procedure TfrmHitraStoritev.ed_KExit(Sender: TObject);
begin
  ObdelajStrMestoExit(ed_K, edNazivK, Curr_SM_K);
end;

procedure TfrmHitraStoritev.ed_VExit(Sender: TObject);
begin
  ObdelajStrMestoExit(ed_V, edNazivV, Curr_SM_V);
end;

procedure TfrmHitraStoritev.ed_ZExit(Sender: TObject);
begin
  ObdelajStrMestoExit(ed_Z, edNazivZ, Curr_SM_Z);
end;


procedure TfrmHitraStoritev.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if (ModalResult=mrOK) AND (Trim(edStoritev.Text)='') then begin
    ActiveControl := edStoritev;
    CanClose := false;
    Exit;
  end;

  if (ModalResult=mrOK) then begin
    if (FVrsta = bivanje) AND (TekocaKol<=0) then begin
      TekocaKol := dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger;

      if (Copy(Curr_Obroki,1,1)='1') then
        Curr_Kol_Z := TekocaKol
      else
        Curr_Kol_Z:= 0;

      if (Copy(Curr_Obroki,2,1)='1') then
        Curr_Kol_K := TekocaKol
      else
        Curr_Kol_K:= 0;

      if (Copy(Curr_Obroki,3,1)='1') then
        Curr_Kol_V := TekocaKol
      else
        Curr_Kol_V:= 0;

    end
    else if (FVrsta = Dajatve) AND (TekocaKol<=0) then begin
      ActiveControl := edKolicina;
      CanClose := false;
      Exit;
    end
    else if (TekocaKol=0) then begin
      ActiveControl := edKolicina;
      CanClose := false;
      Exit;
    end;
  end;


  sqlCeniki.Close;
end;

end.

