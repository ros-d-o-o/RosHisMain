unit FormObroki;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, MipsComp, Mask, DBCtrls;

type
  TfrmObroki = class(TForm)
    Panel2: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    DBEditPartner: TDBEdit;
    DBNazivPartnerja: TDBEdit;
    Label2: TLabel;
    Edit1: TEdit;
    //grdObroki: TAlignedStringGrid;
    Label3: TLabel;
    DBEditZnesek: TDBEdit;
    DBEditValuta: TDBEdit;
    Label4: TLabel;
    Label5: TLabel;
    grdObroki: TStringGrid;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure grdObrokiGetAlignment(Sender: TObject; Col,
      Row: Integer; State: TGridDrawState; var Alignment: TAlignment);
    procedure FormActivate(Sender: TObject);
    procedure Edit1Exit(Sender: TObject);
    procedure grdObrokiSetEditText(Sender: TObject; ACol, ARow: Integer;
      const Value: String);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure grdObrokiGetEditMask(Sender: TObject; ACol, ARow: Integer;
      var Value: String);
  private
    { Private declarations }
    StObrok : integer;
    SkupZnesek : Double;
    procedure SestejZneske;
    function Datum_OK(var err : integer) : boolean;
    function Stevilka_OK(var err : integer) : boolean;
  public
    { Public declarations }
    procedure ZapisiPlacila;
  end;

var
  frmObroki: TfrmObroki;

implementation

uses DataOdjava, OdjavaGlob, DataSQL, AppGlob, DataStor_Cenik,
  Global_params, UnitPrevod;

{$R *.DFM}

procedure TfrmObroki.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    with Sender as TForm do
      if (ActiveControl is TAlignedStringGrid) then
        begin
        {  with TDBGrid(ActiveControl) do
            if selectedindex < (fieldcount -1) then
              selectedindex := selectedindex +1
            else
              selectedindex := 0; }
        end
      else begin
        Key := #0;                                   { eat enter key }
        Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
      end;
  end;
end;

function BrisiZnakeIzNiza(Niz : string) : string;
var
  I : integer;
begin
  repeat
    I := Pos('.',Niz);
    if I>0 then
      System.Delete(Niz,I,1);
  until I=0;

  Result := Niz;
end;

procedure TfrmObroki.grdObrokiGetAlignment(Sender: TObject; Col,
  Row: Integer; State: TGridDrawState; var Alignment: TAlignment);
begin
  if (Row > 0) AND (Col = 3) then
    Alignment := taRightJustify
  else
    Alignment := taLeftJustify;
end;

procedure TfrmObroki.grdObrokiGetEditMask(Sender: TObject; ACol,
  ARow: Integer; var Value: String);
begin
  if (ARow > 0) AND (ACol = 1) then
    Value :=  '!99/99/0000;1; ';
end;

procedure TfrmObroki.FormActivate(Sender: TObject);
begin
  grdObroki.ColCount := 4;
  grdObroki.ColWidths[0] := 10;
  grdObroki.ColWidths[1] := 90;
  grdObroki.ColWidths[2] := 205;
  grdObroki.ColWidths[3] := 100;
  grdObroki.Cells[1,0] := PrevedenTekst('Datum');
  grdObroki.Cells[2,0] := PrevedenTekst('Številka');
  grdObroki.Cells[3,0] := PrevedenTekst('Znesek');

  grdObroki.RowCount := 2;
  grdObroki.Cells[1,1] := DateToStr(Date);
  grdObroki.Cells[2,1] := '';
  grdObroki.Cells[3,1] := FormatFloat('###,###,##0.00',dmOdjava.tblRacuni_placDEVIZNI_ZNESEK.AsFloat);

  StObrok := 1;
  Edit1.Text := IntToStr(StObrok);
  SestejZneske;
  ActiveControl := Edit1;

  grdObroki.row:=1;
  grdObroki.col:=3;

  StObrok := Trunc(dmOdjava.tblRacuni_placDEVIZNI_ZNESEK.AsFloat / MaxVr_Cek_prm);
  if (dmOdjava.tblRacuni_placDEVIZNI_ZNESEK.AsFloat / MaxVr_Cek_prm) <> StObrok then
    Inc(StObrok);
  if StObrok > 12 then
    StObrok := 12;
  Edit1.Text := IntToStr(StObrok);
  Edit1Exit(self);
end;

procedure TfrmObroki.Edit1Exit(Sender: TObject);
var
  Znesek : double;
  I,M,O,P : Integer;
begin
  try
    StObrok := StrToInt(Edit1.Text);
    if StObrok > 12 then begin
      StObrok := 12;
      Edit1.Text := IntToStr(StObrok);
    end;
    grdObroki.RowCount := StObrok + 1;

    Znesek := Round(dmOdjava.tblRacuni_placDEVIZNI_ZNESEK.AsFloat / StObrok);

    M := Round(StObrok / 3);
    if StObrok mod 3 = 1 then
      P:=1
    else
      P:=0;

    O := 1;

    for I:=1 to StObrok do begin
      grdObroki.Cells[1,I] := DateToStr(IncMonth(Date,O-1));
      grdObroki.Cells[2,I] := '';
      grdObroki.Cells[3,I] := FormatFloat('###,###,##0.00',Znesek);
      if I = (O*M)+P then
        Inc(O);
    end;

    Znesek := 0;
    for I:=1 to StObrok do begin
      Znesek := Znesek + StrToFloat(BrisiZnakeIzNiza(grdObroki.Cells[3,I]));
    end;

    grdObroki.Cells[3,1] := FormatFloat('###,###,##0.00', StrToFloat(BrisiZnakeIzNiza(grdObroki.Cells[3,1])) -
                                                          (Znesek - dmOdjava.tblRacuni_placDEVIZNI_ZNESEK.AsFloat) );

    SestejZneske;
  except
    ActiveControl := Edit1;
  end;
