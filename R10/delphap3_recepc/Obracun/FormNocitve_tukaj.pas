unit FormNocitve_tukaj;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, Wwdatsrc, Wwdbigrd, Wwdbgrid;

type
  TfrmNocitve_tukaj = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    pnlGlava: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    pnlSkupaj: TPanel;
    Label6: TLabel;
    Label2: TLabel;
    grdNoci_tukaj: TwwDBGrid;
    Skup_D: TEdit;
    Skup_T: TEdit;
    Skup_P: TEdit;
    Label3: TLabel;
    EditObrat: TEdit;
    Skup_R: TEdit;
    Skupaj: TEdit;
    cbVsiObrati: TCheckBox;
    Skup_Proc: TEdit;
    Panel4: TPanel;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdNoci_tukajEnter(Sender: TObject);
    procedure cbVsiObratiClick(Sender: TObject);
  private
    { Private declarations }
    ID_oper : byte;
    Skupaj_D,Skupaj_T,Skupaj_R : LongInt;
    SkupProc : Double;
    SkupLezisc : LongInt;

    procedure PostaviPregled;
  public
    { Public declarations }
    OdObrata,DoObrata : LongInt;
    procedure ObdelajNocitve_tukajsnji(ID : byte);
  end;

var
  frmNocitve_tukaj: TfrmNocitve_tukaj;

implementation

uses
  DataObracun, DataSQL, AppGlob, FormQR_Nocitve_tukaj, UnitKonvertSQL, 
  Global_params, UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmNocitve_tukaj.ObdelajNocitve_tukajsnji(ID : byte);
var
  D1,D2 : TDateTime;
  Y,M,D : word;

begin
  with dmObracun do begin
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

{    if VecKategorij_prm then
      sqlZasedenost_NNAZIV_KAT.Visible := true
    else
      sqlZasedenost_NNAZIV_KAT.Visible := false;
 }

    ID_oper := ID;

    case ID_oper of
      1 : begin
            sqlNoci_tukajNAZIV.DisplayLabel := PrevedenTekst('Tip gosta');
          end;
      2 : begin
            sqlNoci_tukajNAZIV.DisplayLabel := PrevedenTekst('Tip programa');
          end;
      3 : begin
            sqlNoci_tukajNAZIV.DisplayLabel := PrevedenTekst('Država');
          end;
    end;

    sqlNoci_tukajNOC_D.Visible := ID_oper <> 3;
    sqlNoci_tukajNOC_T.Visible := ID_oper <> 3;

    D1 := Date;

    DecodeDate(D1, Y,M,D);
    if M=12 then
      D2 := EncodeDate(Y+1,1,1) - 1
    else
      D2 := EncodeDate(Y,M+1,1) - 1;

    EditDatumOd.Text := DateToStr(D1);
    EditDatumDo.Text := DateToStr(D2);

    DatumOd := Int(D1);
    DatumDo := Int(D2);

    Skup_D.Text := '';
    Skup_T.Text := '';
    Skup_P.Text := '';
    Skup_R.Text := '';
    Skupaj.Text := '';

    Skup_Proc.Text := '';

    ActiveControl := EditDatumOd;

    ShowModal;

    sqlNoci_tukaj.Close;
  end;
end;

procedure TfrmNocitve_tukaj.PostaviPregled;

  function KapacitetaLezisc : LongInt;
  begin
    with dmObracun do begin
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

  procedure DolociSkupneVrednosti;
  begin
    with dmObracun do begin
      Skupaj_D := 0;
      Skupaj_T := 0;
      Skupaj_R := 0;

      sqlNoci_tukaj.DisableControls;
      sqlNoci_tukaj.First;

      while not sqlNoci_tukaj.Eof do begin

        Skupaj_D  := Skupaj_D  + sqlNoci_tukajNOC_D.AsInteger;
        Skupaj_T  := Skupaj_T  + sqlNoci_tukajNOC_T.AsInteger;
        Skupaj_R  := Skupaj_R  + sqlNoci_tukajNOC_R.AsInteger;

        sqlNoci_tukaj.Next;
      end;

      sqlNoci_tukaj.First;
      sqlNoci_tukaj.EnableControls;

      Skup_D.Text   := IntToStr(Skupaj_D);
      Skup_T.Text   := IntToStr(Skupaj_T);
      Skup_P.Text   := IntToStr(Skupaj_D + Skupaj_T);
      Skup_R.Text   := IntToStr(Skupaj_R);
      Skupaj.Text   := IntToStr(Skupaj_D + Skupaj_T + Skupaj_R);

      SkupLezisc := KapacitetaLezisc;

      if SkupLezisc <> 0 then
        SkupProc := (Skupaj_D + Skupaj_T + Skupaj_R) / SkupLezisc * 100
      else
        SkupProc := 0;

      Skup_Proc.Text := FormatFloat('####0.00',SkupProc) + ' %';

    end;
  end;

begin
  with dmObracun do begin
    if cbVsiObrati.Checked then begin
      OdObrata := Integer(SeznamObratov.Objects[0]);
      DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
    end
    else begin
      OdObrata := TekociObrat;
      DoObrata := TekociObrat;
    end;

    if MsSQL then begin
      case ID_oper of
        1 : sqlNoci_tukaj.SQL.Text := sqlNocT_TG_MS.SQL.Text;
        2 : sqlNoci_tukaj.SQL.Text := sqlNocT_TP_MS.SQL.Text;
        3 : sqlNoci_tukaj.SQL.Text := sqlNocT_D_MS.SQL.Text;
      end
    end
    else begin
      case ID_oper of
        1 : sqlNoci_tukaj.SQL.Text := sqlNoc_tukajTG.SQL.Text;
        2 : sqlNoci_tukaj.SQL.Text := sqlNoc_tukajTP.SQL.Text;
        3 : sqlNoci_tukaj.SQL.Text := sqlNoc_tukajD.SQL.Text;
      end;
    end;

    sqlNoci_tukaj.Close;
    sqlNoci_tukaj.ParamByName('OdObrat').AsInteger := OdObrata;
    sqlNoci_tukaj.ParamByName('DoObrat').AsInteger := DoObrata;
    sqlNoci_tukaj.ParamByName('OdDatum').AsDateTime := DatumOd;
    sqlNoci_tukaj.ParamByName('DoDatum').AsDateTime:= DatumDo+1;
    sqlNoci_tukaj.ParamByName('DoDatumR').AsDateTime:= DatumDo;
    sqlNoci_tukaj.ParamByName('Danes').AsDateTime:= Date;
    sqlNoci_tukaj.Prepare;
    sqlNoci_tukaj.Open;

    if cbVsiObrati.Checked then
      sqlNoci_tukajSTRMESTO.Visible := true
    else
      sqlNoci_tukajSTRMESTO.Visible := false;
  end;

  DolociSkupneVrednosti;
end;

procedure TfrmNocitve_tukaj.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmNocitve_tukaj.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmNocitve_tukaj.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Nocitve_tukaj = nil then begin
      QR_Nocitve_tukaj:=TQR_Nocitve_tukaj.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Nocitve_tukaj');
      Prevedi_formo(19, QR_Nocitve_tukaj);
    end;

    TiskajNocitve_Tukajsnji(ID_oper);
  finally
    QR_Nocitve_tukaj.Free;
    QR_Nocitve_tukaj:=Nil;
  end;
end;

procedure TfrmNocitve_tukaj.grdNoci_tukajEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmNocitve_tukaj.cbVsiObratiClick(Sender: TObject);
begin
  with dmObracun do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
  ActiveControl := grdNoci_tukaj;
end;

end.
