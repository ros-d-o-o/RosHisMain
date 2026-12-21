unit FormCenikNovi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Grids, ComCtrls, StdCtrls, Buttons, Mask, ExtCtrls, Db, wwdbedit, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TPodatkiCelice = class
    VrstaStor     : LongInt;
    Stor_ID       : LongInt;
    Cenik_AI      : LongInt;
    Naziv_VS      : string;
    Naziv_Stor    : string;
    Valuta        : string;
    Cena          : Double;
    Dat_od        : TDateTime;
    Dat_do        : TDateTime;
    xZac, xKon, yZac, yKon : LongInt;
    constructor Create(VS,S_ID,C_AI:Integer;N_VS,N_St,Val:string;C:Double;D_Od,D_do:TDateTime;X1,X2,Y1,Y2:Integer);
    procedure   Update(VS,S_ID,C_AI:Integer;N_VS,N_St,Val:string;C:Double;D_Od,D_do:TDateTime;X1,X2,Y1,Y2:Integer);
  end;

  TfrmCenikNovi = class(TForm)
    pnlGlava: TPanel;
    pnlKategorija: TPanel;
    Label1: TLabel;
    cbKategorija: TComboBox;
    Panel12: TPanel;
    Label3: TLabel;
    btnRefresh: TSpeedButton;
    Panel7: TPanel;
    rgSort: TRadioGroup;
    Panel15: TPanel;
    Label2: TLabel;
    Label4: TLabel;
    edDatumOd: TMaskEdit;
    edDatumDo: TMaskEdit;
    Panel2: TPanel;
    Label13: TLabel;
    cbObrat: TComboBox;
    StatusBar: TStatusBar;
    pnlButtons: TPanel;
    BitBtn1: TBitBtn;
    Panel4: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Panel5: TPanel;
    Label10: TLabel;
    edSearch: TEdit;
    btnTiskaj: TBitBtn;
    Panel16: TPanel;
    Panel19: TPanel;
    tabMeseci: TTabControl;
    Panel20: TPanel;
    sbL1: TSpeedButton;
    sbL: TSpeedButton;
    sbR: TSpeedButton;
    sbR1: TSpeedButton;
    Panel17: TPanel;
    sbU1: TSpeedButton;
    sbU: TSpeedButton;
    sbD: TSpeedButton;
    sbD1: TSpeedButton;
    Mreza: TStringGrid;
    sqlOpomnik: TFDQuery;
    sqlOpomnikDATUM: TDateTimeField;
    sqlOpomnikOPIS: TStringField;
    sqlCenik: TFDQuery;
    sqlCenikPOGODBA_ID: TFloatField;
    sqlCenikOBRAT_ID: TFloatField;
    sqlCenikVRSTA_STORITVE: TFloatField;
    sqlCenikSTORITEV_ID: TFloatField;
    sqlCenikNAZIV: TStringField;
    sqlCenikDATUM: TDateTimeField;
    sqlCenikCENA: TFloatField;
    sqlCenikVALUTA_ID: TFloatField;
    sqlCenikDAT_VELJ_OD: TDateTimeField;
    sqlCenikDAT_VELJ_DO: TDateTimeField;
    sqlCenikCENIK_AI: TFloatField;
    Panel1: TPanel;
    rgPrikazi: TRadioGroup;
    Label14: TLabel;
    sqlTermini: TFDQuery;
    sqlTerminiDATUM: TDateTimeField;
    sqlTerminiDAT_VELJ_OD: TDateTimeField;
    sqlTerminiDAT_VELJ_DO: TDateTimeField;
    Panel3: TPanel;
    sqlCenikNAZIV_VS: TStringField;
    sqlCenikOZNAKA: TStringField;
    edCena: TEdit;
    edStoritev: TEdit;
    edValuta: TEdit;
    procedure cbObratChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure MrezaSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure MrezaKeyPress(Sender: TObject; var Key: Char);
    procedure MrezaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edCenaExit(Sender: TObject);
    procedure edCenaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edCenaEnter(Sender: TObject);
  private
    { Private declarations }
    InitFrm : boolean;
    FixRow,FixCol : Integer;
    Datum_Od,Datum_Do : TDateTime;
    CenaOrg : Double;

    HintON:boolean;
    HintEditBox:TRichEdit;
    HintTimer:TTimer;
    HintLabel:TLabel;

    procedure PostaviTabMeseci;
    procedure PovdariTabMeseci(X : integer);
    procedure PobrisiMrezo;
    procedure PostaviMrezo;
    procedure OsveziPlahto(pozor : boolean);
    procedure PostaviPlahto(pozor : boolean);
  public
    { Public declarations }
  end;

