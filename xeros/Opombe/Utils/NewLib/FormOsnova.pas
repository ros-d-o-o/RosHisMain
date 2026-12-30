unit FormOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  FormEmpty, StdCtrls, Buttons, ExtCtrls, ComCtrls, TMDataM, Grids, DBGrids, 
  DBCtrls, DB;

type
  TfrmOsnova = class(TfrmEmpty)
    pnlEdit: TPanel;
    btnNew: TSpeedButton;
    btnPrint: TSpeedButton;
    btnHelp: TSpeedButton;
    btnEdit: TSpeedButton;
    btnDelete: TSpeedButton;
    dbn: TDBNavigator;
    pnlSort: TPanel;
    lblImeSorta: TLabel;
    btnIzbiraKljuca: TSpeedButton;
    edSearch: TEdit;
    grd: TDBGrid;
    btnRefresh: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure btnNewClick(Sender: TObject);virtual;
    procedure btnEditClick(Sender: TObject);virtual;
    procedure btnDeleteClick(Sender: TObject);virtual;
    procedure FormDestroy(Sender: TObject);
    procedure edSearchChange(Sender: TObject);
    procedure lblImeSortaClick(Sender: TObject);
    procedure grdDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdKeyPress(Sender: TObject; var Key: Char);
    procedure btnPrintClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
  private
    { Private declarations }
    FIzvajamoIzbiro : Boolean;       { ali zivajamo izbiro }
    FPrikaziModalno : Boolean;       { ali zelimo modalni prikaz }
    FInkrementalnoIskanje : Boolean; { nacin iskanja }
    FIzbraniSearch : Boolean;
    FInDoSearch    : Boolean;

    FBaznoIme : string;  { bazno ime objekta }
    FOldOnDataChange : TDataChangeEvent;
    FDMKreiranDinamicno  : Boolean; { podatkovni modul je bil kreiran dinamicno }
    FKoloneDolocene  : Boolean;     { ali so kolone grida ze dolocene ob inicializaciji }

    procedure DataSourceDataChange(Sender: TObject; Field: TField);
  protected
    FDataModule : TMDataModule;

    { -- metode, ki vplivajo na obliko prikaza na zaslonu }
    procedure PripraviZaslon(TipPrikaza:Integer);virtual;
    { Osnovna metoda, klice spodnji dve. TipPrikaza: 0 - normalni vnos,
      1 - izbira brez moznosti spreminjanja, 2 - izbira s spreminjanjem }
    procedure PoazurirajGumbe;virtual;
    { ob spremembi poazurira statuse gumbov na formi }

    procedure PreveriPovezavoZDM;virtual;
    { Preveri ce je DM definiran. Ce ni, ga skusa definirati. }
    procedure DolociDM;virtual;
    procedure PrekiniPovezavoZDM;virtual;

    procedure SetDataModule(Value:TMDataModule);virtual;
    function GetDataModule:TMDataModule;virtual;

    procedure NastaviSirinoNaXKolon(X:Integer);

    procedure PostaviKoloneGrida;virtual;
    procedure PostaviDimenzije;virtual;
    procedure DoSearch;
  public
    { Public declarations }
    procedure PoazurirajSortnoPanelo;virtual;
    { poazurira vsebimo sortne panele ob spremebi sorta ali prikaza }

    { Public declarations }
    procedure Prikaz;
    { vnos podatkov s formo in dialogom }
    function Izbira:Boolean;
    { izbira podatka - vrne True, ce je izbran OK }
    function IzbiraSSpreminjanjem:Boolean;
    { izbira podatka - vrne True, ce je izbran OK. Omogoca spreminjanje podatkov. }

    function IzbiraT(const Glava,PoljaRezultata,TableName,ConnectionName:string;
                     const Selekti:array of string;var Rezultat:Variant):Boolean;
    function IzbiraSQL(const Glava,PoljaRezultata,ConnectionName:string;
                       const Selekti:array of string;var Rezultat:Variant):Boolean;
    function IzbiraIzDM(const Glava,PoljaRezultata:string;DMO:TMDataModule;
                        var Rezultat:Variant):Boolean;

    property DataModule : TMDataModule read GetDataModule write SetDataModule;
    property IzvajamoIzbiro : Boolean read FIzvajamoIzbiro;
    property PrikaziModalno : Boolean read FPrikaziModalno write FPrikaziModalno;
    property InkrementalnoIskanje : Boolean read FInkrementalnoIskanje
                                           write FInkrementalnoIskanje; { nacin iskanja }
  end;

