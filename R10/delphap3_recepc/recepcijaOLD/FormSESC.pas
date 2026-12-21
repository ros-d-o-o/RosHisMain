unit FormSESC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, MipsComp, StdCtrls, Buttons, ExtCtrls;

type
  TfrmSESC = class(TForm)
    Panel3: TPanel;
    fldSearch: TEdit;
    Panel1: TPanel;
    btnZapri: TSpeedButton;
    SpeedButton1: TSpeedButton;
    btnIzbira: TSpeedButton;
    btnSpreminjanje: TSpeedButton;
    btnBrisanje: TSpeedButton;
    Panel2: TPanel;
    btnNova: TBitBtn;
    btnBrisanjeValute: TBitBtn;
    btnKopiranjeValute: TBitBtn;
    Grid: TAlignedStringGrid;
    procedure btnNovaClick(Sender: TObject);
    procedure GridGetAlignment(Sender: TObject; Col, Row: Longint;
      State: TGridDrawState; var Alignment: TAlignment);
    procedure btnBrisanjeValuteClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnIzbiraClick(Sender: TObject);
    procedure GridSelectCell(Sender: TObject; Col, Row: Longint;
      var CanSelect: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure fldSearchChange(Sender: TObject);
    procedure GridEnter(Sender: TObject);
    procedure GridExit(Sender: TObject);
  private
    { Private declarations }
    FStoritve : array[0..300] of Integer;
    FPrazna   : Boolean;
    procedure DodajanjeValute(Valuta:Integer);
    procedure Changed(Col,Row:Integer;var CanSelect:Boolean);
    function  Search(const SearchStr:string):Boolean;
  public
    { Public declarations }
    function NapolniGrid:Boolean;
  end;

var
  frmSESC: TfrmSESC;

implementation

uses DataCenik, DataSestava, DataValute, DataStoritveOsnova,
  DataImena, DataCeneSestave, FormValute, FormStoritveZaIzbiro, FinGlob,
  DataStoritve, DataSestavaOsnova, FormC;

{$R *.DFM}

var
  Tracking : Boolean;
  TrackCol : Integer;
  TrackRow : Integer;

function DaNeToStr(x:Integer):string;
begin
  if x<>0 then
    Result := 'D'
  else
    Result := 'N';
end;

function TfrmSESC.NapolniGrid:Boolean;
var
  i,j,Vseh : Integer;
  Vrsta,Sifra,Cenik : Integer;
  Cena : Double;
  Kolicina : Double;
  IzpisDN  : Integer;
begin
  dmSestava.tblSestava.DisableControls;
  Vseh := 0;
  dmSestava.tblSestava.First;
  while not dmSestava.tblSestava.EOF do
    begin
      Inc(Vseh);
      dmSestava.tblSestava.Next;
    end;
  FPrazna := Vseh=0;
  if not FPrazna then
    begin
      Grid.RowCount  := Vseh+1;
      Grid.FixedRows := 1;
      dmSestava.tblSestava.First;
      Grid.ColCount := dmCenik.SteviloValut+4;
      Grid.FixedCols := 2;
      Grid.Cells[0,0] := 'Vrsta';
      Grid.Cells[1,0] := 'Storitev';
      Grid.Cells[2,0] := 'Kolicina';
      Grid.Cells[3,0] := 'Izpis';
      for i:=0 to dmCenik.SteviloValut-1 do
        Grid.Cells[i+4,0] := dmValute.ImeValute(dmCenik.Valute[i]);
      for i:=0 to Vseh-1 do
        begin
          Vrsta := dmSestava.tblSestava['VRSTA_STORITVE'];
          Sifra := dmSestava.tblSestava['STORITEV_AI'];
          Cenik := dmSestava.tblSestava['SES_CENIK_AI'];
          Kolicina := dmSestava.tblSestava['KOLICINA'];
          IzpisDN  := dmSestava.tblSestava['IZPIS_DANE'];
          FStoritve[i] := dmStoritveOsnova.GetAIStoritve(Vrsta,Sifra);
          Grid.Cells[0,i+1] := dmImena.ImeVrste[Vrsta];
          Grid.Cells[1,i+1] := dmStoritveOsnova.ImeStoritve(Vrsta,Sifra);
          Grid.Cells[2,i+1] := FormatFloat('##0.00',Kolicina);
          Grid.Cells[3,i+1] := DaNeToStr(IzpisDN);
          for j:=0 to dmCenik.SteviloValut-1 do
            begin
              Cena := dmCeneSestave.CenaStoritve(Cenik,dmCenik.Valute[j]);
              Grid.Cells[j+4,i+1] := FormatFloat('######0.00',Cena);
            end;
          dmSestava.tblSestava.Next;
        end;
    end
  else
    begin
      Grid.RowCount   := 2;
      Grid.FixedRows  := 1;
      Grid.ColCount   := 4;
      Grid.FixedCols  := 2;
      Grid.Cells[0,0] := 'Vrsta';
      Grid.Cells[1,0] := 'Storitev';
      Grid.Cells[2,0] := 'Kolicina';
      Grid.Cells[3,0] := 'Izpis';
      Grid.Cells[0,1] := '';
      Grid.Cells[1,1] := '';
      Grid.Cells[2,1] := '';
      Grid.Cells[3,1] := '';
    end;
  Grid.ColWidths[1] := 220;
  Grid.ColWidths[3] := 25;
  dmSestava.tblSestava.EnableControls;
  Result := True;
end;

procedure TfrmSESC.btnNovaClick(Sender: TObject);
var
  i,Valuta : Integer;
begin
  if not FPrazna and frmValute.Izbira(Valuta) then
    begin
      if dmCenik.ValutaObstaja(Valuta) then
        begin
          SplosnaNapaka('Ta valuta je ze definirana');
          Exit;
        end;
      dmCenik.DodajValuto(Valuta); { kreiramo valuto v bazi }
      DodajanjeValute(Valuta);
    end;
end;

procedure TfrmSESC.DodajanjeValute(Valuta:Integer);
{ doda novo valuto na konec seznama }
var
  ACol,i : Integer;
begin
  Grid.ColCount := Grid.ColCount+1;
  ACol := Grid.ColCount-1;
  for i:=1 to Grid.RowCount-1 do
    Grid.Cells[ACol,i] := FormatFloat('#,###,##0.00',0);
  Grid.Cells[ACol,0] := dmValute.ImeValute(Valuta);
end;


procedure TfrmSESC.GridGetAlignment(Sender: TObject; Col, Row: Longint;
  State: TGridDrawState; var Alignment: TAlignment);
begin
  if Row=0 then
    ALignment := taCenter
  else if Col>1 then
    Alignment := taRightJustify
  else
    Alignment := taLeftJustify;
end;

procedure TfrmSESC.btnBrisanjeValuteClick(Sender: TObject);
var
  Acol,i : Integer;
  Tekst  : string;
  Valuta : Integer;
begin
  ACol := Grid.Col;
  if (ACol<=3) or (Grid.Row<1) then
    Exit;
  Tekst := 'Brisem valuto '+Grid.Cells[ACol,0]+' ?';
  if Application.MessageBox(PChar(Tekst), 'Brisanje',
                            MB_ICONINFORMATION+MB_YESNO) <> IDYES then
    Exit;
  Valuta := dmCenik.Valute[ACol-4];
  dmCenik.BrisiValuto(Valuta);
  for i:=ACol to Grid.ColCount-2 do
    Grid.Cols[i]  := Grid.Cols[i+1];
  Grid.ColCount := Grid.ColCount-1;
end;

procedure TfrmSESC.btnBrisanjeClick(Sender: TObject);
var
  Tekst : string;
  ARow,i  : Integer;
begin
  ARow := Grid.Row;
  if FPrazna or (ARow<1) then
    Exit;
  Tekst := 'Brisem tekoco storitev ?';
  if Application.MessageBox(PChar(Tekst), 'Brisanje',
                            MB_ICONINFORMATION+MB_YESNO) <> IDYES then
    Exit;
  if not dmStoritveOsnova.FindAI(FStoritve[ARow-1]) then
    with dmStoritveOsnova do
      dmSestava.BrisiStoritev(tblStoritve['VRSTA_STORITVE'],tblStoritve['STORITEV_ID']);
  if Grid.RowCount=2 then { brisemo zadnjo }
    begin
      for i:=0 to Grid.ColCount-1 do
        Grid.Cells[i,1] := '';
      FPrazna := True;
    end
  else
    begin
      for i:=ARow to Grid.RowCount-2 do
        begin
          Grid.Rows[i] := Grid.Rows[i+1];
          FStoritve[i-1] := FStoritve[i];
        end;
      Grid.RowCount := Grid.RowCount-1;
    end;
  dmSestavaOsnova.PoazurirajGlavo(dmSestava.TekociCenikAI);
end;

procedure TfrmSESC.btnIzbiraClick(Sender: TObject);
var
  Vrsta,Sifra:Integer;
  ARow,i : Integer;
begin
  if frmStoritveZaIzbiro.IzbiraStoritve([0..VSE_VRSTE]-[3],Vrsta,Sifra) then
    begin
      dmSestava.DodajStoritev(Vrsta,Sifra);
      { zaenkrat dodamo na konec }
      if not FPrazna then
        begin
          Grid.RowCount := Grid.RowCount+1;
          ARow := Grid.RowCount-1;
        end
      else
        begin
          Fprazna := False;
          ARow := Grid.RowCount-1;
        end;
      for i:=Grid.RowCount-1 downto ARow+1 do
        begin
          Grid.Rows[i] := Grid.Rows[i-1];
          FStoritve[i-1] := FStoritve[i-2];
        end;
      Grid.Cells[0,ARow] := dmImena.ImeVrste[Vrsta];
      Grid.Cells[1,ARow] := dmStoritveOsnova.ImeStoritve(Vrsta,Sifra);
      Grid.Cells[2,ARow] := FormatFloat('##0.00',1);
      Grid.Cells[3,Arow] := DaNeToStr(1);
      for i:=4 to Grid.ColCount-1 do
        Grid.Cells[i,ARow] := FormatFloat('######0.00',0);
      Grid.Row := ARow;
    end;
end;

procedure TfrmSESC.Changed(Col,Row:Integer;var CanSelect:Boolean);
var
  Value : Double;
  Odg,Form   : string;
begin
  if FPrazna or (TrackCol<=1) then { nic }
    begin
      CanSelect := False;
      Exit;
    end;
  if TrackCol=3 then { DA/NE polje }
    begin
      Odg := Grid.Cells[TrackCol,TrackRow];
      if (Odg<>'') and (Odg[1] in ['D','N','d','n']) then
        begin
          if Odg[1] in ['D','d'] then
            Grid.Cells[TrackCol,TrackRow] := 'D'
          else if Odg[1] in ['N','n'] then
            Grid.Cells[TrackCol,TrackRow] := 'N';
          if dmStoritveOsnova.FindAI(FStoritve[TrackRow-1]) then
            with dmStoritveOsnova do
              if dmSestava.StoritevZeObstaja(tblStoritve['VRSTA_STORITVE'],tblStoritve['STORITEV_ID']) then
                dmSestavaOsnova.PostaviIzpis(Odg[1] in ['D','d']);
        end
      else
        begin
          CanSelect := False;
          MessageBeep(0);
        end;
      Exit;
    end;

  try
    Value := StrToFloat(PopraviStevilo(Grid.Cells[TrackCol,TrackRow]));
    if TrackCol=2 then { kolicina }
      Form := '##0.00'
    else
      Form := '#,###,##0.00';
    Grid.Cells[TrackCol,TrackRow] := FormatFloat(Form,Value);
    if dmStoritveOsnova.FindAI(FStoritve[TrackRow-1]) then
      with dmStoritveOsnova do
        if dmSestava.StoritevZeObstaja(tblStoritve['VRSTA_STORITVE'],tblStoritve['STORITEV_ID']) then
          begin
            if TrackCol=2 then { kolicina }
              dmSestavaOsnova.PostaviKolicino(Value)
            else { cena }
              dmCeneSestave.PostaviCeno(dmSestavaOsnova.SESCenikAI,dmCenik.Valute[TrackCol-4],Value);
            dmSestavaOsnova.PoazurirajGlavo(dmSestava.TekociCenikAI);
          end;
  except
    CanSelect := False;
    MessageBeep(0);
  end;
end;

procedure TfrmSESC.GridSelectCell(Sender: TObject; Col, Row: Longint;
  var CanSelect: Boolean);
begin
  if Col<=1 then
    begin
      CanSelect := False;
      Exit;
    end;
  if Tracking then
    begin
      if (Col<>TrackCol) or (Row<>TrackRow) then
        begin
          Changed(Col,Row,CanSelect);
          if CanSelect then
            begin
              TrackCol := Col;
              TrackRow := Row;
            end;
        end
    end
  else
    begin
      Tracking := True;
      TrackCol := Col;
      TrackRow := Row;
    end;
end;

procedure TfrmSESC.FormShow(Sender: TObject);
begin
  Tracking := True;
  TrackCol := Grid.Col;
  TrackRow := Grid.Row;
  fldSearch.Text := '';
end;

procedure TfrmSESC.GridEnter(Sender: TObject);
begin
  Tracking := True;
  TrackCol := Grid.Col;
  TrackRow := Grid.Row;
end;

procedure TfrmSESC.GridExit(Sender: TObject);
var
  CanChange : Boolean;
begin
  Changed(-1,-1,CanChange);
  if not CanChange then
    ActiveControl := Sender as TStringGrid
  else
    Tracking := False;
end;

function TfrmSESC.Search(const SearchStr:string):Boolean;
var
  ARow : Integer;
  Ime  : string;
begin
  { poiscemo mesto v tabeli }
  Ime := AnsiUpperCase(SearchStr);
  ARow := 1;
  { pregledamo do predzadnjega elementa ! Ce ne najde, se ustavi na zadnjem. }
  while (Arow<(Grid.RowCount-1)) and (Ime>AnsiUppercase(Grid.Cells[1,Arow])) do
    Inc(ARow);
  Grid.Row := ARow; { postavimo se na najdeno mesto }
  Result := True;
end;

procedure TfrmSESC.fldSearchChange(Sender: TObject);
begin
  if fldSearch.Text<>'' then
    Search(fldSearch.Text);
end;

procedure TfrmSESC.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ActiveControl<>fldSearch then
    begin
      if Key in ['a'..'z','A'..'Z','0'..'9'] then
        begin
          ActiveControl := fldSearch;
          fldSearch.Text := fldSearch.Text+Key;
          fldSearch.SelStart := Length(fldSearch.Text)+1;
          Key := #0;
        end;
    end;
end;

end.
