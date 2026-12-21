unit FormCenikOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, ComCtrls, Grids, DBGrids, Buttons, DB,
  DataCenik, DataStoritveOsnova;

type
  TfrmCenikOsnova = class(TForm)
    grdCenik: TDBGrid;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Panel3: TPanel;
    fldSearch: TEdit;
    cbVrstaStoritve: TComboBox;
    Label1: TLabel;
    lblVrsta: TLabel;
    Label2: TLabel;
    lblObrat: TLabel;
    Label3: TLabel;
    lblDatum: TLabel;
    btnIzbira: TSpeedButton;
    btnSpreminjanje: TSpeedButton;
    btnBrisanje: TSpeedButton;
    lblSort: TLabel;
    btnCarovnik: TBitBtn;
    pnlIzbira: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    btnSestava: TSpeedButton;
    btnKopiranjeBivanja: TSpeedButton;
    btnPripravaCenSestave: TSpeedButton;
    btnPrenos: TSpeedButton;
    btnTermin: TBitBtn;
    procedure fldSearchChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnIzbiraClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure grdCenikDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbVrstaStoritveChange(Sender: TObject);
    procedure lblSortClick(Sender: TObject);
    procedure btnCarovnikClick(Sender: TObject);
    procedure btnSestavaClick(Sender: TObject);
    procedure btnKopiranjeBivanjaClick(Sender: TObject);
    procedure btnPripravaCenSestaveClick(Sender: TObject);
    procedure btnPrenosClick(Sender: TObject);
    procedure btnTerminClick(Sender: TObject);
  private
    { Private declarations }
    FDovoljeneVrsteStoritev : TMnozicaVrstStoritev;
    FIndeksiVrst : array[0..VSE_VRSTE] of Integer;

    procedure SetDovoljeneVrsteStoritev(const SDS:TMnozicaVrstStoritev);
    procedure PoazurirajGumbe;
    procedure CenikDataChange(Sender: TObject; Field: TField);
    procedure PripraviComboVrste;
    procedure NapolniSeznamStoritev;
    procedure PripraviGlavo;
    procedure PripraviGrid;
  protected
    procedure PripraviPrikaz;
  public
    { Public declarations }
    FIzvajamoIzbiro : Boolean;
    procedure Prikaz(const VrsteStoritev:TMnozicaVrstStoritev;DefoltVrsta:Integer);
    function  Izbira(const VrsteStoritev:TMnozicaVrstStoritev;DefoltVrsta:Integer;
                     Valuta : Integer):Boolean;
    procedure CarovnikAll;

    property DovoljeneVrsteStoritev : TMnozicaVrstStoritev
       read FDovoljeneVrsteStoritev write SetDovoljeneVrsteStoritev;
end;

var
  frmCenikOsnova: TfrmCenikOsnova;

implementation

uses DataImena, DataCenikZaIzbiro, DataCeneCenika, FinGlob,
  FormStoritveZaIzbiro, DataStoritve, FormValute, DataValute,
  DataCenikOsnova, FormCeneEnostavneStoritve,
  FormCeneSestave, FormCenikSestava, FormIzbiraCenika, DialogCarovnik,
  DataCeneOsnova, DataSestavaOsnova, FormCenikEnostavnaSestava, DataSestava,
  FormStoritveOsnova, FormIzbiraCenikaZaKopiranje, DataStor_Cenik,
  Global_params, FormCitanjeDatuma, DataSQL, AppGlob, RecpGlob,
  DataCeneSestave, OdjavaGlob, UnitPrevod, DataKronologija;

{$R *.DFM}

procedure TfrmCenikOsnova.PripraviComboVrste;
var
  i : Integer;
begin
  if dmCenik.TekociSort=0 then
    lblSort.Caption := PrevedenTekst('Naziv')
  else
    lblSort.Caption := PrevedenTekst('Šifra');
  for i:=0 to cbVrstaStoritve.Items.Count-1 do
    if FIndeksiVrst[i] = dmCenik.TekocaVrsta then
      begin
        cbVrstaStoritve.ItemIndex := i;
        Exit;
      end;
end;

procedure TfrmCenikOsnova.NapolniSeznamStoritev;
var
  i : Integer;

procedure Dodaj(const Opis:string;Vrsta:Integer);
begin
  with cbVrstaStoritve do
    begin
      Items.Add(Opis);
      FIndeksiVrst[Items.Count-1] := Vrsta;
    end;
end;