function IzbiraT(const Glava,PoljaRezultata,TableName,ConnectionName:string;
                 const Selekti:array of string;var Rezultat:Variant):Boolean;
function IzbiraSQL(const Glava,PoljaRezultata,ConnectionName:string;
                   const Selekti:array of string;var Rezultat:Variant):Boolean;

function KreirajFRMO(AOwner:TComponent;const Glava:string;DMO:TMDataModule):TfrmOsnova;

implementation

uses
  AppGlob, DataOsnova, FormIzpisSifrantov, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

{$R *.DFM}

function KreirajFRMO(AOwner:TComponent;const Glava:string;DMO:TMDataModule):TfrmOsnova;
begin
  Result := TfrmOsnova.Create(AOwner);
  Result.Caption := Glava;
  Result.DataModule := DMO;
end;

function IzbiraT(const Glava,PoljaRezultata,TableName,ConnectionName:string;
                 const Selekti:array of string;var Rezultat:Variant):Boolean;
begin
  with TfrmOsnova.Create(Application) do
    begin
      Result := IzbiraT(Glava,PoljaRezultata,TableName,ConnectionName,
                              Selekti,Rezultat);
      Release;
    end;
end;

function IzbiraSQL(const Glava,PoljaRezultata,ConnectionName:string;
                   const Selekti:array of string;var Rezultat:Variant):Boolean;
begin
  with TfrmOsnova.Create(Application) do
    begin
      Result := IzbiraSQL(Glava,PoljaRezultata,ConnectionName,
                          Selekti,Rezultat);
      Release;
    end;
end;

function TfrmOsnova.IzbiraT(const Glava,PoljaRezultata,TableName,ConnectionName:string;
                  const Selekti:array of string;var Rezultat:Variant):Boolean;
var
  Tab : TFDTable;
  Sorti : TStringList;
  DMO : TdmOsnova;
  I : Integer;
begin
  Sorti := TStringList.Create;
  if (High(Selekti)>0) or (Selekti[0]<>'') then
    for I:=Low(Selekti) to High(Selekti) do
      Sorti.Add(Selekti[I]);
  Tab := TFDTable.Create(Application);
  Tab.TableName := TableName;
  Tab.ConnectionName := ConnectionName;
  DMO := KreirajDMO(Tab,Sorti);
  Result := IzbiraIzDM(Glava,PoljaRezultata,DMO,Rezultat);
  DataModule := nil;
  DMO.Free;
  Tab.Free;
  Sorti.Free;
end;

function TfrmOsnova.IzbiraSQL(const Glava,PoljaRezultata,ConnectionName:string;
                  const Selekti:array of string;var Rezultat:Variant):Boolean;
var
  SQL : TFDQuery;
  Sorti : TStringList;
  DMO : TdmOsnova;
  I : Integer;
begin
  Sorti := TStringList.Create;
  if (High(Selekti)>0) or (Selekti[0]<>'') then
    for I:=Low(Selekti) to High(Selekti) do
      Sorti.Add(Selekti[I]);
  SQL := TFDQuery.Create(Application);
  SQL.ConnectionName := ConnectionName;
  SQL.UpdateOptions.RequestLive := True;
  DMO := KreirajDMO(SQL,Sorti);
  Result := IzbiraIzDM(Glava,PoljaRezultata,DMO,Rezultat);
  DataModule := nil;
  DMO.Free;
  SQL.Free;
  Sorti.Free;
