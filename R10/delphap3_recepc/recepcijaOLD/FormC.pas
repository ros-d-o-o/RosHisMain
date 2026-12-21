unit FormC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, MipsComp, StdCtrls, Buttons, ExtCtrls;

type
  TfrmC = class(TForm)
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
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure GridSelectCell(Sender: TObject; Col, Row: Longint;
      var CanSelect: Boolean);
    procedure FormShow(Sender: TObject);
    procedure GridExit(Sender: TObject);
    procedure GridEnter(Sender: TObject);
    procedure fldSearchChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    FStoritve : array[0..300] of Integer;
    FPrazna   : Boolean;
    procedure DodajanjeValute(Valuta:Integer);
    procedure Changed(Col,Row:Integer;var CanSelect:Boolean);
    procedure NapolniVrstico(Cenik:Integer;ARow:Integer;Vrsta,Sifra:Integer);
    function  Search(const SearchStr:string):Boolean;
  public
    { Public declarations }
    function NapolniGrid:Boolean;
  end;

var
  frmC: TfrmC;
function PopraviStevilo(Stevilo:string):string;

implementation

uses DataCeneOsnova, DataCenik, FormValute, DataValute, FinGlob,
  DataStoritveOsnova, DataImena, DataCeneCenika, FormStoritveZaIzbiro,
  DataStoritve, FormSESC, DataCenikOsnova;

{$R *.DFM}
var
  Tracking : Boolean;
  TrackCol : Integer;
  TrackRow : Integer;

procedure TfrmC.NapolniVrstico(Cenik:Integer;ARow:Integer;Vrsta,Sifra:Integer);
var
  Cena : Double;
  j : Integer;
begin
  FStoritve[ARow-1]  := dmStoritveOsnova.GetAIStoritve(Vrsta,Sifra);
  Grid.Cells[0,ARow] := dmImena.ImeVrste[Vrsta];
  Grid.Cells[1,ARow] := dmStoritveOsnova.ImeStoritve(Vrsta,Sifra);
  for j:=0 to dmCenik.SteviloValut-1 do
    begin
      Cena := dmCeneCenika.CenaStoritve(Cenik,dmCenik.Valute[j]);
      Grid.Cells[j+2,ARow] := FormatFloat('######0.00',Cena);
    end;

end;

function TfrmC.NapolniGrid:Boolean;
var
  i,j,Vseh : Integer;
begin
  dmCenik.tblCenik.DisableControls;

  Vseh := 0;
  dmCenik.tblCenik.First;
  while not dmCenik.tblCenik.EOF do
    begin
      Inc(Vseh);
      dmCenik.tblCenik.Next;
    end;
  FPrazna := Vseh = 0;
  if not FPrazna then
    begin
      Grid.RowCount := Vseh+1;
      dmCenik.tblCenik.First;
      Grid.ColCount := dmCenik.SteviloValut+2;
      for i:=0 to Vseh-1 do
        begin
          NapolniVrstico(dmCenik.CenikAI,i+1,
                         dmCenik.tblCenik['VRSTA_STORITVE'],
                         dmCenik.tblCenik['STORITEV_AI']);
          dmCenik.tblCenik.Next;
        end;
    end
  else  { prazen grid }
    begin
      Grid.RowCount := 2;
      Grid.ColCount := 2;
      for i:=0 to Grid.ColCount-1 do
        Grid.Cells[i,1] := '';
    end;
  Grid.Cells[0,0] := 'Vrsta';
  Grid.Cells[1,0] := 'Storitev';
  for i:=0 to dmCenik.SteviloValut-1 do
    Grid.Cells[i+2,0] := dmValute.ImeValute(dmCenik.Valute[i]);
  Grid.FixedCols  := 0;
  Grid.FixedRows  := 1;
  Grid.ColWidths[1] := 220;
  dmCenik.tblCenik.EnableControls;
  Result := True;
end;

procedure TfrmC.btnNovaClick(Sender: TObject);
var
  i,Valuta : Integer;
