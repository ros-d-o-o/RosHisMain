unit DialogSobe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, mxgrid,
  mxpivsrc;

type
  TdlgSobe = class(TdlgOsnova)
    Panel1: TPanel;
    ScrollBox1: TScrollBox;
    mreza: TStringGrid;
    oknosobe: TEdit;
    Label1: TLabel;
    procedure mrezaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
    procedure mrezaDrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure mrezaDblClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure mrezaKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgSobe: TdlgSobe;

implementation

uses DataSobe, Globals, DialogPrijave, UnitListeREC;


{$R *.DFM}

procedure TdlgSobe.mrezaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var soba,err:integer;
    st_gosta,PrijavaId:integer;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  if Key=VK_RETURN then begin
    Key:=0;
    val(mreza.Cells[mreza.col,mreza.row],soba,err);
    if err=0 then begin
      IzbranaSoba:=soba;
      if DlgPrijave.dodajanje then
         mreza.objects[mreza.Col,mreza.Row]:=TObject(Integer(1));
      activecontrol:=mreza;
    end;
  end;
  if Key=VK_F2 then begin
    Key:=0;
    val(mreza.Cells[mreza.col,mreza.row],soba,err);
    if err=0 then begin
      IzbranaSoba:=soba;
      ListaGostovSobe(Tekociobrat,soba,st_gosta,naziv,naslov,kraj,rojen,opomba,PrijavaId);
      activecontrol:=mreza;
    end;
  end;
  if key=VK_BACK then begin
    key:=0;
    oknosobe.text:=copy(oknosobe.text,1,length(oknosobe.text)-1);
  end;
  if key=VK_DELETE then begin
    key:=0;
    oknosobe.text:='';
  end;
  inherited;
end;

procedure TdlgSobe.FormActivate(Sender: TObject);
var nadstropje,xkoor,ykoor,xmax:integer;
begin
  inherited;
  DmSobe.sqlSobe.ParamByName('Obrat').asinteger:=TekociObrat;
  dmSobe.sqlsobe.open;
  xkoor:=0;ykoor:=0;xmax:=1;
  while not(dmSobe.sqlSobe.EOF) do begin
    Nadstropje:=dmSobe.sqlSobeNADSTROPJE.asinteger;
    mreza.cells[xkoor,ykoor]:='N: '+inttostr(nadstropje);
    while (nadstropje=dmSobe.sqlSobeNadstropje.asinteger)and(not(dmSobe.sqlsobe.EOF)) do begin
      xkoor:=xkoor+1;
      if xkoor mod 15 = 0 then begin ykoor:=ykoor+1;xkoor:=1;xmax:=14;end;
      mreza.cells[xkoor,ykoor]:=dmSobe.sqlSobePROSTOR_ID.asstring;
      mreza.objects[xkoor,ykoor]:=TObject(Integer(dmSobe.sqlSobeSTATUS_PROSTOR.AsInteger));
      dmSobe.sqlSobe.next;
    end;
    if xkoor>xmax then xmax:=xkoor;
    ykoor:=ykoor+1;
    xkoor:=0;
  end;
  xmax:=xmax+1;
  mreza.colcount:=xmax;
  mreza.rowcount:=ykoor;
  dmSobe.sqlsobe.close;
  activecontrol:=mreza;
end;

procedure TdlgSobe.mrezaDrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);

  procedure DrawCellText;
  var
    S: string;
  begin
    S := (Sender as TStringGrid).Cells[Col, Row];
    with Sender as TStringGrid do
      begin
        Canvas.Font.Color := clBlack;
        Canvas.Font.Style := [fsBold];
        ExtTextOut(Canvas.Handle, Rect.Left + 4, Rect.Top + 8, ETO_CLIPPED or
          ETO_OPAQUE, @Rect, PChar(S), Length(S), nil);
      end;
  end;

var
  Barva : TColor;
  statussobe:integer;
begin
  if Col>0 then
    begin
      statussobe:=Integer((Sender as TStringGrid).Objects[Col,Row]);
      if statussobe=0 then
        if (Sender as TStringGrid).Cells[Col, Row]='' then Barva := clSilver
                                                      else Barva := $0000FF00
        else if statussobe=1 then Barva := clRed
        else if statussobe=2 then Barva := clYellow
        else Barva:=$00FFBA11;
      with Sender as TStringGrid do
        with Canvas do
          begin
            Brush.Color := Barva;
            FillRect(Rect);
          end;
      DrawCellText;
      if gdFocused in State then
      with Sender as TStringGrid do
        with Canvas do
        begin
          Brush.Style := bsClear;
          canvas.Pen.Color := clBlack;
          canvas.Pen.Width := 3;
          with Rect do
            canvas.Rectangle(Left+1,Top+1,Right-1,Bottom);
        end;
    end
  else with Sender as TStringGrid do
    with Canvas do begin
      Brush.Color := clWhite;
      FillRect(Rect);
      DrawCellText;
    end;
end;

procedure TdlgSobe.mrezaDblClick(Sender: TObject);
var soba,err:integer;
begin
  inherited;
  val(mreza.Cells[mreza.col,mreza.row],soba,err);
  if err=0 then begin
    IzbranaSoba:=soba;
    if DlgPrijave.dodajanje then
      mreza.objects[mreza.Col,mreza.Row]:=TObject(Integer(1));
    activecontrol:=mreza;
  end;
end;

procedure TdlgSobe.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := True;
end;

procedure TdlgSobe.FormShow(Sender: TObject);
begin
  inherited;
  StatusBar.Panels[0].text:='Obrat: '+TekociNazivObrata;
  StatusBar.Panels[1].text:='Receptor: '+TekociNazivOsebe;
end;

procedure TdlgSobe.FormClose(Sender: TObject; var Action: TCloseAction);
var i,j:integer;
begin
  inherited;
  for i:= 0 to mreza.colcount do
    for j:= 0 to mreza.rowcount do begin
      mreza.cells[i,j]:='';
  end;
end;

procedure TdlgSobe.mrezaKeyPress(Sender: TObject; var Key: Char);
var tip,status,nadstropje,stevilo,i,j : integer;
begin
  inherited;
  if key in ['0'..'9'] then begin
    oknosobe.text:=oknosobe.text+key;
    if SobaObstaja(TekociObrat,strtoint(OknoSobe.text),tip,status,nadstropje) then begin
      for i:= 0 to mreza.colcount do
        for j:= 0 to mreza.rowcount do begin
          if mreza.cells[i,j]=oknosobe.text then begin
                                                   mreza.row:=j;
                                                   mreza.col:=i;
                                                   exit;
                                                 end;
      end;
    end;
  end;
end;

end.