begin
  with cbVrstaStoritve do
    begin
      Clear;
      if VSE_VRSTE in FDovoljeneVrsteStoritev then
        Dodaj(PrevedenTekst('Vse vrste'),VSE_VRSTE);
      for i:=1 to dmImena.SteviloVrst do
        if i in FDovoljeneVrsteStoritev then
          Dodaj(dmImena.ImeVrste[i],i);
      if Items.Count=1 then { samo ena }
        Style := csSimple
      else
        Style := csDropDownList;
    end;

  { popravimo kategorijo }
  if not (dmCenik.TekocaVrsta in FDovoljeneVrsteStoritev) then
    if VSE_VRSTE in FDovoljeneVrsteStoritev then
       dmCenik.TekocaVrsta := VSE_VRSTE
     else
       dmCenik.TekocaVrsta := FIndeksiVrst[0];
  PripraviComboVrste;
end;

procedure TfrmCenikOsnova.SetDovoljeneVrsteStoritev(const SDS:TMnozicaVrstStoritev);
begin
  if FDovoljeneVrsteStoritev <> SDS then
    begin
      FDovoljeneVrsteStoritev := SDS;
      NapolniSeznamStoritev;
    end;
end;

procedure TfrmCenikOsnova.cbVrstaStoritveChange(Sender: TObject);
begin
  dmCenik.TekocaVrsta := FIndeksiVrst[cbVrstaStoritve.ItemIndex];
  if cbVrstaStoritve.ItemIndex=0 then
    dmCenik.TekociSort := 0; 
  PripraviPrikaz;
end;

procedure TfrmCenikOsnova.PripraviGlavo;
var
  Ind : Integer;
begin
  {lblVrsta.Caption := frmIzbiraCenika.cbVrsta.Text;
  lblObrat.Caption := frmIzbiraCenika.cbObrat.Text;}

  {if dmCenik.tblCenikPOGODBA_ID.AsInteger <= MAX_POG_CENIK then
    Ind := frmIzbiraCenikaZaKopiranje.cbVrsta.Items.Count - 1
  else
    Ind := IND_CENIK - dmCenik.tblCenikPOGODBA_ID.AsInteger;

  lblVrsta.Caption := frmIzbiraCenikaZaKopiranje.cbVrsta.Items.Strings[Ind];}

  if dmCenik.tblCenikPOGODBA_ID.AsInteger <= MAX_POG_CENIK then
    lblVrsta.Caption := 'Pogodbeni'
  else begin
    dmsql.query('SELECT * FROM VRSTA_CENIKA WHERE CENIK_ID='+IntToStr(dmCenik.tblCenikPOGODBA_ID.AsInteger)+
                                            ' AND REC_ZDR='+IntToStr(Rec_Zdr_prm),'DBRECEPC');
    if (not dmsql.Prazno) AND
       (dmsql.sql.fieldbyname('CENIK_ID').AsInteger = dmCenik.tblCenikPOGODBA_ID.AsInteger) then
      lblVrsta.Caption := dmsql.sql.fieldbyname('NAZIV').AsString;
  end;

  lblObrat.Caption := NazivObrata(dmCenik.tblCenikOBRAT_ID.AsInteger);

  lblDatum.Caption := FormatDateTime('dd.mm.yyyy',dmCenik.TekociDatum);
  if dmCenik.TekociDatumDo = EncodeDate(1899,12,30) then
    lblDatum.Caption := lblDatum.Caption + '     --->'
  else
    lblDatum.Caption := lblDatum.Caption + '  -  '+FormatDateTime('dd.mm.yyyy',dmCenik.TekociDatumDo);
end;

procedure TfrmCenikOsnova.PripraviPrikaz;
begin
  fldSearch.Text := '';
  dmCenik.tblCenik.FieldByName('Naziv vrste').Visible :=
                                       dmCenik.TekocaVrsta = VSE_VRSTE;
  pnlIzbira.Visible := FIzvajamoIzbiro;
  PoazurirajGumbe;
end;

procedure TfrmCenikOsnova.fldSearchChange(Sender: TObject);
begin
  if not dmCenik.Search((Sender as TEdit).Text) then
    (Sender as TEdit).Text := '';
end;

