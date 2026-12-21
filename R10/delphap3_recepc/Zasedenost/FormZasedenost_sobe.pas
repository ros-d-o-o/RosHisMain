unit FormZasedenost_sobe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  Grids, StdCtrls, Buttons, Mask, ExtCtrls, ComCtrls, DBGrids, Wwdatsrc, 
  Wwquery, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmZasedenost_S = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    EditObrat: TEdit;
    EditDatumDo: TMaskEdit;
    EditDatumOd: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    sqlZasedenost_S: TFDQuery;
    sqlZasedenost_SKATEGORIJA_ID: TFloatField;
    sqlZasedenost_SSTEVZASEDENIH: TFloatField;
    dsZasedenost_S: TwwDataSource;
    sqlZasedenost_STIP_PROSTOR_ID: TFloatField;
    sqlZasedenost_SKapaciteta: TIntegerField;
    sqlZasedenost_SProcent: TFloatField;
    sqlZasedenost_SProste: TIntegerField;
    sqlZasedenost_SOBRAT_ID: TFloatField;
    sqlZasedenost_SNAZIV_OBR: TStringField;
    sqlZasedenost_SNAZIV_KAT: TStringField;
    sqlZasedenost_SNAZIV_TP: TStringField;
    grdZasedenost: TwwDBGrid;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    Skup_sobe: TEdit;
    Skup_P: TEdit;
    Skup_N: TEdit;
    Skup_Proc: TEdit;
    cbVsiObrati: TCheckBox;
    BitBtn1: TBitBtn;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure sqlZasedenost_SCalcFields(DataSet: TDataSet);
    procedure grdZasedenostEnter(Sender: TObject);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    SkupP : LongInt;
    SkupProc : Double;
    OdObrata,DoObrata : LongInt;
  public
    { Public declarations }
    SkupSob : LongInt;
    procedure ObdelajZasedenost_sobe;
  end;

var
  frmZasedenost_S: TfrmZasedenost_S;

implementation

uses
  DataZased, FormQR_Zasedenost_sobe, DataSQL, AppGlob, UnitKonvertSQL, 
  Global_params, AsciiStandard, OdjavaGlob;

{$R *.DFM}

procedure TfrmZasedenost_S.ObdelajZasedenost_sobe;
var
  D : TDateTime;
begin
  with dmZased do begin
    if VecObratov_prm then begin
      cbVsiObrati.Visible := true;
      if Recepcija_prm = 'PALACE' then begin
        cbVsiObrati.Checked := false;
        EditObrat.Text := NazivObrata(TekociObrat);
      end
      else begin
        cbVsiObrati.Checked := true;
        EditObrat.Text := NazivObrata(OceObrat);
      end;
    end
    else begin
      cbVsiObrati.Visible := false;
      cbVsiObrati.Checked := false;
      EditObrat.Text := NazivObrata(TekociObrat);
    end;

    if VecKategorij_prm then
      sqlZasedenost_SNAZIV_KAT.Visible := true
    else
      sqlZasedenost_SNAZIV_KAT.Visible := false;

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    Skup_sobe.Text := IntToStr(0);
    Skup_P.Text := IntToStr(0);
    Skup_N.Text := IntToStr(0);
    Skup_Proc.Text := IntToStr(0);

    ActiveControl := EditDatumOd;

    {PostaviPregled(Self);}

    ShowModal;

    sqlZasedenost_S.Close;
  end;
end;

procedure TfrmZasedenost_S.PostaviPregled(Sender: TObject);

  function KapacitetaSob : LongInt;
  begin
    with dmZased do begin
      Result := 0;

      try
        dmSQL.Query('select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                    ' where PROSTOR_ID = 0' +
                      ' and OBRAT_ID >= ' + IntToStr(OdObrata)+
                      ' and OBRAT_ID <= ' + IntToStr(DoObrata)+
                      ' and DATUM >= '+FormatSQLDate(DatumOd) +
                      ' and DATUM <= '+FormatSQLDate(DatumDo), 'dbRecepc');

        if not dmSQL.Prazno then
          Result := dmSQL.SQL.FieldByName('Kapaciteta').AsInteger;
      except
      end;

      {Result := Result * ABS(Trunc(DatumDo) - Trunc(DatumOd) + 1);}

    end;
  end;

  function SkupajProdane : LongInt;
  begin
    with dmZased do begin
      Result := 0;
      sqlZasedenost_S.DisableControls;
      sqlZasedenost_S.First;

      while not sqlZasedenost_S.Eof do begin

        Result := Result + sqlZasedenost_SSTEVZASEDENIH.AsInteger;

        sqlZasedenost_S.Next;
      end;

      sqlZasedenost_S.First;
      sqlZasedenost_S.EnableControls;

    end;
  end;

  procedure ObdelajZasedenost;
  begin
    with dmZased do begin
      if cbVsiObrati.Checked then begin
        OdObrata := Integer(SeznamObratov.Objects[0]);
        DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
      end
      else begin
        OdObrata := TekociObrat;
        DoObrata := TekociObrat;
      end;

      sqlZasedenost_S.Close;
      sqlZasedenost_S.ParamByName('ObratOd').AsInteger := OdObrata;
      sqlZasedenost_S.ParamByName('ObratDo').AsInteger := DoObrata;
      sqlZasedenost_S.ParamByName('OdDatum').AsDateTime := DatumOd;
      sqlZasedenost_S.ParamByName('DoDatum').AsDateTime:= DatumDo;
      sqlZasedenost_S.Prepare;
      sqlZasedenost_S.Open;


      SkupSob := KapacitetaSob;
      SkupP := SkupajProdane;

      if SkupSob <> 0 then
        SkupProc := SkupP / SkupSob * 100
      else
        SkupProc := 0;

    end;
  end;