end;

function TfrmOsnova.IzbiraIzDM(const Glava,PoljaRezultata:string;DMO:TMDataModule;
                               var Rezultat:Variant):Boolean;
begin
  Caption := Glava;
  DataModule := DMO;
  Result := Izbira;
  if Result then
    Rezultat := DataModule.Tabela.AsDataSet[PoljaRezultata];
end;

procedure TfrmOsnova.NastaviSirinoNaXKolon(X:Integer);
var
  Sirina,I,Vseh : Integer;
begin
  if (X<=0) or (X>grd.Columns.Count) then
    Vseh := grd.Columns.Count
  else
    Vseh := X;
  Sirina := Width-ClientWidth+38;
  for I:=0 to Vseh-1 do
    begin
      Sirina := Sirina+grd.Columns[I].Width;
      if Sirina>Screen.Width then
        begin
          Sirina := Screen.Width;
          Break;
        end;
    end;
  FMinWidth := Sirina;
  if FMaxWidth<FMinWidth then
    FMaxWidth := FMinWidth;
  Width := Sirina;
end;

procedure TfrmOsnova.PostaviDimenzije;
var
  I,MaxWidth : Integer;
begin
  with DataModule as TdmOsnova do
    begin
      btnIzbiraKljuca.Visible := Sorti.Count>1;
      MaxWidth := 0;
      for I:=0 to Sorti.Count-1 do
        begin
          lblImeSorta.Caption := Sorti.Names[I];
          if lblImeSorta.Width>MaxWidth then
            MaxWidth := lblImeSorta.Width;
        end;
      if btnIzbiraKljuca.Visible then
        lblImeSorta.Left := btnIzbiraKljuca.Left+btnIzbiraKljuca.Width+8
      else
        lblImeSorta.Left := btnIzbiraKljuca.Left;
      edSearch.Left := lblImeSorta.Left+MaxWidth+8;
      PostaviKoloneGrida;
      NastaviSirinoNaXKolon(0);
    end;
end;

procedure TfrmOsnova.PripraviZaslon(TipPrikaza:Integer);
{ Osnovna metoda, klice spodnji dve. TipPrikaza: 0 - normalni vnos,
  1 - izbira brez moznosti spreminjanja, 2 - izbira s spreminjanjem }
begin
  FIzvajamoIzbiro := TipPrikaza>0;
  pnlButtons.Visible := FIzvajamoIzbiro;
  btnNew.Visible := TipPrikaza<>1;
  btnEdit.Visible := TipPrikaza<>1;
  btnDelete.Visible := TipPrikaza<>1;
  PoazurirajGumbe;
  PoazurirajSortnoPanelo;
  edSearch.Clear;
  if FInkrementalnoIskanje then
    ActiveControl := edSearch
  else
    ActiveControl := grd;
end;

procedure TfrmOsnova.PoazurirajSortnoPanelo;
begin
  if FDataModule.SteviloSortov>0 then
    begin
      pnlSort.Visible := True;
      btnIzbiraKljuca.Enabled := FDataModule.SteviloSortov>1;
      lblImeSorta.Caption := Translate(FDataModule.ImeTekocegaSorta);
      FInkrementalnoIskanje := FDataModule.Tabela.AsDataSet is TFDQuery;
      edSearch.Enabled := FInkrementalnoIskanje;
      edSearch.Clear;
    end
  else
    begin
      pnlSort.Visible := False;
      btnIzbiraKljuca.Enabled := False;
      lblImeSorta.Caption := '';
    end
end;

procedure TfrmOsnova.PoazurirajGumbe;
var
  Prazna : Boolean;
