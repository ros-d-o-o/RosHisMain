unit FormHitraStoritev;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, ComCtrls, DBCtrls, Buttons, Mask, MipsComp, 
  wwdbedit, Wwdotdot, Wwdbcomb, wwdblook, Db, Wwquery, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmHitraStoritev = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    edStoritev: TEdit;
    Label1: TLabel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    edOpis: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    edPopust: TEdit;
    Label4: TLabel;
    edCena: TEdit;
    edCena2: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    cbValute: TDBLookupComboBox;
    Label10: TLabel;
    OblikaStor: TComboBox;
    Label11: TLabel;
    edKolicina: TEdit;
    Label12: TLabel;
    Label13: TLabel;
    edPlacnikID: TEdit;
    edPlacnik: TEdit;
    sqlCeniki: TFDQuery;
    sqlCenikiNAZIV: TStringField;
    sqlCenikiCENIK_ID: TFloatField;
    cbVrstaC: TwwDBLookupCombo;
    cbVrstaStor: TwwDBComboBox;
    Label14: TLabel;
    edObracun: TComboBox;
    cbCenikiTG: TCheckBox;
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
    NacObrStor : Integer;
    procedure PodajCeno;
    procedure OdpriCenike;
    function PozicijaVrste(V:Integer):Integer;
  public
    { Public declarations }
    function IzbiraStoritve(Nova, Kat : integer;
                            var Vrsta:Integer;const Glava:string;
                            var Storitev,Pogodba,Cenik_ai,Valuta,Oblika,Kol:Integer;
                            var Cena, Popust : Double;
                            var NacObrS, Placnik, Obrat : Integer):Boolean;
  end;

var
  frmHitraStoritev: TfrmHitraStoritev;

implementation

uses
  DialogOsnova, AppGlob, DataStor_Cenik, DataDolocila, Global_params, DataSQL, 
  DataRezervacije, UnitListeREC, DataValutaIzbira, UnitPrevod;

{$R *.DFM}

function TfrmHitraStoritev.IzbiraStoritve(Nova, Kat : integer;
                                          var Vrsta:Integer;const Glava:string;
                                          var Storitev,Pogodba,Cenik_ai,Valuta,Oblika,Kol:Integer;
                                          var Cena, Popust : Double;
                                          var NacObrS, Placnik, Obrat : Integer):Boolean;
begin
  {Caption := Glava;}
// Igor 27.11.2013 >>  Ok
  Label3.Visible := (not SkrijAgPopust_prm) OR Glob_ShowAgPopust;
  edPopust.Visible := (not SkrijAgPopust_prm) OR Glob_ShowAgPopust;
  Label4.Visible := (not SkrijAgPopust_prm) OR Glob_ShowAgPopust;
  Label6.Visible := (not SkrijAgPopust_prm) OR Glob_ShowAgPopust;
  edCena2.Visible := (not SkrijAgPopust_prm) OR Glob_ShowAgPopust;
// Igor 27.11.2013 <<

// Igor 24.07.2013 >> ok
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


  if FNova <> 1 then begin  // spreminjanje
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
    TekocaKol := Kol;
    edKolicina.text:=IntToStr(TekocaKol);
    edObracun.ItemIndex := NacObrS;
    TekociPlacnik := Placnik;
    TekociObrat := Obrat;
  end;
// Igor 24.07.2013 <<

  Result := (ShowModal=mrOK) and (Trim(edStoritev.Text)<>'');

  if Result then begin
    Vrsta := FVrsta;
    Storitev := StrToInt(Trim(edStoritev.Text));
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
  end;
end;

procedure TfrmHitraStoritev.PodajCeno;
var
  Oblika : integer;
begin
  OsnCena := CenaStoritveNaDan_Paket(TekocaPogodba,TekociObrat,FVrsta,StrToInt(Trim(edStoritev.Text)),cbValute.KeyValue,
                                     TekociDatum,dmDolocila.tblDolocilaDATUM_KON.AsDateTime,
                                     TekociC_AI, Oblika);
  ZnizCena := OsnCena * (100-TekociPopust) / 100;
//  TekociPopust := 0;
//  edPopust.Text := '0';
  edCena.Text := FormatFloat('###,###,##0.00',OsnCena);
  edCena2.Text := FormatFloat('###,###,##0.00',ZnizCena);

  OblikaStor.Enabled := true;
  if FVrsta = Paketi then begin
    OblikaStor.ItemIndex := Oblika;
    TekocaOblika := OblikaStor.ItemIndex;
    OblikaStor.Enabled := false;
  end;
