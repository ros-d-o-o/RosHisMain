unit DialogSobe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, mxgrid, mxpivsrc, 
  Db, Wwquery, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdlgSobe = class(TdlgOsnova)
    Panel1: TPanel;
    ScrollBox1: TScrollBox;
    mreza: TStringGrid;
    oknosobe: TEdit;
    Label1: TLabel;
    sqlsobe: TFDQuery;
    sqlsobeNADSTROPJE: TFloatField;
    sqlsobePROSTOR_ID: TFloatField;
    sqlsobeSTATUS_PROSTOR: TFloatField;
    sqlsobeTIP_PROSTOR_ID: TFloatField;
    cbOdhod: TCheckBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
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
    procedure cbOdhodClick(Sender: TObject);
  private
    { Private declarations }
    MaxCol : Integer;
    procedure PostaviSobe;
  public
    { Public declarations }
  end;

var
  dlgSobe: TdlgSobe;

implementation

uses
  Globals, DialogPrijave, UnitListeREC, Global_params, DataSQL, AppGlob;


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
      ListaGostovVSobi(Tekociobrat,soba,st_gosta,naziv,naslov,kraj,rojen,opomba,PrijavaId);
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

procedure TdlgSobe.PostaviSobe;
var
  nadstropje,xkoor,ykoor,xmax:integer;
begin
  sqlSobe.ParamByName('Obrat').asinteger:=TekociObrat;
  sqlsobe.open;
  xkoor:=0;ykoor:=0;xmax:=1;
  while not(sqlSobe.EOF) do begin
    Nadstropje:=sqlSobeNADSTROPJE.asinteger;
    mreza.cells[xkoor,ykoor]:='N: '+inttostr(nadstropje);
    while (nadstropje=sqlSobeNadstropje.asinteger)and(not(sqlsobe.EOF)) do begin
      xkoor:=xkoor+1;
      if xkoor mod (MaxCol+1) = 0 then begin
        ykoor:=ykoor+1;xkoor:=1;xmax:=MaxCol;
      end;

      mreza.cells[xkoor,ykoor]:=sqlSobePROSTOR_ID.asstring;
      mreza.objects[xkoor,ykoor]:=TObject(Integer(sqlSobeSTATUS_PROSTOR.AsInteger));
      sqlSobe.next;
    end;
    if xkoor>xmax then xmax:=xkoor;
    ykoor:=ykoor+1;
    xkoor:=0;
  end;
  xmax:=xmax+1;
  mreza.colcount:=xmax;
  mreza.rowcount:=ykoor;
  sqlsobe.close;
  activecontrol:=mreza;
end;

procedure TdlgSobe.FormActivate(Sender: TObject);
begin
  inherited;

  PostaviSobe;
end;

procedure TdlgSobe.mrezaDrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
var
  Barva : TColor;
  statussobe:integer;
  odhod : boolean;

  procedure DrawCellText;
  var
    S: string;
  begin
    S := (Sender as TStringGrid).Cells[Col, Row];
    with Sender as TStringGrid do
      begin
        Canvas.Font.Color := clBlack;
        if odhod then
          Canvas.Font.Style := [fsBold,fsUnderline]
        else
          Canvas.Font.Style := [fsBold];
        ExtTextOut(Canvas.Handle, Rect.Left + 4, Rect.Top + 8, ETO_CLIPPED or
          ETO_OPAQUE, @Rect, PChar(S), Length(S), nil);
      end;
  end;

  procedure KontrolaOdhoda;
  begin
    dmSQL.Query('select ZASEDENO from INVERTI ' +
                ' where OBRAT_ID='+IntToStr(TekociObrat) +
                  ' AND PROSTOR_ID='+(Sender as TStringGrid).Cells[Col, Row] +
                  ' AND DATUM='+FormatSQLDate(Date), 'dbRecepc');

    if not dmSQL.Prazno then
      if dmSQL.SQL.FieldByName('ZASEDENO').AsInteger = 0 then
        odhod := true;
  end;

begin
  odhod := false;
  if Col>0 then
    begin
      statussobe:=Integer((Sender as TStringGrid).Objects[Col,Row]);
      if statussobe=0 then
        if (Sender as TStringGrid).Cells[Col, Row]='' then Barva := clSilver
                                                      else Barva := $0000FF00
        else if statussobe=1 then begin
                                  Barva := clRed;
                                  if cbOdhod.Checked then
                                    KontrolaOdhoda;
                                  end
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

procedure TdlgSobe.mrezaKeyPress(Sender: TObject; var Key: Char);
var tip,status,nadstropje,i,j : integer;
    lega : string;
begin
  inherited;
  if key in ['0'..'9'] then begin
    oknosobe.text:=oknosobe.text+key;
    if SobaObstaja(TekociObrat,0,strtoint(OknoSobe.text),tip,status,nadstropje,Lega) then begin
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

procedure TdlgSobe.cbOdhodClick(Sender: TObject);
begin
  inherited;
  PostaviSobe;
end;

procedure TdlgSobe.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := True;
end;

procedure TdlgSobe.FormShow(Sender: TObject);
begin
  inherited;
 (* if Recepcija_prm = 'UNIOR' then begin
    dlgSobe.Height := 600;           { Frm_H_prm }
    dlgSobe.Width := 796;            { Frm_W_prm }
    dlgSobe.Left := 2;               { Frm_L_prm }
    dlgSobe.Top := 0;                { Frm_T_prm }
    mreza.DefaultRowHeight := 26;    { Cel_H_prm }
    mreza.DefaultColWidth := 58;     { Cel_W_prm }
    dlgSobe.MaxCol := 12;            { Cel_Max_prm }
  end
  else begin
    dlgSobe.Height := 422;
    dlgSobe.Width := 794;
    dlgSobe.Left := 2;
    dlgSobe.Top := 96;
    mreza.DefaultRowHeight := 35;
    mreza.DefaultColWidth := 50;
    dlgSobe.MaxCol := 14;
  end;          *)

  dlgSobe.Height := Frm_H_prm;
  dlgSobe.Width := Frm_W_prm;
  dlgSobe.Left := Frm_L_prm;
  dlgSobe.Top := Frm_T_prm;
  mreza.DefaultRowHeight := Cel_H_prm;
  mreza.DefaultColWidth := Cel_W_prm;
  dlgSobe.MaxCol := Cel_Max_prm;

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

end.