begin
  if not FPrazna and frmValute.Izbira(Valuta) then
    begin
      if dmCenik.ValutaObstaja(Valuta) then
        begin
          SplosnaNapaka('Ta valuta je že definirana');
          Exit;
        end;
      DodajanjeValute(Valuta);
    end;
end;

procedure TfrmC.DodajanjeValute(Valuta:Integer);
{ doda novo valuto na konec seznama }
var
  ACol,i : Integer;
begin
  dmCenik.DodajValuto(Valuta);
  Grid.ColCount := Grid.ColCount+1;
  ACol := Grid.ColCount-1;
  for i:=1 to Grid.RowCount-1 do
    Grid.Cells[ACol,i] := FormatFloat('#,###,##0.00',0);
  Grid.Cells[ACol,0] := dmValute.ImeValute(Valuta);
end;


procedure TfrmC.GridGetAlignment(Sender: TObject; Col, Row: Longint;
  State: TGridDrawState; var Alignment: TAlignment);
begin
  if Row=0 then
    ALignment := taCenter
  else if Col>1 then
    Alignment := taRightJustify
  else
    Alignment := taLeftJustify;
end;

procedure TfrmC.btnBrisanjeValuteClick(Sender: TObject);
var
  Acol,i : Integer;
  Tekst  : string;
  Valuta : Integer;
begin
  ACol := Grid.Col;
  if FPrazna or (ACol<=1) or (Grid.Row<1) then
    Exit;
  Tekst := 'Brisem valuto '+Grid.Cells[ACol,0]+' ?';
  if Application.MessageBox(PChar(Tekst), 'Brisanje',
                            MB_ICONINFORMATION+MB_YESNO) <> IDYES then
    Exit;
  Valuta := dmCenik.Valute[ACol-2];
  dmCenik.BrisiValuto(Valuta);
  for i:=ACol to Grid.ColCount-2 do
    Grid.Cols[i]  := Grid.Cols[i+1];
  Grid.ColCount := Grid.ColCount-1;
end;

procedure TfrmC.btnBrisanjeClick(Sender: TObject);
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
  if dmStoritveOsnova.FindAI(FStoritve[ARow-1]) then
    with dmStoritveOsnova do
      dmCenik.BrisiStoritev(tblStoritve['VRSTA_STORITVE'],tblStoritve['STORITEV_ID']);

  if Grid.RowCount = 2 then { brisali smo zadnjo vrstico }
    begin
      FPrazna := True;
      for i:=0 to Grid.ColCount-1 do
        Grid.Cells[i,1] := '';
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
end;

procedure TfrmC.btnIzbiraClick(Sender: TObject);
var
  Vrsta,Sifra:Integer;
  ARow,i : Integer;
  Ime : string;
begin
  if frmStoritveZaIzbiro.IzbiraStoritve([0..VSE_VRSTE],Vrsta,Sifra) then
  with dmStoritveOsnova do
    if dmCenik.StoritevZeObstaja(Vrsta,Sifra) then
      begin
        SplosnaNapaka('Ta storitev je že definirana !');
      end
    else begin
      dmCenik.DodajStoritev(Vrsta,Sifra);
      ARow := 1;
      if FPrazna then { dodajanje v prazno tabelo }
        begin
          { nic }
        end
      else
        begin
          { poiscemo mesto v tabeli }
          Ime := AnsiUpperCase(dmStoritveOsnova.ImeStoritve(Vrsta,Sifra));
          ARow := 1;
          while (Arow<=(Grid.RowCount-1)) and (Ime>AnsiUppercase(Grid.Cells[1,Arow])) do
            Inc(ARow);
          Grid.RowCount := Grid.RowCount+1; { povecamo velikost tabele }
        end;

      for i:=Grid.RowCount-1 downto ARow+1 do
        begin
          Grid.Rows[i] := Grid.Rows[i-1];
          FStoritve[i-1] := FStoritve[i-2];
        end;
      NapolniVrstico(dmCenik.CenikAI,ARow,Vrsta,Sifra);
      Grid.Row := ARow;
    end;
end;