procedure TfrmCenikOsnova.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in ['a'..'z','A'..'Z','0'..'9','ž','è','š','Ž','Š','È',' '] then
    begin
      fldSearch.Text := fldSearch.Text+AnsiUpperCase(Key);
      fldSearch.SelStart := Length(fldSearch.Text)+1;
      if not dmCenik.Search(fldSearch.Text) then
        fldSearch.Text := '';
      Key := #0;
    end
  else if Key = #8 then { del }
    begin
      if fldSearch.Text<>'' then
        begin
          fldSearch.Text := Copy(fldSearch.Text,1,Length(fldSearch.Text)-1);
          if not dmCenik.Search(fldSearch.Text) then
            fldSearch.Text := '';
          Key := #0;
        end;
    end;
end;

procedure TfrmCenikOsnova.btnIzbiraClick(Sender: TObject);
var
  Vrsta, Sifra, i : Integer;
begin
  frmStoritveZaIzbiro.grdStoritve.Options := [dgTitles..dgMultiSelect];
  if frmStoritveZaIzbiro.IzbiraStoritve(DovoljeneVrsteStoritev,
                                        dmCenik.TekocaVrsta,
                                        Vrsta,Sifra) then
    begin

      if frmStoritveZaIzbiro.grdStoritve.SelectedRows.Count > 1 then begin
          with frmStoritveZaIzbiro.grdStoritve, frmStoritveZaIzbiro.grdStoritve.datasource.dataset do
            for i:= 0 to SelectedRows.Count-1 do begin
              GotoBookmark(TBookmark(SelectedRows.items[i]));

              if dmCenik.StoritevZeObstaja(frmStoritveZaIzbiro.grdStoritve.datasource.DataSet['VRSTA_STORITVE'],
                                           frmStoritveZaIzbiro.grdStoritve.datasource.DataSet['STORITEV_ID']) then
                SplosnaNapaka('Izbrana storitev je že podana !')
              else
                dmCenik.DodajStoritev(frmStoritveZaIzbiro.grdStoritve.datasource.DataSet['VRSTA_STORITVE'],
                                      frmStoritveZaIzbiro.grdStoritve.datasource.DataSet['STORITEV_ID'],
                                      Def_VkljucTT_prm);

            end;
      end
      else begin
        if dmCenik.StoritevZeObstaja(Vrsta,Sifra) then
          SplosnaNapaka('Izbrana storitev je že podana !')
        else
          dmCenik.DodajStoritev(Vrsta,Sifra,Def_VkljucTT_prm);
      end;
    end;
  frmStoritveZaIzbiro.grdStoritve.Options := [dgTitles..dgCancelOnExit];
end;

procedure TfrmCenikOsnova.btnPrenosClick(Sender: TObject);
var
  PogodbaOsn,ObratOsn,VrstaOsn:Integer;
  Pogodba,Obrat,TT_vkl:Integer;
  DatumOsn,DatumDoOsn,Datum,DatumDo:TDateTime;
  i : Integer;

  NSifraAI:Integer;
  Povezava:Integer;
  Vrsta, Sifra : Integer;
  Cena : Double;
  Dodano : Boolean;

  function IzbiraStoritveIzCenika : Boolean;
  begin
    with dmCenik do
      begin
        dmCenik.NastaviRange(Pogodba,Obrat,Datum,DatumDo,VrstaOsn);

        frmCenikOsnova.Close;

        if Recepc_Zdrav_prm='Z' then
          Result := frmCenikOsnova.Izbira([7],7,-1)
        else if Recepc_Zdrav_prm='Z2' then
          Result := frmCenikOsnova.Izbira([6,7],VrstaOsn,-1)
        else if Recepc_Zdrav_prm='W2' then
          Result := frmCenikOsnova.Izbira([11,12],VrstaOsn,-1)
        else if Recepc_Zdrav_prm='ZW' then
          Result := frmCenikOsnova.Izbira([6,7,11,12],VrstaOsn,-1)
        else
          Result := frmCenikOsnova.Izbira([0..VSE_VRSTE],VrstaOsn,-1);


        dmCenik.NastaviRange(PogodbaOsn,ObratOsn,DatumOsn,DatumDoOsn,VrstaOsn);
        FIzvajamoIzbiro := False;
        PripraviGlavo;
        PripraviPrikaz;
        PripraviGrid;
        frmCenikOsnova.Show{Modal};

      end;
  end;