begin
  Prazna := DataModule.Tabela.AsDataSet.EOF and DataModule.Tabela.AsDataSet.BOF;
  btnEdit.Enabled   := not Prazna and DataModule.LahkoEditiramoTekociZapis(False);
  btnDelete.Enabled := not Prazna and DataModule.LahkoBrisemoTekociZapis(False);
  btnNew.Enabled    := FDataModule.LahkoDodajamoNovZapis(False);  { dodal HB }
//  pnlEdit.Repaint;
end;

procedure TfrmOsnova.DataSourceDataChange(Sender: TObject; Field: TField);
begin
  if Assigned(FOldOnDataChange) then
    FOldOnDataChange(Sender,Field);
  if Field=nil then
    PoazurirajGumbe;
end;

procedure TfrmOsnova.PreveriPovezavoZDM;
{ Preveri ce je DM definiran. Ce ni, ga skusa definirati. }
begin
  if not Assigned(FDataModule) then
    DolociDM;
end;

procedure TfrmOsnova.DolociDM;
var
  Razred   : TComponentClass;
  DM : TDMOsnova;
begin
  { najprej preverimo ali je bil modul kreiran kje drugje }
  DM := PoisciPodatkovniModul('dm'+FBaznoIme) as TdmOsnova;
  if not Assigned(DM) then
    DM := PoisciPodatkovniModul('dm'+FBaznoIme+'Osnova') as TdmOsnova;

  if not Assigned(DM) then { modula nismo nasli - poskusamo ga kreirati }
    begin
      Razred := TComponentClass(GetClass('Tdm'+FBaznoIme));
      if Razred=nil then
        Razred := TComponentClass(GetClass('Tdm'+FBaznoIme+'Osnova'));

      if Razred=nil then
        raise Exception.Create('Za '+Name+' ne najdem razreda za dm'+
                               FBaznoIme+' !')
      else
        begin
          TObject(DM) := Razred.NewInstance;
          try
            DM.Create(Self);
          except
            DM.Free;
            raise Exception.Create('Za '+Name+
                     ' ne morem kreirati povezave na DM !')
          end;
        end;
    end;
  DataModule := DM;
end;

procedure TfrmOsnova.SetDataModule(Value:TMDataModule);
begin
  if FDataModule<>Value then
    begin
      if FDataModule<>nil then { obnovimo OnDataChange }
        begin
          FDataModule.DataSource.OnDataChange := FOldOnDataChange;
          FKoloneDolocene := False;
        end;
      FDataModule := Value;
      if Value<>nil then
        begin
          FOldOnDataChange := FDataModule.DataSource.OnDataChange;
          FDataModule.DataSource.OnDataChange := DataSourceDataChange;
          FDataModule.Tabela.Open;
          dbn.DataSource := FDataModule.DataSource;
          grd.DataSource := FDataModule.DataSource;
          if not FKoloneDolocene then
            PostaviDimenzije;
        end
      else
        FKoloneDolocene := False;
    end;
end;

function TfrmOsnova.GetDataModule:TMDataModule;
begin
  if FDataModule=nil then
    DolociDM;
  Result := FDataModule
end;

procedure TfrmOsnova.PrekiniPovezavoZDM;
begin
  if FDataModule=nil then Exit; { je ze prekinjena }
  FDataModule.DataSource.OnDataChange := FOldOnDataChange;
  dbn.DataSource := nil;
  grd.DataSource := nil;
end;

procedure TfrmOsnova.FormCreate(Sender: TObject);

begin
  FBaznoIme := DolociBaznoIme(Name,'frm','');
  FKoloneDolocene := (grd.Columns.Count>1) or (grd.Columns[0].Field<>nil);
  inherited;
end;

procedure TfrmOsnova.btnNewClick(Sender: TObject);
begin
  if btnNew.Enabled then
    if DataModule.LahkoDodajamoNovZapis(True) then
      DataModule.IzvediOperacijoDialoga(voDodajanje);
end;

