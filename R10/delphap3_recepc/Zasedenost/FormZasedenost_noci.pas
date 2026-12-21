unit FormZasedenost_noci;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Grids, DB, StdCtrls, Buttons, Mask, ExtCtrls, ComCtrls, DBGrids, Wwdatsrc, 
  Wwquery, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmZasedenost_N = class(TForm)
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
    sqlZasedenost_N: TFDQuery;
    sqlZasedenost_NKATEGORIJA_ID: TFloatField;
    sqlZasedenost_NTIP_PROSTOR_ID: TFloatField;
    sqlZasedenost_NSTEV_PRIJAV: TFloatField;
    sqlZasedenost_NSTEV_NOCITEV: TFloatField;
    sqlZasedenost_NDOMACI: TFloatField;
    dsZasedenost_N: TwwDataSource;
    sqlZasedenost_NTuji: TIntegerField;
    sqlZasedenost_NKapaciteta: TIntegerField;
    sqlZasedenost_NProcent: TFloatField;
    sqlZasedenost_NPovprecjeDni: TFloatField;
    sqlZasedenost_NOBRAT_ID: TFloatField;
    sqlZasedenost_NNAZIV_OBR: TStringField;
    grdZasedenost: TwwDBGrid;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    Skup_lezi: TEdit;
    Skup_D: TEdit;
    Skup_T: TEdit;
    Skup_S: TEdit;
    Skup_Proc: TEdit;
    Skup_dni: TEdit;
    sqlZasedenost_NNAZIV_KAT: TStringField;
    sqlZasedenost_NNAZIV_TP: TStringField;
    cbVsiObrati: TCheckBox;
    BitBtn1: TBitBtn;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure sqlZasedenost_NCalcFields(DataSet: TDataSet);
    procedure grdZasedenostEnter(Sender: TObject);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    SkupD,SkupT,SkupS,SkupPrij : LongInt;
    SkupProc,SkupDni : Double;
    OdObrata,DoObrata : LongInt;
  public
    { Public declarations }
    SkupLezisc : LongInt;
    procedure ObdelajZasedenost_nocitve;
  end;

var
  frmZasedenost_N: TfrmZasedenost_N;

implementation

uses
  DataZased, FormQR_Zasedenost_noci, DataSQL, AppGlob, UnitKonvertSQL, 
  Global_params, AsciiStandard, OdjavaGlob;

{$R *.DFM}

procedure TfrmZasedenost_N.ObdelajZasedenost_nocitve;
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
      sqlZasedenost_NNAZIV_KAT.Visible := true
    else
      sqlZasedenost_NNAZIV_KAT.Visible := false;

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    Skup_lezi.Text := IntToStr(0);
    Skup_D.Text := IntToStr(0);
    Skup_T.Text := IntToStr(0);
    Skup_S.Text := IntToStr(0);
    Skup_Proc.Text := IntToStr(0);
    Skup_dni.Text := IntToStr(0);

    ActiveControl := EditDatumOd;

    {PostaviPregled(Self);}

    ShowModal;

    sqlZasedenost_N.Close;
  end;
end;