begin
  PogodbaOsn := dmCenik.TekocaPogodba;
  ObratOsn := dmCenik.TekociObrat;
  DatumOsn := dmCenik.TekociDatum;
  DatumDoOsn := dmCenik.TekociDatumDo;
  VrstaOsn := dmCenik.TekocaVrsta;

  Pogodba := dmCenik.TekocaPogodba;
  Obrat := dmCenik.TekociObrat;
  {grdCenik.DataSource := nil;}
  Dodano := False;
  if frmIzbiraCenikaZaKopiranje.IzbiraCenika(Pogodba,Obrat,Datum,DatumDo,True,False) then
    begin
      if IzbiraStoritveIzCenika then
      {if IzberiStoritevCenika(3,Pogodba,Obrat,VodilnaValuta_prm,Datum,
                              Vrsta,Sifra,Povezava,Cena) then}
        begin
          with dmCenikOsnova do
            begin
              for i:=0 to dmCenik.ListaZaPrenos.Count-1 do begin
                Povezava := Integer(dmCenik.ListaZaPrenos[i]);

                if not tblCenik.Locate('CENIK_AI',Povezava,[]) then
                  Dodano := False
                else
                  begin
                    Vrsta := tblCenikVRSTA_STORITVE.AsInteger;
                    Sifra := tblCenikSTORITEV_ID.AsInteger;
                    TT_vkl:= tblCenikTT_VKLJUCENA.AsInteger;

                    if dmCenik.StoritevZeObstaja(Vrsta,Sifra) then
                      SplosnaNapaka('Izbrana storitev je že podana !')
                    else
                      begin
                        StopKronologija := true;
                        dmCenik.DodajStoritev(Vrsta,Sifra,TT_vkl);

                        dmKronologija.VpisiKronologijo(tblCenikOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                                     'KOPIRANJE STORITVE CENIKA - CENIK:'+ IntToStr(Pogodba)+
                                                                ' Obrat:'+ IntToStr(Obrat)+
                                                                ' Datum:'+ DateToStr(Datum)+
                                                            ' --> CENIK:'+ IntToStr(tblCenikPOGODBA_ID.AsInteger)+
                                                                ' Datum:'+ DateToStr(tblCenikDAT_VELJ_OD.AsDateTime)+
                                                               ' - STOR:'+ IntToStr(tblCenikVRSTA_STORITVE.AsInteger)+'/'+
                                                                           IntToStr(tblCenikSTORITEV_ID.AsInteger)+' '+
                                                                           tblCenikNAZIV.AsString);

                        dmSestavaOsnova.KopirajSestavo(Povezava,dmCenik.tblCenikCENIK_AI.AsInteger);

                        if Vrsta = 3 then
                          dmCeneCenika.PoazurirajCeneSestavljeneStoritve(dmCenik.CenikAI)
                        else
                          with dmCeneSestave do
                            dmCeneCenika.KopirajVseCene(Povezava,dmCenik.tblCenikCENIK_AI.AsInteger,NoTransform);

                        StopKronologija := false;
                      end;
                  end;
              end;
            end;
          dmCenik.ListaZaPrenos.Free;
        end;
    end;

  {grdCenik.DataSource := dmCenik.dsCenik;}
  dmCenik.tblCenik.Refresh;
end;

procedure TfrmCenikOsnova.btnKopiranjeBivanjaClick(Sender: TObject);
var
  Vrsta, Sifra, TT_vkl : Integer;
  SVrsta, SSifra, SAI : Integer;
begin
  SVrsta := dmCenik.tblCenikVRSTA_STORITVE.AsInteger;
  SSifra := dmCenik.tblCenikSTORITEV_ID.AsInteger;
  SAI    := dmCenik.tblCenikCENIK_AI.AsInteger;
  TT_vkl := dmCenik.tblCenikTT_VKLJUCENA.AsInteger;
  {if not StoritevJeSestavljena(SVrsta) then Exit;}
  if not StoritevJeSestavljenaExt(SVrsta,SSifra) then Exit;
  if frmStoritveZaIzbiro.IzbiraStoritve([SVrsta],SVrsta,Vrsta,Sifra) then
    begin
      if dmCenik.StoritevZeObstaja(Vrsta,Sifra) then
        SplosnaNapaka('Izbrana storitev je že podana !')
      else
        begin
          dmCenik.DodajStoritev(Vrsta,Sifra,TT_vkl);
          StopKronologija := true;
          dmSestavaOsnova.KopirajSestavo(SAI,dmCenik.tblCenikCENIK_AI.AsInteger);
          if Vrsta = 3 then
            dmCeneCenika.PoazurirajCeneSestavljeneStoritve(dmCenik.CenikAI)
          else
            with dmCeneSestave do
              dmCeneCenika.KopirajVseCene(SAI,dmCenik.tblCenikCENIK_AI.AsInteger,NoTransform);
          dmCenik.tblCenik.Refresh;
          StopKronologija := false;
        end;
    end;
