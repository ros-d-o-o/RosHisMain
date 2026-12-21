unit FormPogoji;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormPogojiOsnova, StdCtrls, Mask, Buttons, ExtCtrls, ComCtrls;

type
  TfrmPogoji = class(TfrmPogojiOsnova)
    Label1: TLabel;
    cbObrat: TComboBox;
    cbKategorija: TComboBox;
    lblKategorija: TLabel;
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cbKategorijaChange(Sender: TObject);
  private
    { Private declarations }
    FObrat : Integer;
    FKategorija : Integer;
    FSeznamObratov : TStringList;
    FSeznamKategorij : TStringList;
  public
    { Public declarations }
    Tip_Recepcija_prm : string;
    OceObrat : Integer;
    VecKategorij : boolean;
    ObdelajZakup_prm : boolean;
    procedure SetObrat(Value:Integer);
    property Obrat : Integer read FObrat write SetObrat;
    property SeznamObratov : TStringList read FSeznamObratov;
    function PozicijaObrata(Obrat:Integer):Integer;
    function SifraObrataIzPozicije(Pozicija:Integer):Integer;
    function NazivObrata(Sifra : LongInt) : string;
    procedure SetKategorija(Value:Integer);
    property Kategorija : Integer read FKategorija write SetKategorija;
    property SeznamKategorij : TStringList read FSeznamKategorij;
    function PozicijaKategorije(Kat:Integer):Integer;
    function SifraKategorijeIzPozicije(Pozicija:Integer):Integer;
    function NazivKategorije(Sifra : LongInt) : string;
    function IzbiraStrm_Kateg : boolean;
  end;

var
  frmPogoji: TfrmPogoji;

implementation

uses
  IniFiles, AppGlob, Global_params, DataSQL, RecpGlob;

{$R *.DFM}

function TfrmPogoji.NazivObrata(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from STR_MESTO where STR_MESTO_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function TfrmPogoji.PozicijaObrata(Obrat:Integer):Integer;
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

function TfrmPogoji.SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

procedure TfrmPogoji.SetObrat(Value:Integer);
begin
  if FObrat<>Value then
    begin
      FObrat := Value;
      cbObrat.ItemIndex := PozicijaObrata(Value);

      if (Destinacija_prm=0) AND (not KontrolaOce_prm) AND (not KontrolaFirma_prm) then begin
        try
          dmSQL.Query('select FIRMA from STR_MESTO where STR_MESTO_ID='+IntToStr(FObrat), 'dbRecepc');
          if not dmSQL.Prazno AND (dmSQL.SQL.FieldByName('FIRMA').AsInteger<>0) then
            FirmaObrat := dmSQL.SQL.FieldByName('FIRMA').AsInteger;
        except
        end;
      end;
    end;
end;

procedure TfrmPogoji.cbObratChange(Sender: TObject);
begin
  inherited;
  FObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
end;

procedure TfrmPogoji.FormCreate(Sender: TObject);
var
  IniFile:TIniFile;
  TipSTRM,TekociObrat : Integer;
  KontrolaOce_prm,KontrolaFirma_prm : boolean;

  procedure NapolniObrate;
  var
    Stavek : string;
    Params : array[0..0] of Variant;
  begin
    FSeznamObratov := TStringList.Create;
    FSeznamObratov.Clear;

    Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
               ' from STR_MESTO SM, STR_MESTO T_SM '+
              ' where T_SM.STR_MESTO_ID = :Obrat ';

    if TipSTRM <> 0 then
      Stavek := Stavek + ' and T_SM.TIP_STR_MESTO = SM.TIP_STR_MESTO ';

    if KontrolaOce_prm then
      Stavek := Stavek + ' and T_SM.OCE_STR_MESTO_ID = SM.OCE_STR_MESTO_ID ';

    if KontrolaFirma_prm then
      Stavek := Stavek + ' and T_SM.FIRMA = SM.FIRMA ';

    Stavek := Stavek + ' order by SM.STR_MESTO_ID';

    Params[0] := TekociObrat;
    dmSQL.QueryPrm( Stavek, 'dbRecepc', Params);

    while not dmSQL.SQL.EOF do
      begin
        FSeznamObratov.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                                Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
        dmSQL.SQL.Next;
      end;

    with cbObrat do
      begin
        Items.Assign(FSeznamObratov);
        cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
        Obrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
      end;
  end;

  procedure NapolniKategorije;
  begin
    FSeznamKategorij := TStringList.Create;
    FSeznamKategorij.Clear;

    dmSQL.Query('select KATEGORIJA_ID,NAZIV from KATEGORIJA', 'dbRecepc');

    while not dmSQL.SQL.EOF do
      begin
        FSeznamKategorij.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                                   Pointer(dmSQL.SQL.FieldByName('KATEGORIJA_ID').AsInteger));
        dmSQL.SQL.Next;
      end;

    with cbKategorija do
      begin
        Items.Assign(FSeznamKategorij);
        cbKategorija.ItemIndex := 0; {PozicijaKategorije(1);}
        Kategorija := SifraKategorijeIzPozicije(cbKategorija.ItemIndex);
      end;
  end;