var
  frmCenikNovi: TfrmCenikNovi;

implementation

uses
  DataSQL, AppGlob, RecpGlob, Global_params;

{$R *.DFM}

function PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to SeznamObratov.Count-1 do
    if Integer(SeznamObratov.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

procedure TfrmCenikNovi.cbObratChange(Sender: TObject);
begin
  try
    TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);

    StatusBar.Panels[0].text:='Obrat: '+dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');

    Mreza.DefaultColWidth := Mreza.DefaultColWidth;
    if PlahtaOznakaTip_prm > 0 then
      Mreza.ColWidths[0] := 95
    else
      Mreza.ColWidths[0] := 64;
    Mreza.FixedCols := FixCol;
    Mreza.FixedRows := FixRow;
    mreza.row:=FixRow;
    mreza.col:=FixCol;

    PostaviPlahto(true);
  except
  end;
end;

constructor TPodatkiCelice.Create(VS,S_ID,C_AI:Integer;N_VS,N_St,Val:string;C:Double;D_Od,D_do:TDateTime;X1,X2,Y1,Y2:Integer);
begin
  VrstaStor := VS;
  Stor_ID   := S_ID;
  Cenik_AI  := C_AI;
  Naziv_VS  := N_VS;
  Naziv_Stor:= N_st;
  Valuta    := Val;
  Cena      := C;
  Dat_od    := D_od;
  Dat_do    := D_do;
  xZac := X1;
  xKon := X2;
  yZac := Y1;
  yKon := Y2;
end;

procedure TPodatkiCelice.Update(VS,S_ID,C_AI:Integer;N_VS,N_St,Val:string;C:Double;D_Od,D_do:TDateTime;X1,X2,Y1,Y2:Integer);
begin
  if self <> nil then begin
    VrstaStor := VS;
    Stor_ID   := S_ID;
    Cenik_AI  := C_AI;
    Naziv_VS  := N_VS;
    Naziv_Stor:= N_st;
    Valuta    := Val;
    Cena      := C;
    Dat_od    := D_od;
    Dat_do    := D_do;
    xZac := X1;
    xKon := X2;
    yZac := Y1;
    yKon := Y2;
  end
  else
    self:=TPodatkiCelice.Create(VS,S_ID,C_AI,N_VS,N_St,Val,C,D_Od,D_do,X1,X2,Y1,Y2);
end;

procedure TfrmCenikNovi.PostaviTabMeseci;
var
  Year, Month, Day, i : word;
  D1, D2, D : TDateTime;
begin
  DecodeDate(Datum_Od, Year, Month, Day);
  D1 := EncodeDate(Year,Month,1);
  DecodeDate(Datum_Do, Year, Month, Day);
  D2 := EncodeDate(Year,Month,1);

  tabMeseci.Tabs.Clear;
  D := D1;  i := 0;
  repeat
    tabMeseci.Tabs.Add(FormatDateTime('mmmm',D));
//    tabMeseci.Tabs.Add(FormatDateTime('mmm.yy',D));
    D := IncMonth(D, 1);
    Inc(i);
  until D > D2;

  if i < 11 then begin
    Panel19.Width := 574 - ((12-i)*45);
    tabMeseci.Width := 571 - ((12-i)*45);
  end
  else begin
    Panel19.Width := 574;
    tabMeseci.Width := 571;
  end;