end;

procedure TfrmCenikOsnova.PoazurirajGumbe;
var
  Prazno : Boolean;
begin
  btnIzbira.Visible := not FIzvajamoIzbiro;
  btnSpreminjanje.Visible := btnIzbira.Visible;
  btnBrisanje.Visible := btnIzbira.Visible;
  btnSestava.Visible := btnIzbira.Visible;
  btnCarovnik.Visible := btnIzbira.Visible;
  btnPrenos.Visible := btnIzbira.Visible;
  btnPripravaCenSestave.Visible := UpperCase(AppGlob.UporabniskoIme) = 'ROS';
  btnKopiranjeBivanja.Visible := btnIzbira.Visible;
  btnTermin.Visible := btnIzbira.Visible AND (dmCenik.TekocaPogodba < SKU_CENIK);

  if btnIzbira.Visible then
    begin
      Prazno := dmCenik.tblCenik.BOF and dmCenik.tblCenik.EOF;
      btnSpreminjanje.Enabled := not Prazno;
      btnBrisanje.Enabled := not Prazno;
    end;
end;

procedure TfrmCenikOsnova.PripraviGrid;
begin
  with dmCenik.tblCenik do
    begin
      with FieldByName('Naziv obrata') do
        Visible := false;
      with FieldByName('DAT_VELJ_OD') do
        Visible := false;
      with FieldByName('DAT_VELJ_DO') do
        Visible := false;
    end;
end;

procedure TfrmCenikOsnova.CenikDataChange(Sender: TObject; Field: TField);
begin
  PoazurirajGumbe;
end;