procedure TfrmC.btnSpreminjanjeClick(Sender: TObject);
var
  Vrsta,Sifra : Integer;
  j : Integer;
  Cena : Double;
begin
  if Grid.Row>0 then
    begin
      if dmStoritveOsnova.FindAI(FStoritve[Grid.Row-1]) then
        if StoritevJeSestavljena(dmStoritveOsnova.tblStoritve['VRSTA_STORITVE']) then
          with dmStoritveOsnova do
            begin
              if dmCenik.Sinhroniziraj(tblStoritve['VRSTA_STORITVE'],tblStoritve['STORITEV_ID']) then
                if frmSESC.NapolniGrid then
                  begin
                    frmSESC.ShowModal;
                    { poazuriramo tekoco vrstico }
                    for j:=0 to dmCenik.SteviloValut-1 do
                      begin
                        Cena := dmCeneCenika.CenaStoritve(dmCenik.CenikAI,dmCenik.Valute[j]);
                        Grid.Cells[j+2,Grid.Row] := FormatFloat('######0.00',Cena);
                      end;
                  end;
            end;
    end;
end;

function PopraviStevilo(Stevilo:string):string;
var
  i:Integer;
begin
  i:=0;
  while i<=Length(Stevilo) do
    if Stevilo[i]='.' then
      System.Delete(Stevilo,i,1)
    else
      Inc(i);
  Result := Stevilo;
end;

procedure TfrmC.Changed(Col,Row:Integer;var CanSelect:Boolean);
var
  Value : Double;
begin
  if TrackCol<=1 then { nic }
    Exit;
  try
    Value := StrToFloat(PopraviStevilo(Grid.Cells[TrackCol,TrackRow]));
    Grid.Cells[TrackCol,TrackRow] := FormatFloat('#,###,##0.00',Value);
    if dmStoritveOsnova.FindAI(FStoritve[TrackRow-1]) then
      with dmStoritveOsnova do
        if dmCenik.StoritevZeObstaja(tblStoritve['VRSTA_STORITVE'],tblStoritve['STORITEV_ID']) then
          dmCeneCenika.PostaviCeno(dmCenikOsnova.CenikAI,dmCenik.Valute[TrackCol-2],Value);
  except
    CanSelect := False;
    MessageBeep(0);
  end;
end;

procedure TfrmC.GridSelectCell(Sender: TObject; Col, Row: Longint;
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
(*
          with dmStoritveOsnova do
            if not dmStoritveOsnova.FindAI(FStoritve[Row-1]) or
               not dmCenik.StoritevZeObstaja(tblStoritve['VRSTA_STORITVE'],tblStoritve['STORITEV_ID']) or
               StoritevJeSestavljena(dmCenikOsnova.tblCenik['VRSTA_STORITVE']) then
              CanSelect := False
            else *)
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

procedure TfrmC.FormShow(Sender: TObject);
begin
  Tracking := True;
  TrackCol := Grid.Col;
  TrackRow := Grid.Row;
  fldSearch.Text := '';
end;

procedure TfrmC.GridExit(Sender: TObject);
var
  CanChange : Boolean;
begin
  Changed(-1,-1,CanChange);
  if not CanChange then
    ActiveControl := Sender as TStringGrid
  else
    Tracking := False;
end;

procedure TfrmC.GridEnter(Sender: TObject);
begin
  Tracking := True;
  TrackCol := Grid.Col;
  TrackRow := Grid.Row;
end;

function TfrmC.Search(const SearchStr:string):Boolean;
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

procedure TfrmC.fldSearchChange(Sender: TObject);
begin
  if fldSearch.Text<>'' then
    Search(fldSearch.Text);
end;

procedure TfrmC.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ActiveControl<>fldSearch then
    begin
      if Key in ['a'..'z','A'..'Z'{,'0'..'9'}] then
        begin
          ActiveControl := fldSearch;
          fldSearch.Text := fldSearch.Text+Key;
          fldSearch.SelStart := Length(fldSearch.Text)+1;
          Key := #0;
        end;
    end;
end;

end.