end;

procedure TfrmCenikNovi.PovdariTabMeseci(X : integer);
var
  D : TDateTime;
  S : string;
begin
  D := Integer(mreza.Objects[X,0]);
  S := FormatDateTime('mmmm',D);

  tabMeseci.TabIndex := tabMeseci.Tabs.IndexOf(S);

end;

procedure TfrmCenikNovi.FormShow(Sender: TObject);
begin
  (*andrej*)
  HintON:=true;
//  DraggingON:=true;
//  DraggingON:=false;
//  Dragging:=false;
//  DraggingPaused:=true;
//  DragPodatki:=NIL;
//  tb_dblClick:=False;
  (*andrej end*)
  InitFrm := true;

  with cbObrat do begin
    Items.Assign(SeznamObratov);
    cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
  end;

  StatusBar.Panels[0].text:='Obrat: '+dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');
  StatusBar.Panels[1].text:='Receptor: '+dmsql.lookup('SELECT NAZIV FROM OSEBJE WHERE OSEBA_ID='+IntToStr(AppGlob.Uporabnik),'DBRECEPC');

  Datum_Od := Date-1;
  Datum_Do := Date+ (31*PlahtaMesecev_prm);

  edDatumOd.Text := DateToStr(Datum_Od);
  edDatumDo.Text := DateToStr(Datum_Do);

  Mreza.DefaultColWidth := Mreza.DefaultColWidth;
  if PlahtaOznakaTip_prm > 0 then
    Mreza.ColWidths[0] := 95
  else
    Mreza.ColWidths[0] := 64;

  FixRow := 2;
  FixCol := 1;

  Mreza.FixedCols := FixCol;
  Mreza.FixedRows := FixRow;
  mreza.row:=FixRow;
  mreza.col:=FixCol;

  if CrnaPlahta_prm then
    Mreza.Color := clBlack
  else
    Mreza.Color := clGray;


  PostaviTabMeseci;
  FormResize(Self);

  if (Recepcija_prm='PALACE') OR (PlahtaSort_prm=0) then begin
    if rgSort.ItemIndex = 0 then
      PostaviPlahto(true)
    else
      rgSort.ItemIndex := 0;
  end
  else begin
    if rgSort.ItemIndex = PlahtaSort_prm then
      PostaviPlahto(true)
    else
      rgSort.ItemIndex := PlahtaSort_prm;
  end;

//  PostaviPlahto;
  {PobarvajLegendo;}

  InitFrm := false;
end;


procedure TfrmCenikNovi.PobrisiMrezo;
var x,y : integer;
begin
  if PlahtaMreza_prm then begin
    Mreza.RowHeights[0]:=38;
//     Mreza.RowHeights[0]:=29;
    Mreza.RowHeights[1]:=17;
    Mreza.RowHeights[2]:=17;

    Mreza.DefaultColWidth := Mreza.DefaultColWidth;
    if PlahtaOznakaTip_prm > 0 then
      Mreza.ColWidths[0] := 95
    else
      Mreza.ColWidths[0] := 64;
  end;

  for x:=0 to mreza.colcount-1 do
    for y:=0 to mreza.rowcount-1 do begin
      mreza.cells[x,y]:='';
      if (x=0) OR (y<FixRow) then
        mreza.objects[x,y]:=TObject(0)
      else begin
        if assigned(mreza.objects[x,y]) then begin
          TPodatkiCelice(mreza.objects[x,y]).Free;
          mreza.objects[x,y]:=NIL;
        end;
      end;
    end;
end;