procedure TfrmOsnova.btnEditClick(Sender: TObject);
begin
  if btnEdit.Enabled then
    if DataModule.LahkoEditiramoTekociZapis(True) then
      DataModule.IzvediOperacijoDialoga(voSpreminjanje);
end;

procedure TfrmOsnova.btnDeleteClick(Sender: TObject);
begin
  if btnDelete.Enabled then
    if DataModule.LahkoBrisemoTekociZapis(True) then
      if MessageDlg('Brisem tekoci zapis ?', mtConfirmation,
                    [mbYes, mbNo], 0) = mrYes then
        DataModule.Tabela.Delete;
end;

procedure TfrmOsnova.edSearchChange(Sender: TObject);
begin
  if FInkrementalnoIskanje or FInDoSearch then Exit;
  DoSearch;
end;

procedure TfrmOsnova.DoSearch;
var
  Iskani : string;
begin
  FInDoSearch := True;
  Iskani := Trim(edSearch.Text);
  FIzbraniSearch := Iskani<>'';
  if FDataModule<>nil then
    if FInkrementalnoIskanje then
      begin
        DataModule.Search(Iskani);
        ActiveControl := grd;
        edSearch.Clear;
      end
    else if not DataModule.Search(Iskani) then
      edSearch.Clear;
  FInDoSearch := False;
end;

procedure TfrmOsnova.lblImeSortaClick(Sender: TObject);
begin
  DataModule.SpremembaSorta;
  PoazurirajSortnoPanelo;
end;

procedure TfrmOsnova.grdDblClick(Sender: TObject);
begin
  if FdataModule.Tabela.AsDataSet.EOF and FdataModule.Tabela.AsDataSet.BOF then
    if FIzvajamoIzbiro then
      ModalResult := mrCancel
    else
      btnNewClick(Sender)
  else
    if FIzvajamoIzbiro then
      ModalResult := mrOk
    else
      btnEditClick(Sender);
end;

procedure TfrmOsnova.Prikaz;
begin
  PreveriPovezavoZDM;
  PripraviZaslon(0);
  if FPrikaziModalno then
    ShowModal
  else
    Show;
end;

function TfrmOsnova.Izbira:Boolean;
begin
  PreveriPovezavoZDM;
  PripraviZaslon(1);
  Result := ShowModal=mrOk;
end;

function TfrmOsnova.IzbiraSSpreminjanjem:Boolean;
begin
  PreveriPovezavoZDM;
  PripraviZaslon(2);
  Result := ShowModal=mrOk;
end;

procedure TfrmOsnova.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Shift<>[] then
    if (ssCtrl in Shift) and (Key<>VK_RETURN) then Exit;
  if Key=VK_ESCAPE then
    begin
      Key := 0;
      if FIzvajamoIzbiro then
        ModalResult := mrCancel
      else
        Close;
    end
  else if Key=VK_INSERT then
    begin
      Key := 0;
      btnNewClick(Sender);
    end
  else if Key=VK_DELETE then
    begin
      Key := 0;
      btnDeleteClick(Sender);
    end
  else if Key=VK_F2 then  {Dušan 16.12.97}
    begin
      Key := 0;
      lblImeSortaClick(Sender);
    end
  else if ActiveControl=edSearch then
    begin
      if Shift=[] then
        begin
          if (Key=VK_RETURN) and (FIzbraniSearch or (Trim(edSearch.Text)<>'')) then
            begin
              Key := 0;
              DoSearch;
              Exit;
            end
          else if Key=VK_DOWN then
            begin
              Key := 0;
              grd.Datasource.DataSet.Next;
              Exit;
            end
          else if Key=VK_UP then
            begin
              Key := 0;
              grd.Datasource.DataSet.Prior;
              Exit;
            end;
        end;
    end
  else if Key=VK_RETURN then
    begin
      Key := 0;
      if FDataModule.Tabela.AsDataSet.EOF and FDataModule.Tabela.AsDataSet.BOF then
        if FIzvajamoIzbiro then
          ModalResult := mrCancel
        else
          btnNewClick(Sender)
      else
        if FIzvajamoIzbiro then
          ModalResult := mrOk
        else
          btnEditClick(Sender);
    end
  else if FInkrementalnoIskanje and (Shift=[]) and (Key=VK_F3) then
    begin
      ActiveControl := edSearch;
      Key := 0;
      Exit;
    end;