begin
  with dmZased do begin
    SkupSob := 0;
    SkupP := 0;
    SkupProc := 0;

    Skup_sobe.Text := IntToStr(0);
    Skup_P.Text := IntToStr(0);
    Skup_N.Text := IntToStr(0);
    Skup_Proc.Text := IntToStr(0);

    ObdelajZasedenost;

    if cbVsiObrati.Checked then
      sqlZasedenost_SNAZIV_OBR.Visible := true
    else
      sqlZasedenost_SNAZIV_OBR.Visible := false;

    Skup_sobe.Text := IntToStr(SkupSob);
    Skup_P.Text := IntToStr(SkupP);
    Skup_N.Text := IntToStr(SkupSob-SkupP);
    Skup_Proc.Text := FormatFloat('####0.00',SkupProc);
  end;
end;

procedure TfrmZasedenost_S.EditDatumExit(Sender: TObject);
begin
  with dmZased do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;
end;

procedure TfrmZasedenost_S.grdZasedenostEnter(Sender: TObject);
begin
  with dmZased do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;

  PostaviPregled(Self);
end;

procedure TfrmZasedenost_S.btnTiskajClick(Sender: TObject);
begin
  try
    if QRZasedenost_sobe = nil then begin
      QRZasedenost_sobe:=TQRZasedenost_sobe.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRZasedenost_sobe');
      Prevedi_formo(19, QRZasedenost_sobe);
    end;

    TiskajZasedenost_sobe;
  finally
    QRZasedenost_sobe.Free;
    QRZasedenost_sobe:=Nil;
  end;
end;

procedure TfrmZasedenost_S.sqlZasedenost_SCalcFields(DataSet: TDataSet);
var
  Kapac : LongInt;
begin
  with dmZased do begin
    Kapac := 0;

    try
      dmSQL.Query('select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                  ' where OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                    ' and TIP_PROSTOR_ID = '+IntToStr(sqlZasedenost_STIP_PROSTOR_ID.AsInteger)+
                    ' and PROSTOR_ID = 0' +
                    ' and DATUM >= '+FormatSQLDate(DatumOd) +
                    ' and DATUM <= '+FormatSQLDate(DatumDo), 'dbRecepc');
      if not dmSQL.Prazno then
        Kapac := dmSQL.SQL.FieldByName('Kapaciteta').AsInteger;
    except
    end;

    sqlZasedenost_S['Kapaciteta'] := Kapac {* ABS(Trunc(DatumDo) - Trunc(DatumOd) + 1)};
    sqlZasedenost_S['Proste'] := sqlZasedenost_SKapaciteta.AsInteger -
                                 sqlZasedenost_SSTEVZASEDENIH.AsInteger;

    if sqlZasedenost_SKapaciteta.AsInteger <> 0 then
      sqlZasedenost_S['Procent'] := sqlZasedenost_SSTEVZASEDENIH.AsInteger /
                                    sqlZasedenost_SKapaciteta.AsInteger * 100
    else
      sqlZasedenost_S['Procent'] := 0;
  end;
end;

procedure TfrmZasedenost_S.cbVsiObratiClick(Sender: TObject);
begin
  with dmZased do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
  ActiveControl := grdZasedenost;
end;

procedure TfrmZasedenost_S.BitBtn1Click(Sender: TObject);
begin
  try
    SaveToAscii(sqlZasedenost_S,PotGosti_prm+'ZASEDENOST_SOBE.CSV',true,true);

    SplosnoSporocilo('Postopek je zakljuèen');
  except
  end;
end;

end.