procedure TfrmCenikNovi.PostaviMrezo;

  procedure PostaviX_koordinato;
  var
    X : integer;

    procedure PostaviNedelje;
    var
      I : Integer;
    begin
      for I:=FixRow to mreza.rowcount do begin
        if Integer(mreza.objects[0,I])<> 0 then
          mreza.cells[X,I] := '    |';
      end;
    end;

  begin
    sqlTermini.Close;
    case rgPrikazi.ItemIndex of
      0 : sqlTermini.SQL.Text :=
                'select distinct C.DAT_VELJ_OD DATUM, C.DAT_VELJ_OD, C.DAT_VELJ_DO '+
                 ' from CENIK C '+
                ' where C.OBRAT_ID = :Obrat '+
                  ' and C.POGODBA_ID = :Pog '+
                  ' and C.DAT_VELJ_DO >= :OdDat '+
                  ' and C.DAT_VELJ_OD <= :DoDat';
      1 : sqlTermini.SQL.Text :=
                'select distinct DATUM.DATUM, C.DAT_VELJ_OD, C.DAT_VELJ_DO '+
                 ' from CENIK C, DATUM '+
                ' where C.OBRAT_ID = :Obrat '+
                  ' and C.POGODBA_ID = :Pog '+
                  ' and DATUM.DATUM between C.DAT_VELJ_OD and C.DAT_VELJ_DO '+
                  ' and DATUM.DATUM between :OdDat and :DoDat';
    end;
    sqlTermini.paramByName('Obrat').AsInteger := TekociObrat;
    sqlTermini.ParamByName('Pog').asinteger := 999962;
    sqlTermini.paramByName('OdDat').AsDateTime := Datum_od;
    sqlTermini.paramByName('DoDat').AsDateTime := Datum_do;
    sqlTermini.Open;

    X := FixCol;

    if not (sqlTermini.EOF AND sqlTermini.BOF) then
      X := FixCol-1;

    while not sqlTermini.EOF do begin

      X := X + 1;
      mreza.cells[X,0] := FormatDateTime('dd.mm.',sqlTerminiDAT_VELJ_OD.AsDateTime)+'-'+FormatDateTime('dd.mm.',sqlTerminiDAT_VELJ_DO.AsDateTime);
      mreza.objects[X,0]:=TObject(Integer(Trunc(sqlTerminiDAT_VELJ_OD.AsDateTime)));

      mreza.cells[X,1] := FormatDateTime('dd.mm.',sqlTerminiDATUM.AsDateTime);
      mreza.objects[X,1]:=TObject(Integer(Trunc(sqlTerminiDATUM.AsDateTime)));

      if (not PlahtaMreza_prm) AND (DayOfWeek(sqlTerminiDATUM.AsDateTime) = 1) then
        PostaviNedelje;

      sqlTermini.next;
    end;

    mreza.colcount:=X+1;
  end;

  procedure PostaviY_koordinato;
  var
    Y,TekocaKat,TekociTip,TekoceNadstropje: Integer;
    Stavek,Tip,Soba : string;
  begin
  end;


  procedure PostaviOpomnik;
  begin
    sqlOpomnik.Close;
    sqlOpomnik.paramByName('Datum').AsDateTime := Datum_Od;
    sqlOpomnik.paramByName('DatumDo').AsDateTime := Datum_Do;
    sqlOpomnik.Open;
  end;

begin { PostaviMrezo }
  PobrisiMrezo;

  PostaviY_koordinato;
  PostaviX_koordinato;
  PostaviOpomnik;
end;


procedure TfrmCenikNovi.PostaviPlahto(pozor : boolean);
begin { PostaviPlahto }
  PostaviMrezo;
  OsveziPlahto(pozor);
end;