end;

procedure TfrmObroki.grdObrokiSetEditText(Sender: TObject; ACol,
  ARow: Integer; const Value: String);
var
  Znesek : double;
begin
  if (ARow > 0) AND (ACol = 3) AND (Value<>'') then begin
    Znesek := StrToFloat(BrisiZnakeIzNiza(Value));
    {Value := FormatFloat('###,###,##0.00',Znesek);}
    SestejZneske;
  end;
end;

procedure TfrmObroki.SestejZneske;
var
  I : integer;
begin
  SkupZnesek := 0;

  for I:=1 to StObrok do begin
    SkupZnesek := SkupZnesek + StrToFloat(BrisiZnakeIzNiza(grdObroki.Cells[3,I]));
  end;

  Label4.Caption := FormatFloat('###,###,##0.00',SkupZnesek);
  if ABS(SkupZnesek - dmOdjava.tblRacuni_placDEVIZNI_ZNESEK.AsFloat) <= 0.001 then
    Label4.Font.Color := clGreen
  else
    Label4.Font.Color := clRed;
end;

function TfrmObroki.Datum_OK(var err : integer) : boolean;
var
  I : Integer;
  D : TDateTime;
begin
  Result := true;
  for I:=1 to StObrok do begin
    try
      D := StrToDate(grdObroki.Cells[1,I]);
    except
      Result := false;
      err := I;
      Exit;
    end;
  end;
end;

function TfrmObroki.Stevilka_OK(var err : integer) : boolean;
var
  I : Integer;
begin
  Result := true;
  for I:=1 to StObrok do begin
    if Trim(grdObroki.Cells[2,I]) = '' then begin
      Result := false;
      err := I;
      Exit;
    end;
  end;
end;

procedure TfrmObroki.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  Iti : Integer;
begin
  if (ModalResult=mrOK) then begin
    CanClose := true;

    if ABS(SkupZnesek - dmOdjava.tblRacuni_placDEVIZNI_ZNESEK.AsFloat) > 0.001 then begin
      ActiveControl := grdObroki;
      grdObroki.row:=1;
      grdObroki.col:=3;

      CanClose := false;
    end
    else if not Datum_OK(Iti) then begin
      ActiveControl := grdObroki;
      grdObroki.row:=Iti;
      grdObroki.col:=1;

      CanClose := false;
    end
    else if not Stevilka_OK(Iti) then begin
      ActiveControl := grdObroki;
      grdObroki.row:=Iti;
      grdObroki.col:=2;

      CanClose := false;
    end;

  end;
end;

procedure TfrmObroki.ZapisiPlacila;
var
  I, Pozicija : Integer;
  Datum : TDateTime;
  Stavek, StevilkaCeka, Znes_str, Prov_str : string;
  Znesek, Prov : Double;
begin
  try
    for I:=1 to StObrok do begin
      Datum := StrToDate(grdObroki.Cells[1,I]);
      StevilkaCeka := grdObroki.Cells[2,I];
      Znesek := StrToFloat(BrisiZnakeIzNiza(grdObroki.Cells[3,I]));


      with dmOdjava do begin
          Pozicija := NovaPozicija_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']);
          str(Znesek:13:2,Znes_str);
          Prov := 0;
          str(Prov:13:2,Prov_str);


          Stavek :=  'INSERT INTO RACUNI_PLACILA '+
                     '( RACUN_ID, RACUN_ZAP, POZICIJA, '+
                       'TIP_PLACILO_ID, PARTNER_ID, STEVILKA, '+
                       'ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                       'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, '+
                       'DEVIZNI_ZNESEK, DEVIZNI_NETO_ZNESEK, VALUTA_ID,DATUM_UPDATE ) '+
                     'VALUES ('+IntToStr(tblRacuni['RACUN_ID'])+','+
                                IntToStr(tblRacuni['RACUN_ZAP'])+','+
                                IntToStr(Pozicija)+','+
                                IntToStr(tblRacuni_placTIP_PLACILO_ID.AsInteger)+','+
                                IntToStr(tblRacuni_placPARTNER_ID.AsInteger)+','+
                                #39+StevilkaCeka+#39+','+
                                Znes_str+','+
                                Znes_str+','+
                                Prov_str+','+
                                IntToStr(0)+','+
                                FormatSQLDateTime(Now)+','+
                                IntToStr(tblRacuni['OBRAT_ID'])+','+
                                IntToStr(TekocaOseba)+','+
                                Znes_str+','+
                                Znes_str+','+
                                IntToStr(VodilnaValuta_prm)+','+
                                FormatSQLDate(Datum)+
                                ')';

          dmSQL.Exec(Stavek, 'dbRecepc');

      end;
    end;

  except
  end;
end;

end.