function BrisanjeDovoljeno : boolean;

  function StoritevAktivna : boolean;
  begin
    Result := false;
    if StopDelete_prm then begin
      dmSQL.Query('select PREMESTITEV.CENIK_AI '+
                  'from PREMESTITEV '+
                  'where PREMESTITEV.PRIJAVLJEN<>'+#39+'S'+#39+
                   ' and PREMESTITEV.VRSTA_STORITVE=3 '+
                   ' and PREMESTITEV.CENIK_AI='+IntToStr(dmCenik.tblCenikCENIK_AI.AsInteger), 'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('CENIK_AI').AsInteger=dmCenik.tblCenikCENIK_AI.AsInteger) then
        Result := true;
    end;
  end;

begin
  Result := true;
  if (dmCenik.tblCenikVRSTA_STORITVE.AsInteger = 3) AND StoritevAktivna then begin
    Result := false;
    if Prevedi_prm then
      SplosnaNapaka('Usluga je veè aktivna!  BRISANJE NIJE DOZVOLJENO!')
    else
      SplosnaNapaka('Storitev je že aktivna!  BRISANJE NI DOVOLJENO!');
  end;
end;

procedure TfrmCenikOsnova.btnBrisanjeClick(Sender: TObject);
begin
  if (not btnBrisanje.Enabled) OR (not BrisanjeDovoljeno) then Exit;

  SplosnoBrisanje(dmCenik.tblCenik,'Brišem izbrano storitev iz cenika ?');
end;

procedure TfrmCenikOsnova.Prikaz(const VrsteStoritev:TMnozicaVrstStoritev;
                                 DefoltVrsta:Integer);
begin
  FIzvajamoIzbiro := False;
  dmCenik.TekocaVrsta := DefoltVrsta;
  dmCenik.TekocaValuta := -1;
  DovoljeneVrsteStoritev := VrsteStoritev;
  PripraviGlavo;
  PripraviPrikaz;
  PripraviGrid;
  Show{Modal};
end;

function  TfrmCenikOsnova.Izbira(const VrsteStoritev:TMnozicaVrstStoritev;DefoltVrsta:Integer;
                                 Valuta : Integer):Boolean;
var
  i : integer;
begin
  FIzvajamoIzbiro := True;
  dmCenik.TekocaVrsta := DefoltVrsta;
  dmCenik.TekocaValuta := Valuta;
  DovoljeneVrsteStoritev := VrsteStoritev;
  PripraviGlavo;
  PripraviPrikaz;
  PripraviGrid;

  grdCenik.Options := [dgTitles..dgMultiSelect];

  Result := ShowModal=mrOk;

  if Result then begin
    dmCenik.ListaZaPrenos := TList.Create;

    if grdCenik.SelectedRows.Count > 1 then begin
        with grdCenik, grdCenik.datasource.dataset do
          for i:= 0 to SelectedRows.Count-1 do begin
            GotoBookmark(TBookmark(SelectedRows.items[i]));
            dmCenik.ListaZaPrenos.Add(Pointer(Integer(dmCenik.tblCenikCENIK_AI.AsInteger)));
          end;
    end
    else
      dmCenik.ListaZaPrenos.Add(Pointer(Integer(dmCenik.tblCenikCENIK_AI.AsInteger)));

  end;

  grdCenik.Options := [dgTitles..dgCancelOnExit];
  FIzvajamoIzbiro := false;
end;

procedure TfrmCenikOsnova.FormCreate(Sender: TObject);
begin
  inherited;
  dmCenik.dsCenik.OnDataChange := CenikDataChange;
end;


procedure TfrmCenikOsnova.grdCenikDblClick(Sender: TObject);
begin
  if FIzvajamoIzbiro then
    ModalResult := mrOk
  else
    btnSpreminjanjeClick(Sender);
end;

procedure TfrmCenikOsnova.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      lblSortClick(Sender);
      Key := 0;
      Exit;
    end;
  if Key=VK_ESCAPE then
    begin
      if FIzvajamoIzbiro then
        ModalResult := mrCancel
      else
        Close;
      Key := 0;
    end
  else if Key=VK_INSERT then
    begin
      btnIzbiraClick(Sender);
      Key := 0;
    end
  else if Key=VK_DELETE then
    begin
      btnBrisanjeClick(Sender);
      Key := 0;
    end
  else if Key=VK_RETURN then
    begin
      if FIzvajamoIzbiro then
        ModalResult := mrOk
      else
        btnSpreminjanjeClick(Sender);
      Key := 0;
    end;
end;

procedure TfrmCenikOsnova.lblSortClick(Sender: TObject);
begin
  if cbVrstaStoritve.ItemIndex<>0 then;
    begin
      dmCenik.TekociSort := 1-dmCenik.TekociSort;
      PripraviPrikaz;
    end;
end;

procedure TfrmCenikOsnova.btnCarovnikClick(Sender: TObject);
var
  Ohrani:Boolean;
  Valuta:Integer;
  Razlika:Double;
  Vrsta,Storitev:Integer;
  Dat : TDateTime;
begin
  if frmStoritveZaIzbiro.IzbiraStoritve([0..VSE_VRSTE]-[3],VSE_VRSTE,Vrsta,Storitev) then
    begin
      if dlgCarovnik.SpremembaCene(0,Vrsta,Storitev, Razlika,Valuta,Ohrani,Dat) then
        begin
          dmCenik.KorigirajCene(dmCenik.TekocaPogodba,dmCenik.TekociObrat,
                                dmCenik.TekociDatum,
                                Vrsta,Storitev,
                                Valuta,Razlika,Ohrani);
          dmCenik.tblCenik.Refresh;
        end;
    end;
end;

procedure TfrmCenikOsnova.btnSpreminjanjeClick(Sender: TObject);
var
  Seznam : TSeznamCen;
  I : Integer;
  C : Double;
begin
  if not btnSpreminjanje.Enabled then Exit;

  if (dmCeneCenika.DS_SestavaCene_JeOK(dmCenik.tblCenikVRSTA_STORITVE.AsInteger) AND
      StoritevJeSestavljenaExt(dmCenik.tblCenikVRSTA_STORITVE.AsInteger,
                               dmCenik.tblCenikSTORITEV_ID.AsInteger) ) OR
     StoritevJeSestavljena(dmCenik.tblCenik['VRSTA_STORITVE']) then
    begin
      { shranimo seznam dosedanjih cen }
      Seznam := TSeznamCen.Create;
      dmCeneCenika.NapolniSeznamCen(dmCenik.CenikAI,Seznam);

      frmCeneEnostavneStoritve.Prikaz(dmCenik.CenikAI,True);

      { preracunamo morebitne razlike }
      for I:=0 to Seznam.Count-1 do
        with TElSeznamaCen(Seznam[I]) do
          begin
            C := dmCeneCenika.CenaStoritve(dmCenik.CenikAI,Valuta);
            if Abs(Cena-C)>=0.01 then begin
              if StoritevJeSestavljena(dmCenik.tblCenik['VRSTA_STORITVE']) then
                dmSestavaOsnova.PoazurirajCenoBivanja(dmCenik.CenikAI,Valuta,Cena-C)
              else
                dmSestavaOsnova.PoazurirajCenoDS(dmCenik.CenikAI,Valuta,Cena-C);

              dmKronologija.VpisiKronologijo(dmCenik.tblCenikOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                 'VPIS CENE STORITVE CENIKA -  CENIK:'+ IntToStr(dmCenik.tblCenikPOGODBA_ID.AsInteger)+
                                             ' Datum:'+ DateToStr(dmCenik.tblCenikDAT_VELJ_OD.AsDateTime)+
                                            ' - STOR:'+ IntToStr(dmCenik.tblCenikVRSTA_STORITVE.AsInteger)+'/'+
                                                        IntToStr(dmCenik.tblCenikSTORITEV_ID.AsInteger)+' '+
                                                        dmCenik.tblCenikNAZIV.AsString+'  '+
                                                        FormatFloat('###,###,##0.00',C));

            end;
          end;
      if dmCeneCenika.TestCeneOK(2, dmCenik.tblCenikVRSTA_STORITVE.AsInteger,dmCenik.CenikAI) then
        dmCeneCenika.PoazurirajCeneSestavljeneStoritve(dmCenik.CenikAI);
      Seznam.Free;
    end
  else
    begin
      frmCeneEnostavneStoritve.Prikaz(dmCenik.CenikAI,False);
    end;
  dmCenik.tblCenik.Refresh;
end;

procedure TfrmCenikOsnova.btnSestavaClick(Sender: TObject);
begin
  if not btnSestava.Enabled then Exit;
  if StoritevJeSestavljenaExt(dmCenik.tblCenikVRSTA_STORITVE.AsInteger,
                              dmCenik.tblCenikSTORITEV_ID.AsInteger) then
    begin
// 27.10.2011 - sestava in cene tudi za dodatne stor
      if dmCeneCenika.DS_SestavaCene_JeOK(dmCenik.tblCenikVRSTA_STORITVE.AsInteger) OR
         StoritevJeSestavljena(dmCenik.tblCenikVRSTA_STORITVE.AsInteger) then
        begin
          if dmCeneCenika.TestCeneOK(1, dmCenik.tblCenikVRSTA_STORITVE.AsInteger,dmCenik.CenikAI) then
            frmCenikSestava.Prikaz;

          if dmCeneCenika.TestCeneOK(2, dmCenik.tblCenikVRSTA_STORITVE.AsInteger,dmCenik.CenikAI) then
            dmCeneCenika.PoazurirajCeneSestavljeneStoritve(dmCenik.CenikAI);
        end
      else
        frmCenikEnostavnaSestava.Prikaz;
    end
  else
    begin
      frmCeneEnostavneStoritve.Prikaz(dmCenik.CenikAI,False);
    end;
  dmCenik.tblCenik.Refresh;
end;

procedure TfrmCenikOsnova.btnPripravaCenSestaveClick(Sender: TObject);
begin
  if Application.MessageBox(PChar(PrevedenTekst('Postavitev prostorov v sestavo bivanj?')),
                            PChar(PrevedenTekst('Pozor')),
                            MB_YESNO+MB_ICONQUESTION)= IDYES then begin
    dmCenik.tblCenik.First;
    while not dmCenik.tblCenik.EOF do begin
      if dmCenik.tblCenikVRSTA_STORITVE.AsInteger = 3 then
        try
          dmSestava.DodajStoritev(1, dmCenik.tblCenikSTORITEV_ID.AsInteger);
        except
        end;
      dmCenik.tblCenik.Next;
    end;
  end;
end;

procedure TfrmCenikOsnova.btnTerminClick(Sender: TObject);
var
  Dat : TDateTime;
  OK : boolean;
begin
  if frmCitanjeDatuma.PrecitajDatum(Dat) then begin
    dmCenik.TekociDatumDo := Dat;

    dmsql.query('select distinct DAT_VELJ_OD, DAT_VELJ_DO '+
                  'from CENIK '+
                ' where POGODBA_ID = '+IntToStr(dmCenik.TekocaPogodba)+
                  ' and OBRAT_ID = '+IntToStr(dmCenik.TekociObrat)+
                  ' and DAT_VELJ_OD <> '+FormatSQLDate(dmCenik.TekociDatum)+
                  ' and DAT_VELJ_OD <= '+FormatSQLDate(dmCenik.TekociDatumDo)+
                  ' and DAT_VELJ_DO >= '+FormatSQLDate(dmCenik.TekociDatum), 'dbRecepc');
    if (not dmsql.Prazno) then
      OK := MessageDlg(PrevedenTekst('Cenik se prekriva z že obstojeèim ! NADALJUJEM ? '), mtConfirmation, [mbYes, mbNo], 0) = mrYes
    else
      OK := true;

    if OK then begin

      dmsql.Exec('update CENIK set DAT_VELJ_DO='+FormatSQLDate(dmCenik.TekociDatumDo)+
                 ' where POGODBA_ID='+IntToStr(dmCenik.TekocaPogodba)+
                 ' and OBRAT_ID='+IntToStr(dmCenik.TekociObrat)+
                 ' and DAT_VELJ_OD='+FormatSQLDate(dmCenik.TekociDatum), 'dbRecepc');

      dmKronologija.VpisiKronologijo(dmCenik.TekociObrat,AppGlob.Uporabnik,Now,
               'SPREMEMBA DATUMA CENIKA - CENIK:'+ IntToStr(dmCenik.TekocaPogodba)+
                                        ' Obrat:'+ IntToStr(dmCenik.TekociObrat)+
                                        ' Datum:'+ DateToStr(dmCenik.TekociDatum)+
                                             ' - '+DateToStr(dmCenik.TekociDatumDo));



      lblDatum.Caption := FormatDateTime('dd.mm.yyyy',dmCenik.TekociDatum);
      if dmCenik.TekociDatumDo = EncodeDate(1899,12,30) then
        lblDatum.Caption := lblDatum.Caption + '     --->'
      else
        lblDatum.Caption := lblDatum.Caption + '  -  '+FormatDateTime('dd.mm.yyyy',dmCenik.TekociDatumDo);

      dmCenik.tblCenik.Refresh;
    end;
  end;
end;

procedure TfrmCenikOsnova.CarovnikAll;
var
  Ohrani:Boolean;
  Valuta:Integer;
  Razlika:Double;
  Vrsta,Storitev:Integer;
  DatumOd : TDateTime;
begin
  if frmStoritveZaIzbiro.IzbiraStoritve([0..VSE_VRSTE]-[3],VSE_VRSTE,Vrsta,Storitev) then begin
    if dlgCarovnik.SpremembaCene(1,Vrsta,Storitev, Razlika,Valuta,Ohrani,DatumOd) then begin

      if Application.MessageBox(PChar(PrevedenTekst('Potrdi spremembo cene storitve po vseh aktualnih cenikih')),
                                PChar(PrevedenTekst('Pozor')),
                                MB_YESNO+MB_ICONQUESTION)= IDYES then begin


        dmSQL.Query('select distinct CENIK.OBRAT_ID, CENIK.POGODBA_ID, CENIK.DAT_VELJ_OD as DATUM '+
                    '  from CENIK, '+
                      '    (select OBRAT_ID, POGODBA_ID, MAX(DAT_VELJ_OD) DATUM '+
                      '     from CENIK '+
                      '     where POGODBA_ID >= '+IntToStr(SKU_CENIK)+
                      '       and DAT_VELJ_OD <= '+FormatSQLDate(DatumOd)+
                      '     group by OBRAT_ID, POGODBA_ID) C '+
                   ' where CENIK.OBRAT_ID = C.OBRAT_ID '+
                     ' and CENIK.POGODBA_ID = C.POGODBA_ID '+
                     ' and CENIK.DAT_VELJ_OD >= C.DATUM '+
                   ' union all '+
                   ' select distinct CENIK.OBRAT_ID, CENIK.POGODBA_ID, CENIK.DAT_VELJ_OD as DATUM '+
                   '   from CENIK '+
                   '  where CENIK.DAT_VELJ_DO > '+FormatSQLDate(DatumOd)+
                   ' order by OBRAT_ID, POGODBA_ID desc, DATUM', 'dbRecepc');

        while not dmSQL.SQL.Eof do begin

          dmCenik.KorigirajCene(dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger,
                                dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger,
                                dmSQL.SQL.FieldByName('DATUM').AsDateTime,
                                Vrsta,Storitev,
                                Valuta,Razlika,Ohrani);

          dmSQL.SQL.Next;
        end;

        SplosnoSporocilo('Postopek je zkljuèen');
      end;
    end;
  end;
end;

end.