procedure TfrmCenikNovi.OsveziPlahto(pozor : boolean);

  procedure PobrisiPodatke;
  var x,y,I : integer;
  begin
    {for x:=1 to mreza.colcount-1 do
      for y:=1 to FixRow-1 do begin
        mreza.cells[x,y]:='';
        mreza.objects[x,y]:=TObject(0);
      end; }

    for x:=1 to mreza.colcount-1 do
      for y:=FixRow to mreza.rowcount-1 do begin
        mreza.cells[x,y]:='';
        if assigned(mreza.objects[x,y]) then begin
          mreza.objects[x,y].free;
          mreza.objects[x,y]:=NIL;
        end;

        mreza.objects[x,y]:=TObject(TPodatkiCelice.Create(0,0,0,'','','',0,0,0,0,0,0,0));
         //TPodatkiCelice(mreza.objects[x,y]).Update(0,0,0,'','','',0,0,0,0,0,0,0);
      end;
  end;

  procedure PostaviCene;
  var CurrVS, CurrS_id : integer;
      X,Y : integer;

    procedure Poisci_X_Koordinato(Dat : TDateTime; var X : integer);
    var
      I : Integer;
    begin
      X:=0;
      for I:=1 to mreza.colcount-1 do begin
        if Integer(mreza.Objects[I,1]) = Trunc(Dat) then begin
          X := I;
          Break;
        end;
      end;
    end;

    procedure PostaviPodatkeCelice;
    begin
      Poisci_X_Koordinato(sqlCenikDATUM.AsDateTime, X);

      mreza.cells[X,Y] := FormatFloat('###,###,##0.00',sqlCenikCENA.AsFloat);
      if assigned(mreza.objects[X,Y]) then begin
        mreza.objects[X,Y].free;
        mreza.objects[X,Y]:=NIL;
      end;
      mreza.objects[X,Y]:=TObject(TPodatkiCelice.Create(sqlCenikVRSTA_STORITVE.AsInteger,
                                                          sqlCenikSTORITEV_ID.AsInteger,
                                                          sqlCenikCENIK_AI.AsInteger,
                                                          sqlCenikNAZIV_VS.AsString,
                                                          sqlCenikNAZIV.AsString,
                                                          sqlCenikOZNAKA.AsString,
                                                          sqlCenikCENA.AsFloat,
                                                          sqlCenikDAT_VELJ_OD.AsDateTime,
                                                          sqlCenikDAT_VELJ_DO.AsDateTime,
                                                          X{-I}, X{+Dni-1}, Y, Y));
     end;

  begin
    sqlCenik.Close;

    case rgPrikazi.ItemIndex of
      0 : begin
            sqlCenik.SQL.Text :=
                'select C.POGODBA_ID, C.OBRAT_ID, '+
                       'C.VRSTA_STORITVE, C.STORITEV_ID, C.NAZIV, VS.NAZIV as NAZIV_VS, '+
                       'C.DAT_VELJ_OD DATUM, CC.CENA, CC.VALUTA_ID, V.OZNAKA, '+
                       'C.DAT_VELJ_OD, C.DAT_VELJ_DO, C.CENIK_AI '+
                 ' from CENIK C, CENIK_VR CC, VRSTA_STORITVE VS, VALUTA V '+
                ' where CC.VALUTA_ID = V.VALUTA_ID '+
                  ' and C.VRSTA_STORITVE = VS.VRSTA_STORITVE '+
                  ' and C.CENIK_AI = CC.SES_CENIK_AI '+
                  ' and C.OBRAT_ID = :Obrat '+
                  ' and C.POGODBA_ID = :Pog '+
                  ' and C.DAT_VELJ_DO >= :OdDat '+
                  ' and C.DAT_VELJ_OD <= :DoDat';
            case rgSort.ItemIndex of
              0 : sqlCenik.SQL.Text := sqlCenik.SQL.Text + ' order by C.VRSTA_STORITVE, C.STORITEV_ID, C.DAT_VELJ_OD';
              1 : sqlCenik.SQL.Text := sqlCenik.SQL.Text + ' order by C.NAZIV, C.VRSTA_STORITVE, C.STORITEV_ID, C.DAT_VELJ_OD';
            end;
          end;
      1 : begin
            sqlCenik.SQL.Text :=
                'select C.POGODBA_ID, C.OBRAT_ID, '+
                       'C.VRSTA_STORITVE, C.STORITEV_ID, C.NAZIV, VS.NAZIV as NAZIV_VS, '+
                       'DATUM.DATUM, CC.CENA, CC.VALUTA_ID, V.OZNAKA, '+
                       'C.DAT_VELJ_OD, C.DAT_VELJ_DO, C.CENIK_AI '+
                 ' from CENIK C, CENIK_VR CC, VRSTA_STORITVE VS, VALUTA V, DATUM '+
                ' where CC.VALUTA_ID = V.VALUTA_ID '+
                  ' and C.VRSTA_STORITVE = VS.VRSTA_STORITVE '+
                  ' and C.CENIK_AI = CC.SES_CENIK_AI '+
                  ' and C.OBRAT_ID = :Obrat '+
                  ' and C.POGODBA_ID = :Pog '+
                  ' and DATUM.DATUM between C.DAT_VELJ_OD and C.DAT_VELJ_DO '+
                  ' and DATUM.DATUM between :OdDat and :DoDat';
            case rgSort.ItemIndex of
              0 : sqlCenik.SQL.Text := sqlCenik.SQL.Text + ' order by C.VRSTA_STORITVE, C.STORITEV_ID, DATUM.DATUM';
              1 : sqlCenik.SQL.Text := sqlCenik.SQL.Text + ' order by C.NAZIV, C.VRSTA_STORITVE, C.STORITEV_ID, DATUM.DATUM';
            end;
          end;
    end;

    sqlCenik.paramByName('Obrat').AsInteger := TekociObrat;
    sqlCenik.ParamByName('Pog').asinteger := 999962;
    sqlCenik.paramByName('OdDat').AsDateTime := Datum_od;
    sqlCenik.paramByName('DoDat').AsDateTime := Datum_do;
    sqlCenik.Open;

    Y := FixRow;

    if not (sqlCenik.EOF AND sqlCenik.BOF) then
      Y := FixRow-1;

    while not sqlCenik.EOF do begin

      Y := Y + 1;
      CurrVS := sqlCenikVRSTA_STORITVE.AsInteger;
      CurrS_id := sqlCenikSTORITEV_ID.AsInteger;

      mreza.cells[0,Y] := sqlCenikNAZIV.AsString;
      mreza.objects[0,Y]:=TObject(Integer(CurrVS * 10000000 + CurrS_id));


      while (not sqlCenik.EOF) AND (CurrVS = sqlCenikVRSTA_STORITVE.AsInteger) AND
                                   (CurrS_id = sqlCenikSTORITEV_ID.AsInteger) do begin

        PostaviPodatkeCelice;

        sqlCenik.next;
      end;
    end;

    mreza.rowcount:=Y+1;

    sqlCenik.Close;
  end;