end;

procedure TfrmHitraStoritev.edStoritevExit(Sender: TObject);
var
  StorStr,Naziv : string;
begin
  if (ActiveControl=btnCancel) OR
     (ActiveControl=cbVrstaC) OR
     (ActiveControl=cbValute) then Exit;

  StorStr := Trim(edStoritev.Text);


  if not IsNumber(StorStr) then begin
    ActiveControl := edStoritev;
    edStoritev.Clear;
    edOpis.Clear;
  end
  else begin
    Naziv := NazivStoritve(FVrsta,StrToInt(StorStr));

    if Naziv='' then begin
      ActiveControl := edStoritev;
      edStoritev.Clear;
      edOpis.Clear;
    end
    else begin
      edOpis.Text := Naziv;

      PodajCeno;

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
  I : integer;
  S,ID : string;
begin
  Result := -1;

  for I:=0 to cbVrstaStor.Items.Count -1  do begin
    S := Copy(cbVrstaStor.Items[I],1, Pos(#9,cbVrstaStor.Items[I])-1 );
    ID := cbVrstaStor.GetComboValue(S);
    if StrToInt(ID) = V then begin
      Result := I;
      Exit;
    end;
  end;
end;

procedure TfrmHitraStoritev.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  {DovoljeneVrsteStoritev : TMnozicaVrstStoritev;}
  TekocaVrsta,Vrsta,Sifra,Cenik_ai,Valuta,TipProstora : Integer;
  Cena : Double;
  Cenik : Integer;
  P_id,Naziv : string;
begin
  if Key=VK_F2 then
    if (ActiveControl = edPlacnikID) then begin
      if ListaZDR_Placnikov(P_id,Naziv) then begin
        TekociPlacnik := StrToInt(P_id);
        edPlacnikID.Text := IntToStr(TekociPlacnik);
        edPlacnik.Text := Naziv;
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


      if IzberiStoritevCenika(TekocaVrsta,Cenik,TekociObrat,cbValute.KeyValue,TipProstora,TekociDatum,false,
                              Vrsta,Sifra,Valuta,Cenik_ai,Cena) then begin

        dmsql.query('select POGODBA_ID,OBRAT_ID from CENIK where CENIK_AI='+IntToStr(Cenik_ai),'DBRECEPC');
        if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('POGODBA_ID').AsInteger <> 0)
                              AND (dmsql.sql.fieldbyname('OBRAT_ID').AsInteger <> 0) then begin
          TekociObrat := dmsql.sql.fieldbyname('OBRAT_ID').AsInteger;
          TekocaPogodba := dmsql.sql.fieldbyname('POGODBA_ID').AsInteger;
        end;

        edStoritev.Text := IntToStr(Sifra);

        FVrsta := Vrsta;
        cbVrstaStor.ItemIndex := PozicijaVrste(FVrsta);

        cbVrstaStorChange(Self);

        edOpis.Text := NazivStoritve(FVrsta,Sifra);
        TekociC_AI := Cenik_ai;

        if cbValute.KeyValue<>Valuta then
          cbValute.KeyValue := Valuta;

        PodajCeno;

        if (FVrsta > Dajatve) AND (OsnCena=0) then
          edCena.ReadOnly := false
        else
          edCena.ReadOnly := true;

        if FVrsta >= Dajatve then
          ActiveControl := edKolicina
        else
          ActiveControl := btnOk;
      end;
    end;
end;

procedure TfrmHitraStoritev.OdpriCenike;
var
  VrstaCenika,cenik : integer;
  Stavek : string;

  function TipGostaSkupinski(sifra:integer) : boolean;
  begin
    Result := false;

    dmsql.Query('SELECT VRSTA_CENIK FROM TIP_GOST WHERE TIP_GOST_ID='+inttostr(sifra),'dbRecepc');

    if not dmsql.Prazno then
      Result := dmSQL.sql.fieldbyname('VRSTA_CENIK').AsInteger = 1;
  end;

  function PredlagajCenik(Kat : integer) : integer;
  begin
    Result := IND_CENIK;

    try
      dmsql.Query('select VRSTA_CENIKA.CENIK_ID, VRSTA_CENIKA.NAZIV '+
                   ' from VRSTA_CENIKA,VRSTA_CENIKA_OBRAT '+
                  ' where VRSTA_CENIKA.VRSTA < 2 '+
                    ' and VRSTA_CENIKA.CENIK_ID = VRSTA_CENIKA_OBRAT.CENIK_ID '+
                    ' and VRSTA_CENIKA_OBRAT.OBRAT_ID = ' + inttostr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger) +
                    ' and decode(VRSTA_CENIKA_OBRAT.KATEGORIJA_ID,0,'+inttostr(Kat)+',VRSTA_CENIKA_OBRAT.KATEGORIJA_ID) = '+inttostr(Kat),'dbRecepc');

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
    Stavek := Stavek + ' and (TIP_GOST_ID = 0 or TIP_GOST_ID = '+inttostr(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger)+') ';

  Stavek := Stavek + ' order by NAZIV ';

  sqlCeniki.Close;
  sqlCeniki.SQL.Text := Stavek;
  sqlCeniki.paramByName('MaxPogCen').AsInteger:=MAX_POG_CENIK;
  sqlCeniki.paramByName('Obrat').AsInteger:=dmDolocila.tblDolocilaOBRAT_ID.AsInteger;
  sqlCeniki.paramByName('DatOd').AsDateTime:=dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
  sqlCeniki.paramByName('DatDo').AsDateTime:=dmDolocila.tblDolocilaDATUM_KON.AsDateTime;
  sqlCeniki.Open;

  if (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger<>0) AND {AND (FVrsta<>Dajatve)}
     (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger<MAX_POG_CENIK) then begin

    dmsql.Query('select CENIK_ID from POGODBA where POGODBA_ID='+inttostr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger),'dbRecepc');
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
    else if (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger>MAX_POG_CENIK) AND (FVrsta=Bivanje) then begin
      sqlCeniki.Locate('CENIK_ID',dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,[]);
      cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
      TekocaPogodba := dmDolocila.tblDolocilaPOGODBA_ID.AsInteger;
    end
    else if (TipGostaSkupinski(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger) AND (FVrsta=Bivanje)) then begin
      sqlCeniki.Locate('CENIK_ID',SKU_CENIK,[]);
      cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
      TekocaPogodba := SKU_CENIK;
    end
    else begin
      sqlCeniki.Locate('CENIK_ID',IND_CENIK,[]);
      cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
      TekocaPogodba := IND_CENIK;
    end;

    if PrikazCenikov_prm then begin
      NazivTipaPrograma(dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger,VrstaCenika);
      if VrstaCenika<>0 then begin
        TekocaPogodba:=VrstaCenika;
        sqlCeniki.Locate('CENIK_ID',VrstaCenika,[]);
        cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
      end;
    end;
  end;