end;

procedure TfrmOsnova.grdKeyPress(Sender: TObject; var Key: Char);
begin
  if pnlSort.Visible then
    begin
      if Key = #8 then { BS }
        begin
          edSearch.Clear;
          Key := #0;
        end
      else if (FDataModule<>nil) and FDataModule.IsValidSearchKey(Key) then
        begin
          edSearch.Text := edSearch.Text+Key;
          Key := #0;
        end;
    end;
end;

procedure TfrmOsnova.btnPrintClick(Sender: TObject);
var
  Izpis : TFrmIzpisSifrantov;
begin
  Izpis := TFrmIzpisSifrantov.Create(Self);
  try
    Izpis.PripravaIzGrida(grd,Caption);
    Visible := False;
    Izpis.Preview;
    Visible := True;
  finally
    Izpis.Release;
  end;
end;

procedure TfrmOsnova.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited FormClose(Sender,Action);
(*
  if Action=caFree then
    begin
      if FDMKreiranDinamicno then
        begin
          FDMKreiranDinamicno := False;
          if FDataModule.Owner = nil then { DM se mora uniciti takoj }
            begin
              FDataModule.Free;
              FDataModule := nil;
            end;
        end;
      if FKreator<>nil then { forma je bila kreirana dinamicno }
        begin
          if FDataModule<>nil then
            PrekiniPovezavoZDM;
          Action := caFree;
          PPointer(FKreator)^ := nil;
        end;
      { else pustimo default nastavljeno vrednost }
    end;
*)
end;

procedure TfrmOsnova.FormResize(Sender: TObject);
begin
  ReallignControlRight(btnPrint);
  ReallignControlRight(btnHelp);
  inherited;
end;

procedure TfrmOsnova.FormDestroy(Sender: TObject);
begin
  if FDataModule<>nil then
    FDataModule.DataSource.OnDataChange := FOldOnDataChange;
  inherited;
end;

procedure TfrmOsnova.PostaviKoloneGrida;
var
  OpisPolj,Polje,NaslovPolja : string;
  I,N : Integer;
  Sez : TStringList;
  Col : TColumn;
begin
  OpisPolj := DataModule.Tabela.SortInfo;
  I:=Pos('#',OpisPolj);
  if I>0 then
    begin
      System.Delete(OpisPolj,1,I+1);
      I:=Pos('#',OpisPolj);
      if I>0 then
        Setlength(OpisPolj,I-1);
    end
  else
    OpisPolj := '';
  if OpisPolj='' then
    grd.Columns.RebuildColumns
  else
    begin
      grd.Columns.Clear;
      Sez := ParseStringItems(OpisPolj,';',0);
      for N:=0 to Sez.Count-1 do
        begin
          Polje := Sez[N];
          I:=Pos(':',Polje);
          if I>0 then
            begin
              NaslovPolja := System.Copy(Polje,I+1,999);
              SetLength(Polje,I-1);
            end
          else
            NaslovPolja := '';
          Col := grd.Columns.Add;
          Col.FieldName := Polje;
          if NaslovPolja<>'' then
            Col.Title.Caption := NaslovPolja;
        end
    end;
end;

procedure TfrmOsnova.btnRefreshClick(Sender: TObject);
begin
  inherited;
  if btnRefresh.Enabled then
    if DataModule.LahkoDodajamoNovZapis(True) then
       DataModule.Tabela.Refresh;
end;

end.