begin { OsveziPlahto }
  PobrisiPodatke;

  PostaviCene;

  edSearch.Text := '';
  ActiveControl := Mreza;
end;


procedure TfrmCenikNovi.FormResize(Sender: TObject);
begin
  sbL1.Left := Trunc((Panel20.Width / 2) - (sbL1.Width * 2))- 10;
  sbL.Left  := Trunc((Panel20.Width / 2) - sbL1.Width) -10;
  sbR.Left  := Trunc((Panel20.Width / 2) + 10);
  sbR1.Left := Trunc((Panel20.Width / 2) + sbL1.Width + 10);

  sbU1.Top := Trunc((Panel17.Height / 2) - (sbU1.Height * 2)- 10);
  sbU.Top  := Trunc((Panel17.Height / 2) - sbU1.Height - 10);
  sbD.Top  := Trunc((Panel17.Height / 2) + 10);
  sbD1.Top := Trunc((Panel17.Height / 2) + sbU1.Height + 10);
end;

procedure TfrmCenikNovi.MrezaSelectCell(Sender: TObject; Col, Row: Integer;
  var CanSelect: Boolean);
begin
  PovdariTabMeseci(Col);

  edStoritev.Text := TPodatkiCelice(mreza.Objects[Col,Row]).Naziv_VS + ' / ' +
                     TPodatkiCelice(mreza.Objects[Col,Row]).Naziv_Stor;
  edCena.Text := FormatFloat('###,###,##0.00',TPodatkiCelice(mreza.Objects[Col,Row]).Cena);
  edValuta.Text := TPodatkiCelice(mreza.Objects[Col,Row]).Valuta;