begin
  inherited;
  TekociObrat := 1;
  OceObrat := 1;
  TipSTRM := 14;
  KontrolaOce_prm := true;
  Tip_Recepcija_prm        := '';
  VecKategorij := false;
  ObdelajZakup_prm := false;


  if IniFileName<>'' then
    begin
      IniFile := TIniFile.Create(IniFileName);
      try
        TekociObrat := IniFile.ReadInteger('PARAMETRI','TekociObrat',1);
        OceObrat := IniFile.ReadInteger('PARAMETRI','OceObrat',1);
        TipSTRM := IniFile.ReadInteger('PARAMETRI','TipSTRM',14);
        KontrolaOce_prm   := IniFile.ReadString('PARAMETRI','KontrolaOce','1') = '1';
        KontrolaFirma_prm := IniFile.ReadString('PARAMETRI','KontrolaFirma','0') = '1';
        Tip_Recepcija_prm := IniFile.ReadString('PARAMETRI','RECEPCIJA','XX');
        VecKategorij     := IniFile.ReadString('PARAMETRI','VEC KATEGORIJ','0') = '1';
        ObdelajZakup_prm := IniFile.ReadString('PARAMETRI','OBDELAVA ZAKUPA PLAHTA','0') = '1';

         Prevedi_prm     := IniFile.ReadString('PARAMETRI','PREVEDI FORME','0') = '1';
         PrevediAll_prm  := IniFile.ReadString('PARAMETRI','PREVEDI KOMPONENTE','0') = '1';

      finally
        IniFile.Free;
      end;
    end;

  NapolniObrate;

  if VecKategorij then
    NapolniKategorije;

end;

function TfrmPogoji.NazivKategorije(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from KATEGORIJA where KATEGORIJA_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function TfrmPogoji.PozicijaKategorije(Kat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to SeznamKategorij.Count-1 do
    if Integer(SeznamKategorij.Objects[I])=Kat then
      begin
        Result := I;
        Exit;
      end;
end;

function TfrmPogoji.SifraKategorijeIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamKategorij.Count) then
    Pozicija := 0;
  if SeznamKategorij.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamKategorij.Objects[Pozicija]);
end;

procedure TfrmPogoji.SetKategorija(Value:Integer);
begin
  if FKategorija<>Value then
    begin
      FKategorija := Value;
      cbKategorija.ItemIndex := PozicijaKategorije(Value);
    end;
end;

procedure TfrmPogoji.cbKategorijaChange(Sender: TObject);
begin
  inherited;
  FKategorija := SifraKategorijeIzPozicije(cbKategorija.ItemIndex);
end;

procedure TfrmPogoji.FormDestroy(Sender: TObject);
begin
  inherited;
  FSeznamKategorij.Free;
  FSeznamObratov.Free;
end;


function TfrmPogoji.IzbiraStrm_Kateg : boolean;
begin
  lblKategorija.Visible := true;
  cbKategorija.Visible := true;
  cbKategorija.ItemIndex := 0;
  Kategorija := SifraKategorijeIzPozicije(cbKategorija.ItemIndex);

  ActiveControl := edDatumOd;
  Result := ShowModal=mrOk;

  lblKategorija.Visible := false;
  cbKategorija.Visible := false;
end;

end.