procedure TfrmZasedenost_N.PostaviPregled(Sender: TObject);

  function KapacitetaLezisc : LongInt;
  begin
    with dmZased do begin
      Result := 0;

      try
        dmSQL.Query('select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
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

  procedure DolociSkupajVrednosti;
  begin
    with dmZased do begin
      sqlZasedenost_N.DisableControls;
      sqlZasedenost_N.First;

      while not sqlZasedenost_N.Eof do begin

        SkupS := SkupS + sqlZasedenost_NSTEV_NOCITEV.AsInteger;
        SkupD := SkupD + sqlZasedenost_NDOMACI.AsInteger;
        SkupT := SkupS - SkupD;
        SkupPrij := SkupPrij + sqlZasedenost_NSTEV_PRIJAV.AsInteger;

        sqlZasedenost_N.Next;
      end;

      sqlZasedenost_N.First;
      sqlZasedenost_N.EnableControls;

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

      sqlZasedenost_N.Close;
      sqlZasedenost_N.ParamByName('ObratOd').AsInteger := OdObrata;
      sqlZasedenost_N.ParamByName('ObratDo').AsInteger := DoObrata;
      sqlZasedenost_N.ParamByName('OdDatum').AsDateTime := DatumOd;
      sqlZasedenost_N.ParamByName('DoDatum').AsDateTime:= DatumDo;
      sqlZasedenost_N.Prepare;
      sqlZasedenost_N.Open;


      SkupLezisc := KapacitetaLezisc;
      DolociSkupajVrednosti;

      if SkupLezisc <> 0 then
        SkupProc := SkupS / SkupLezisc * 100
      else
        SkupProc := 0;

      if SkupPrij <> 0 then
        SkupDni := SkupS / SkupPrij
      else
        SkupDni := 0;
    end;
  end;


begin
  with dmZased do begin
    SkupLezisc := 0;
    SkupD := 0; SkupT := 0; SkupS := 0;
    SkupPrij := 0;
    SkupProc := 0; SkupDni := 0;

    Skup_lezi.Text := IntToStr(0);
    Skup_D.Text := IntToStr(0);
    Skup_T.Text := IntToStr(0);
    Skup_S.Text := IntToStr(0);
    Skup_Proc.Text := IntToStr(0);
    Skup_dni.Text := IntToStr(0);

    ObdelajZasedenost;

    if cbVsiObrati.Checked then
      sqlZasedenost_NNAZIV_OBR.Visible := true
    else
      sqlZasedenost_NNAZIV_OBR.Visible := false;

    Skup_lezi.Text := IntToStr(SkupLezisc);
    Skup_D.Text := IntToStr(SkupD);
    Skup_T.Text := IntToStr(SkupT);
    Skup_S.Text := IntToStr(SkupS);
    Skup_Proc.Text := FormatFloat('####0.00',SkupProc);
    Skup_dni.Text  := FormatFloat('####0.00',SkupDni);
  end;
end;

procedure TfrmZasedenost_N.EditDatumExit(Sender: TObject);
begin
  with dmZased do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;
end;

procedure TfrmZasedenost_N.grdZasedenostEnter(Sender: TObject);
begin
  with dmZased do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;

  PostaviPregled(Self);
end;

procedure TfrmZasedenost_N.btnTiskajClick(Sender: TObject);
begin
  try
    if QRZasedenost_noci = nil then begin
      QRZasedenost_noci:=TQRZasedenost_noci.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRZasedenost_noci');
      Prevedi_formo(19, QRZasedenost_noci);
    end;

    TiskajZasedenost_nocitve;
  finally
    QRZasedenost_noci.Free;
    QRZasedenost_noci:=Nil;
  end;
end;

procedure TfrmZasedenost_N.sqlZasedenost_NCalcFields(DataSet: TDataSet);
var
  Kapac : LongInt;
begin
  with dmZased do begin
    Kapac := 0;

    try
      dmSQL.Query('select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                  ' where OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                    ' and TIP_PROSTOR_ID = '+IntToStr(sqlZasedenost_NTIP_PROSTOR_ID.AsInteger)+
                    ' and PROSTOR_ID = 0' +
                    ' and DATUM >= '+FormatSQLDate(DatumOd) +
                    ' and DATUM <= '+FormatSQLDate(DatumDo), 'dbRecepc');
      if not dmSQL.Prazno then
        Kapac := dmSQL.SQL.FieldByName('Kapaciteta').AsInteger;
    except
    end;

    sqlZasedenost_N['Kapaciteta'] := Kapac {* ABS(Trunc(DatumDo) - Trunc(DatumOd) + 1)};

    sqlZasedenost_N['Tuji'] := sqlZasedenost_NSTEV_NOCITEV.AsInteger -
                               sqlZasedenost_NDOMACI.AsInteger;

    if sqlZasedenost_NKapaciteta.AsInteger <> 0 then
      sqlZasedenost_N['Procent'] := sqlZasedenost_NSTEV_NOCITEV.AsInteger /
                                    sqlZasedenost_NKapaciteta.AsInteger * 100
    else
      sqlZasedenost_N['Procent'] := 0;

    if sqlZasedenost_NSTEV_PRIJAV.AsInteger <> 0 then
      sqlZasedenost_N['PovprecjeDni'] := sqlZasedenost_NSTEV_NOCITEV.AsInteger /
                                         sqlZasedenost_NSTEV_PRIJAV.AsInteger
    else
      sqlZasedenost_N['PovprecjeDni'] := 0;
  end;
end;

procedure TfrmZasedenost_N.cbVsiObratiClick(Sender: TObject);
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

procedure TfrmZasedenost_N.BitBtn1Click(Sender: TObject);
begin
  try
    SaveToAscii(sqlZasedenost_N,PotGosti_prm+'ZASEDENOST_NOCITVE.CSV',true,true);

    SplosnoSporocilo('Postopek je zakljuèen');
  except
  end;
end;

end.