end;

procedure TfrmCenikNovi.edDatumOdExit(Sender: TObject);
begin
  Datum_Od := Int(StrToDate(edDatumOd.Text));

  PostaviTabMeseci;
  FormResize(Self);
end;

procedure TfrmCenikNovi.edDatumDoExit(Sender: TObject);
begin
  Datum_Do := Int(StrToDate(edDatumDo.Text));

  PostaviTabMeseci;
  FormResize(Self);
end;

procedure TfrmCenikNovi.btnRefreshClick(Sender: TObject);
begin
  ActiveControl := Mreza;
  PostaviPlahto(true);
end;

procedure TfrmCenikNovi.MrezaKeyPress(Sender: TObject; var Key: Char);

  function Search_OK(niz : string) : boolean;
  var
    X,Y : integer;
  begin
    Result := false;

    if IsNumber(niz) then begin
      for Y:= FixRow to mreza.rowcount-1 do
        if Integer(mreza.Objects[0,Y]) mod 10000000 = StrToInt(niz) then begin
          mreza.row:=Y;
          Result := true;
          exit;
        end;
    end
    else begin
      for Y:= FixRow to mreza.rowcount-1 do
        if copy(AnsiUpperCase(mreza.cells[0,Y]),1,Length(niz)) =
                AnsiUpperCase(niz) then begin
          mreza.row:=Y;
          Result := true;
          exit;
        end;
    end;
  end;

begin
  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
    edSearch.Text := edSearch.Text+Key;
    edSearch.SelStart := Length(edSearch.Text)+1;

    if not Search_OK(edSearch.Text) then begin
      {edSearch.Text := '';}
    end;
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    if edSearch.Text<>'' then
      edSearch.Text := '';
    Key := #0;
  end;
end;

procedure TfrmCenikNovi.MrezaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_RETURN then begin
    Key:=0;
    ActiveControl := edCena;
  end;
end;

procedure TfrmCenikNovi.edCenaEnter(Sender: TObject);
begin
  CenaOrg := TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Cena;
end;

procedure TfrmCenikNovi.edCenaExit(Sender: TObject);
var
  Cena : double;

  procedure PopraviCenoBiv(Razlika : double);
  var
    RazlikaStr : string;
  begin
    str(Razlika:13:2,RazlikaStr);
    dmsql.exec('update CENIK_SESTAV_VR set CENA = CENA + '+RazlikaStr+
               ' where SES_CENIK_AI in (select SES_CENIK_AI from CENIK_SEST '+
                                       ' where CENIK_AI = '+IntToStr(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Cenik_AI)+
                                         ' and VRSTA_STORITVE = 1 ) '+
                 ' and VALUTA_ID = '+IntToStr(978), 'dbRecepc');
    if dmSQL.SQL.RowsAffected > 0 then
      dmsql.exec('update CENIK_VR set CENA = CENA + '+RazlikaStr+
                 ' where SES_CENIK_AI = '+IntToStr(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Cenik_AI)+
                   ' and VALUTA_ID = '+IntToStr(978), 'dbRecepc');

  end;

  procedure RazisciInPopravi;
  begin
    PopraviCenoBiv(Cena - CenaOrg); 
  end;

begin
  try
    Cena := StrToFloat(edCena.Text);
    ActiveControl := Mreza;

    if Cena <> CenaOrg then begin

      if rgPrikazi.ItemIndex = 0 then
        PopraviCenoBiv(Cena - CenaOrg)
      else
        RazisciInPopravi;
      PostaviPlahto(true);
    end;

  except
    edCena.Text := FormatFloat('###,###,##0.00',CenaOrg);
    ActiveControl := edCena;
  end;
end;

procedure TfrmCenikNovi.edCenaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_RETURN then begin
    Key:=0;
    ActiveControl := Mreza;
  end;
end;

end.