end;


procedure TfrmHitraStoritev.FormActivate(Sender: TObject);
var
  jezik,valuta : integer;
  NacObrac,vrstacenik:integer;
begin
  Screen.Cursor := crDefault;

  if Recepcija_prm = 'BLED_GHT' then begin
    cbCenikiTG.Visible := true;
    cbCenikiTG.Caption := PrevedenTekst('Ceniki tipa gosta: ') + NazivTipaGosta(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
  end
  else begin
    cbCenikiTG.Visible := false;
    cbCenikiTG.Checked := false;
  end;

  OdpriCenike;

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

    cbVrstaStorChange(Self);

    OblikaStor.Enabled := true;
    OblikaStor.ItemIndex := 0;
    TekocaOblika := OblikaStor.ItemIndex;
    edKolicina.text:='1';
    TekocaKol := 1;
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

    cbVrstaStor.ItemIndex := PozicijaVrste(FVrsta);
    cbVrstaStorChange(Self);
    edOpis.Text := NazivStoritve(FVrsta,StrToInt(Trim(edStoritev.Text)));

    OblikaStor.ItemIndex := TekocaOblika;

    edCena.Text := FormatFloat('###,###,##0.00',OsnCena);
    edCena2.Text := FormatFloat('###,###,##0.00',ZnizCena);
    edPopust.Text := FloatToStr(TekociPopust);
  end;
end;

procedure TfrmHitraStoritev.cbCenikiTGClick(Sender: TObject);
begin
  OdpriCenike;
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

procedure TfrmHitraStoritev.edPopustChange(Sender: TObject);
begin
  if ActiveControl = edPopust then
  try
    if Trim(edPopust.Text) = '' then
      TekociPopust := 0
    else
      TekociPopust := StrToFloat(edPopust.Text);
    ZnizCena := OsnCena * (100-TekociPopust) / 100;
    edCena2.Text := FormatFloat('###,###,##0.00',ZnizCena);
  except
  end;
end;

procedure TfrmHitraStoritev.edCena2Change(Sender: TObject);
begin
  if ActiveControl = edCena2 then
  try
    if Trim(edCena2.Text) = '' then
      ZnizCena := 0
    else
      ZnizCena := StrToFloat(edCena2.Text);
    if OsnCena = 0 then
      TekociPopust := 0
    else
      TekociPopust := (OsnCena - ZnizCena) * 100 / OsnCena;
    edPopust.Text := FloatToStr(TekociPopust);
  except
  end;
end;

procedure TfrmHitraStoritev.edPopustExit(Sender: TObject);
begin
  ActiveControl := btnOk;
end;

procedure TfrmHitraStoritev.cbVrstaStorChange(Sender: TObject);
var
 s:string;
begin
//  FVrsta := cbVrstaStor.ItemIndex + 3;

  S := Copy(cbVrstaStor.Items[cbVrstaStor.ItemIndex],1, Pos(#9,cbVrstaStor.Items[cbVrstaStor.ItemIndex])-1 );
  FVrsta := StrToInt(cbVrstaStor.GetComboValue(S));



  edPopust.Enabled := edPopust.Visible AND (FVrsta < Dajatve);
  edCena2.Enabled := edPopust.Visible AND (FVrsta < Dajatve);

  if FVrsta > Dajatve then begin
    Label10.Visible := true;
    OblikaStor.Visible := true;
    Label12.Visible := true;
    edKolicina.Visible := true;
    Label14.Visible := true;
    edObracun.Visible := true;
    OblikaStor.ItemIndex := 0;
  end
  else if FVrsta = Dajatve then begin
    Label10.Visible := false;
    OblikaStor.Visible := false;
    Label12.Visible := true;
    edKolicina.Visible := true;
    Label14.Visible := true;
    edObracun.Visible := true;
  end
  else begin
    Label10.Visible := false;
    OblikaStor.Visible := false;
    Label12.Visible := false;
    edKolicina.Visible := false;
    Label14.Visible := false;
    edObracun.Visible := false;
  end;

  if FNova = 1 then begin
    if FVrsta = Dajatve then
      edObracun.ItemIndex := dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger
    else
      edObracun.ItemIndex := NacObrStor;
  end;


  OblikaStor.Enabled := FVrsta<>Paketi;

  if (FVrsta >= Zdr_stor) AND (FVrsta <= Zdravstvo) then begin
    Label13.Visible := true;
    edPlacnikID.Visible := true;
    edPlacnik.Visible := true;

    if (dmGlaveRezervacij.tblGlaveRezervacijPLACILO_ID.AsInteger = 0) OR
       (FVrsta = Zdravstvo) then
      TekociPlacnik := SifPlacSam_prm
    else
      TekociPlacnik := SifPlacAgen_prm;
    edPlacnikID.Text := IntToStr(TekociPlacnik);
    edPlacnik.Text := NazivZDR_Placnikov(edPlacnikID.Text);
  end
  else begin
    Label13.Visible := false;
    edPlacnikID.Visible := false;
    edPlacnik.Visible := false;
    TekociPlacnik := 0;
  end;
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
{  if OblikaStor.ItemIndex=0 then         //kolièina se prikaže vedno, tudi pri trajajoèih
    edKolicina.Enabled := true
  else
    edKolicina.Enabled := false;}
end;

procedure TfrmHitraStoritev.edKolicinaExit(Sender: TObject);
var koliko,err:integer;
begin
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
begin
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
  try
    TekociPlacnik := StrToInt(edPlacnikID.Text);
    Naz := NazivZDR_Placnikov(edPlacnikID.Text);
    if Naz = '' then
      ActiveControl := edPlacnikID
    else
      edPlacnik.Text := Naz;
  except
    ActiveControl := edPlacnikID;
  end;
end;

procedure TfrmHitraStoritev.edCenaChange(Sender: TObject);
begin
  if not edCena.ReadOnly then
    try
      OsnCena := StrToFloat(edCena.Text);
      ZnizCena := OsnCena * (100-TekociPopust) / 100;
      edCena2.Text := FormatFloat('###,###,##0.00',ZnizCena);
    except
    end;
end;


procedure TfrmHitraStoritev.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if (frmHitraStoritev.ModalResult=mrOK) AND (Trim(edStoritev.Text)='') then begin
    ActiveControl := edStoritev;
    CanClose := false;
    Exit;
  end;

  if (frmHitraStoritev.ModalResult=mrOK) AND (TekocaKol<=0) then begin
    ActiveControl := edKolicina;
    CanClose := false;
    Exit;
  end;

  sqlCeniki.Close;
end;

end.
