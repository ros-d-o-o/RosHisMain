unit FormZasedenost_noci;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DB, StdCtrls, Buttons, Mask, ExtCtrls, ComCtrls, DBGrids, 
  Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmZasedenost_N = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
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
    cbTipi: TCheckBox;
    cbDnevi: TCheckBox;
    sqlZasedenost_NDATUM: TDateTimeField;
    cbDneviTeden: TCheckBox;
    sqlZasedenost_NDANV_TEDNU: TStringField;
    sqlZasedenost_NDAN: TStringField;
    cbMeseci: TCheckBox;
    sqlZasedenost_NMESEC: TStringField;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure sqlZasedenost_NCalcFields(DataSet: TDataSet);
    procedure grdZasedenostEnter(Sender: TObject);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cbDneviTedenClick(Sender: TObject);
    procedure cbDneviClick(Sender: TObject);
    procedure cbMeseciClick(Sender: TObject);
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
  DataObracun, FormQR_Zasedenost_noci, DataSQL, AppGlob, UnitKonvertSQL, 
  Global_params, AsciiStandard, OdjavaGlob, FormStylesRcp;

{$R *.DFM}

procedure TfrmZasedenost_N.ObdelajZasedenost_nocitve;
var
  D : TDateTime;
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

  procedure DolociSkupajVrednosti;
  begin
    with dmObracun do begin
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
  var
    Stavek : string;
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

      sqlZasedenost_N.Close;

      if MsSql then
        Stavek := 'SELECT '
      else
        Stavek := 'SELECT /*+ cursor_sharing_exact */ ';

      Stavek := Stavek + 'SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, ';

      if VecKategorij_prm then
        Stavek := Stavek + 'SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT, '
      else
        Stavek := Stavek + '0.0 as KATEGORIJA_ID, ''                              '' as NAZIV_KAT, ';

      if cbTipi.Checked then
        Stavek := Stavek + 'SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TP, '
      else
        Stavek := Stavek + '0.0 as TIP_PROSTOR_ID, ''                              '' as NAZIV_TP, ';

      if cbDnevi.Checked then
        Stavek := Stavek + 'SINT_GOSTI.DATUM, '
      else
        Stavek := Stavek + 'SysDate as DATUM, ';

      if MsSQL then begin
        if cbDneviTeden.Checked then
          Stavek := Stavek + 'CONVERT(VARCHAR(1),Ltrim(RTrim(str(DATEPART(dw, SINT_GOSTI.DATUM))))) Dan, '+
                             'CONVERT(VARCHAR(12),DATENAME(DW,SINT_GOSTI.DATUM) + REPLICATE('' '',12 - LEN(DATENAME(DW,SINT_GOSTI.DATUM)))) DanV_Tednu, '
        else
          Stavek := Stavek + 'CONVERT(VARCHAR(1),Ltrim(RTrim(str(DATEPART(dw, GETDATE()))))) Dan, '+
                             'CONVERT(VARCHAR(12),DATENAME(DW,GETDATE()) + REPLICATE('' '',12 - LEN(DATENAME(DW,GETDATE())))) DanV_Tednu, ';
      end
      else begin
        if cbDneviTeden.Checked then
          Stavek := Stavek + 'RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,''D''),1,1),1) Dan, '+
                             'RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,''Day''),1,12),12) DanV_Tednu, '
        else
          Stavek := Stavek + 'RPAD(SUBSTR(TO_CHAR(SysDate,''D''),1,1),1) Dan, '+
                             'RPAD(SUBSTR(TO_CHAR(SysDate,''Day''),1,12),12) DanV_Tednu, ';
      end;

      if MsSQL then begin
        if cbMeseci.Checked then
          Stavek := Stavek + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,SINT_GOSTI.DATUM))),2)+''-''+DATENAME(month,SINT_GOSTI.DATUM),1,6)) as Mesec, '
        else
          Stavek := Stavek + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,GETDATE()))),2)+''-''+DATENAME(month,GETDATE()),1,6)) as Mesec, ';
      end
      else begin
        if cbMeseci.Checked then
          Stavek := Stavek + 'RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,''MM'')||''-''||TO_CHAR(SINT_GOSTI.DATUM,''MON''),1,6),6) as Mesec, '
        else
          Stavek := Stavek + 'RPAD(SUBSTR(TO_CHAR(SysDate,''MM'')||''-''||TO_CHAR(SysDate,''MON''),1,6),6) as Mesec, ';
      end;


      Stavek := Stavek + 'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, '+
                         'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, '+
                         'SUM(decode(SINT_GOSTI.DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm)+',SINT_GOSTI.STEV_NOCITEV,0)) as Domaci '+
                   ' FROM SINT_GOSTI, STR_MESTO ';

      if VecKategorij_prm then
        Stavek := Stavek + ', KATEGORIJA ';

      if cbTipi.Checked then
        Stavek := Stavek + ', TIP_PROSTOR ';

      Stavek := Stavek + ' WHERE SINT_GOSTI.OBRAT_ID>=:ObratOd AND '+
                                'SINT_GOSTI.OBRAT_ID<=:ObratDo AND '+
                                'SINT_GOSTI.DATUM>=:OdDatum AND '+
                                'SINT_GOSTI.DATUM<=:DoDatum AND ';

      if VecKategorij_prm then
        Stavek := Stavek + 'SINT_GOSTI.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND ';

      if cbTipi.Checked then
        Stavek := Stavek + 'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '+
                           'SINT_GOSTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND ';

      Stavek := Stavek + 'SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID ';


      Stavek := Stavek + ' GROUP BY SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV ';

      if VecKategorij_prm then
        Stavek := Stavek + ', SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV ';

      if cbTipi.Checked then
        Stavek := Stavek + ', SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV ';

      if cbDnevi.Checked then
        Stavek := Stavek + ', SINT_GOSTI.DATUM ';

      if cbDneviTeden.Checked then begin
        if MsSQL then
          Stavek := Stavek + ', CONVERT(VARCHAR(1),Ltrim(RTrim(str(DATEPART(dw, SINT_GOSTI.DATUM))))), CONVERT(VARCHAR(12),DATENAME(DW,SINT_GOSTI.DATUM) + REPLICATE('' '',12 - LEN(DATENAME(DW,SINT_GOSTI.DATUM)))) '
        else
          Stavek := Stavek + ', RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,''D''),1,1),1), RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,''Day''),1,12),12) ';
      end;

      if cbMeseci.Checked then begin
        if MsSQL then
          Stavek := Stavek + ', CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,SINT_GOSTI.DATUM))),2)+''-''+DATENAME(month,SINT_GOSTI.DATUM),1,6)) '
        else
          Stavek := Stavek + ', RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,''MM'')||''-''||TO_CHAR(SINT_GOSTI.DATUM,''MON''),1,6),6) ';
      end;

      Stavek := Stavek + ' ORDER BY SINT_GOSTI.OBRAT_ID ';

      if VecKategorij_prm then
        Stavek := Stavek + ', SINT_GOSTI.KATEGORIJA_ID ';

      if cbDnevi.Checked then
        Stavek := Stavek + ', SINT_GOSTI.DATUM ';

      if cbDneviTeden.Checked then begin
        if MsSQL then
          Stavek := Stavek + ', CONVERT(VARCHAR(1),Ltrim(RTrim(str(DATEPART(dw, SINT_GOSTI.DATUM))))) '
        else
          Stavek := Stavek + ',RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,''D''),1,1),1) ';
      end;

      if cbMeseci.Checked then begin
        if MsSQL then
          Stavek := Stavek + ', CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,SINT_GOSTI.DATUM))),2)+''-''+DATENAME(month,SINT_GOSTI.DATUM),1,6)) '
        else
          Stavek := Stavek + ', RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,''MM'')||''-''||TO_CHAR(SINT_GOSTI.DATUM,''MON''),1,6),6) ';
      end;

      if cbTipi.Checked then
        Stavek := Stavek + ', SINT_GOSTI.TIP_PROSTOR_ID';

(*
      if cbTipi.Checked then begin
        if cbDnevi.Checked then
          sqlZasedenost_N.SQL.Text :=
                 'SELECT SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, '+
                        'SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT, '+
                        'SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TP, '+
	                'SINT_GOSTI.DATUM, '+
                        'TO_CHAR(SysDate,''D'') Dan, '+
                        'TO_CHAR(SysDate,''Day'') DanV_Tednu, '+
                        'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, '+
                        'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, '+
                        'SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV,0)) as Domaci '+
                  ' FROM SINT_GOSTI, KATEGORIJA, TIP_PROSTOR, STR_MESTO '+
                 ' WHERE SINT_GOSTI.OBRAT_ID>=:ObratOd AND '+
                        'SINT_GOSTI.OBRAT_ID<=:ObratDo AND '+
                        'SINT_GOSTI.DATUM>=:OdDatum AND '+
                        'SINT_GOSTI.DATUM<=:DoDatum AND '+
                        'SINT_GOSTI.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND '+
                        'SINT_GOSTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
                        'SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND '+
                        'TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                 ' GROUP BY SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV, '+
                           'SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV, '+
		           'SINT_GOSTI.DATUM, '+
                           'SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV '+
                 ' ORDER BY SINT_GOSTI.OBRAT_ID, SINT_GOSTI.KATEGORIJA_ID, SINT_GOSTI.DATUM, SINT_GOSTI.TIP_PROSTOR_ID '
        else if cbDneviTeden.Checked then
          sqlZasedenost_N.SQL.Text :=
                 'SELECT SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, '+
                        'SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT, '+
                        'SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TP, '+
                        'SysDate as DATUM, '+
		        'TO_CHAR(SINT_GOSTI.DATUM,''D'') Dan, '+
                        'TO_CHAR(SINT_GOSTI.DATUM,''Day
                        '') DanV_Tednu, '+
                        'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, '+
                        'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, '+
                        'SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV,0)) as Domaci '+
                  ' FROM SINT_GOSTI, KATEGORIJA, TIP_PROSTOR, STR_MESTO '+
                 ' WHERE SINT_GOSTI.OBRAT_ID>=:ObratOd AND '+
                        'SINT_GOSTI.OBRAT_ID<=:ObratDo AND '+
                        'SINT_GOSTI.DATUM>=:OdDatum AND '+
                        'SINT_GOSTI.DATUM<=:DoDatum AND '+
                        'SINT_GOSTI.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND '+
                        'SINT_GOSTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
                        'SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND '+
                        'TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                 ' GROUP BY SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV, '+
                           'SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV, '+
		           'TO_CHAR(SINT_GOSTI.DATUM,''D''),TO_CHAR(SINT_GOSTI.DATUM,''Day''), '+
                           'SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV '+
                 ' ORDER BY SINT_GOSTI.OBRAT_ID, SINT_GOSTI.KATEGORIJA_ID, TO_CHAR(SINT_GOSTI.DATUM,''D''), SINT_GOSTI.TIP_PROSTOR_ID '
        else
          sqlZasedenost_N.SQL.Text :=
                 'SELECT SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, '+
                        'SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT, '+
                        'SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TP, '+
	                'SysDate as DATUM, '+
                        'TO_CHAR(SysDate,''D'') Dan, '+
                        'TO_CHAR(SysDate,''Day'') DanV_Tednu, '+
                        'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, '+
                        'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, '+
                        'SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV,0)) as Domaci '+
                  ' FROM SINT_GOSTI, KATEGORIJA, TIP_PROSTOR, STR_MESTO '+
                 ' WHERE SINT_GOSTI.OBRAT_ID>=:ObratOd AND '+
                        'SINT_GOSTI.OBRAT_ID<=:ObratDo AND '+
                        'SINT_GOSTI.DATUM>=:OdDatum AND '+
                        'SINT_GOSTI.DATUM<=:DoDatum AND '+
                        'SINT_GOSTI.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND '+
                        'SINT_GOSTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
                        'SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND '+
                        'TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                 ' GROUP BY SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV, '+
                           'SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV, '+
                           'SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV '+
                 ' ORDER BY SINT_GOSTI.OBRAT_ID, SINT_GOSTI.KATEGORIJA_ID, SINT_GOSTI.TIP_PROSTOR_ID ';
      end
      else if VecKategorij_prm then begin
        if cbDnevi.Checked then
          sqlZasedenost_N.SQL.Text :=
                 'SELECT SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, '+
                        'SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT, '+
                        '0.0 as TIP_PROSTOR_ID, ''                              '' as NAZIV_TP, '+
	                'SINT_GOSTI.DATUM, '+
                        'TO_CHAR(SysDate,''D'') Dan, '+
                        'TO_CHAR(SysDate,''Day'') DanV_Tednu, '+
                        'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, '+
                        'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, '+
                        'SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV,0)) as Domaci '+
                  ' FROM SINT_GOSTI, KATEGORIJA, STR_MESTO '+
                 ' WHERE SINT_GOSTI.OBRAT_ID>=:ObratOd AND '+
                        'SINT_GOSTI.OBRAT_ID<=:ObratDo AND '+
                        'SINT_GOSTI.DATUM>=:OdDatum AND '+
                        'SINT_GOSTI.DATUM<=:DoDatum AND '+
                        'SINT_GOSTI.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND '+
                        'SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                 ' GROUP BY SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV, '+
                           'SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV, '+
		           'SINT_GOSTI.DATUM '+
                 ' ORDER BY SINT_GOSTI.OBRAT_ID, SINT_GOSTI.KATEGORIJA_ID, SINT_GOSTI.DATUM '
        else if cbDneviTeden.Checked then
          sqlZasedenost_N.SQL.Text :=
                 'SELECT SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, '+
                        'SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT, '+
                        '0.0 as TIP_PROSTOR_ID, ''                              '' as NAZIV_TP, '+
                        'SysDate as DATUM, '+
		        'TO_CHAR(SINT_GOSTI.DATUM,''D'') Dan, '+
                        'TO_CHAR(SINT_GOSTI.DATUM,''Day'') DanV_Tednu, '+
                        'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, '+
                        'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, '+
                        'SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV,0)) as Domaci '+
                  ' FROM SINT_GOSTI, KATEGORIJA, STR_MESTO '+
                 ' WHERE SINT_GOSTI.OBRAT_ID>=:ObratOd AND '+
                        'SINT_GOSTI.OBRAT_ID<=:ObratDo AND '+
                        'SINT_GOSTI.DATUM>=:OdDatum AND '+
                        'SINT_GOSTI.DATUM<=:DoDatum AND '+
                        'SINT_GOSTI.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND '+
                        'SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                 ' GROUP BY SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV, '+
                           'SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV, '+
		           'TO_CHAR(SINT_GOSTI.DATUM,''D''),TO_CHAR(SINT_GOSTI.DATUM,''Day'') '+
                 ' ORDER BY SINT_GOSTI.OBRAT_ID, SINT_GOSTI.KATEGORIJA_ID, TO_CHAR(SINT_GOSTI.DATUM,''D'')  '
        else
          sqlZasedenost_N.SQL.Text :=
                 'SELECT SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, '+
                        'SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT, '+
                        '0.0 as TIP_PROSTOR_ID, ''                              '' as NAZIV_TP, '+
	                'SysDate as DATUM, '+
                        'TO_CHAR(SysDate,''D'') Dan, '+
                        'TO_CHAR(SysDate,''Day'') DanV_Tednu, '+
                        'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, '+
                        'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, '+
                        'SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV,0)) as Domaci '+
                  ' FROM SINT_GOSTI, KATEGORIJA, STR_MESTO '+
                 ' WHERE SINT_GOSTI.OBRAT_ID>=:ObratOd AND '+
                        'SINT_GOSTI.OBRAT_ID<=:ObratDo AND '+
                        'SINT_GOSTI.DATUM>=:OdDatum AND '+
                        'SINT_GOSTI.DATUM<=:DoDatum AND '+
                        'SINT_GOSTI.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND '+
                        'SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                 ' GROUP BY SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV, '+
                           'SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV '+
                 ' ORDER BY SINT_GOSTI.OBRAT_ID, SINT_GOSTI.KATEGORIJA_ID ';
      end
      else begin
        if cbDnevi.Checked then
          sqlZasedenost_N.SQL.Text :=
                 'SELECT SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, '+
                        '0.0 as KATEGORIJA_ID, ''                              '' as NAZIV_KAT, '+
                        '0.0 as TIP_PROSTOR_ID, ''                              '' as NAZIV_TP, '+
	                'SINT_GOSTI.DATUM, '+
                        'TO_CHAR(SysDate,''D'') Dan, '+
                        'TO_CHAR(SysDate,''Day'') DanV_Tednu, '+
                        'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, '+
                        'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, '+
                        'SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV,0)) as Domaci '+
                  ' FROM SINT_GOSTI, STR_MESTO '+
                 ' WHERE SINT_GOSTI.OBRAT_ID>=:ObratOd AND '+
                        'SINT_GOSTI.OBRAT_ID<=:ObratDo AND '+
                        'SINT_GOSTI.DATUM>=:OdDatum AND '+
                        'SINT_GOSTI.DATUM<=:DoDatum AND '+
                        'SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                 ' GROUP BY SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV, '+
		           'SINT_GOSTI.DATUM '+
                 ' ORDER BY SINT_GOSTI.OBRAT_ID, SINT_GOSTI.DATUM '
        else if cbDneviTeden.Checked then
          sqlZasedenost_N.SQL.Text :=
                 'SELECT SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, '+
                        '0.0 as KATEGORIJA_ID, ''                              '' as NAZIV_KAT, '+
                        '0.0 as TIP_PROSTOR_ID, ''                              '' as NAZIV_TP, '+
                        'SysDate as DATUM, '+
		        'TO_CHAR(SINT_GOSTI.DATUM,''D'') Dan, '+
                        'TO_CHAR(SINT_GOSTI.DATUM,''Day'') DanV_Tednu, '+
                        'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, '+
                        'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, '+
                        'SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV,0)) as Domaci '+
                  ' FROM SINT_GOSTI, STR_MESTO '+
                 ' WHERE SINT_GOSTI.OBRAT_ID>=:ObratOd AND '+
                        'SINT_GOSTI.OBRAT_ID<=:ObratDo AND '+
                        'SINT_GOSTI.DATUM>=:OdDatum AND '+
                        'SINT_GOSTI.DATUM<=:DoDatum AND '+
                        'SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                 ' GROUP BY SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV, '+
		           'TO_CHAR(SINT_GOSTI.DATUM,''D''),TO_CHAR(SINT_GOSTI.DATUM,''Day'') '+
                 ' ORDER BY SINT_GOSTI.OBRAT_ID, TO_CHAR(SINT_GOSTI.DATUM,''D'')  '
        else
          sqlZasedenost_N.SQL.Text :=
                 'SELECT SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, '+
                        '0.0 as KATEGORIJA_ID, ''                              '' as NAZIV_KAT, '+
                        '0.0 as TIP_PROSTOR_ID, ''                              '' as NAZIV_TP, '+
	                'SysDate as DATUM, '+
                        'TO_CHAR(SysDate,''D'') Dan, '+
                        'TO_CHAR(SysDate,''Day'') DanV_Tednu, '+
                        'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, '+
                        'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, '+
                        'SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV,0)) as Domaci '+
                  ' FROM SINT_GOSTI, STR_MESTO '+
                 ' WHERE SINT_GOSTI.OBRAT_ID>=:ObratOd AND '+
                        'SINT_GOSTI.OBRAT_ID<=:ObratDo AND '+
                        'SINT_GOSTI.DATUM>=:OdDatum AND '+
                        'SINT_GOSTI.DATUM<=:DoDatum AND '+
                        'SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                 ' GROUP BY SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV '+
                 ' ORDER BY SINT_GOSTI.OBRAT_ID ';
      end;
  *)


      sqlZasedenost_N.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);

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
  with dmObracun do begin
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

    sqlZasedenost_NNAZIV_OBR.Visible := cbVsiObrati.Checked;
    sqlZasedenost_NNAZIV_TP.Visible := cbTipi.Checked;
    sqlZasedenost_NDATUM.Visible := cbDnevi.Checked;
    sqlZasedenost_NDANV_TEDNU.Visible := cbDneviTeden.Checked;
    sqlZasedenost_NMESEC.Visible := cbMeseci.Checked;
    sqlZasedenost_NPovprecjeDni.Visible := (not cbDnevi.Checked) and (not cbDneviTeden.Checked) and (not cbMeseci.Checked);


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
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;
end;

procedure TfrmZasedenost_N.grdZasedenostEnter(Sender: TObject);
begin
  with dmObracun do begin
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
  DOd, DDo : TDateTime;
begin
  with dmObracun do begin
    Kapac := 0;

    try
      if cbDnevi.Checked then begin
        DOd := sqlZasedenost_NDATUM.AsDateTime;
        DDo := sqlZasedenost_NDATUM.AsDateTime;
      end
      else begin
        DOd := DatumOd;
        DDo := DatumDo;
      end;

      if cbDneviTeden.Checked then begin
        if MsSql then begin
          if cbTipi.Checked then
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                          ' and TIP_PROSTOR_ID = '+IntToStr(sqlZasedenost_NTIP_PROSTOR_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and STR(DATEPART(dw,DATUM)) = '+ sqlZasedenost_NDAN.AsString+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc')
          else if VecKategorij_prm then
            dmSQL.Query('select sum(INVERTI.KAPACITETA*INVERTI.KAPACITETA_L) as Kapaciteta from INVERTI, TIP_PROSTOR ' +
                        ' where TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(sqlZasedenost_NKATEGORIJA_ID.AsInteger)+
                          ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                          ' and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                          ' and INVERTI.OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                          ' and INVERTI.PROSTOR_ID = 0' +
                          ' and STR(DATEPART(dw,DATUM)) = '+ sqlZasedenost_NDAN.AsString+
                          ' and INVERTI.DATUM >= '+FormatSQLDate(DOd) +
                          ' and INVERTI.DATUM <= '+FormatSQLDate(DDo), 'dbRecepc')
          else
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and STR(DATEPART(dw,DATUM)) = '+ sqlZasedenost_NDAN.AsString+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc');
        end
        else begin
          if cbTipi.Checked then
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                          ' and TIP_PROSTOR_ID = '+IntToStr(sqlZasedenost_NTIP_PROSTOR_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and TO_CHAR(DATUM,''D'') = '+ sqlZasedenost_NDAN.AsString+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc')
          else if VecKategorij_prm then
            dmSQL.Query('select sum(INVERTI.KAPACITETA*INVERTI.KAPACITETA_L) as Kapaciteta from INVERTI, TIP_PROSTOR ' +
                        ' where TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(sqlZasedenost_NKATEGORIJA_ID.AsInteger)+
                          ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                          ' and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                          ' and INVERTI.OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                          ' and INVERTI.PROSTOR_ID = 0' +
                          ' and TO_CHAR(DATUM,''D'') = '+ sqlZasedenost_NDAN.AsString+
                          ' and INVERTI.DATUM >= '+FormatSQLDate(DOd) +
                          ' and INVERTI.DATUM <= '+FormatSQLDate(DDo), 'dbRecepc')
          else
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and TO_CHAR(DATUM,''D'') = '+ sqlZasedenost_NDAN.AsString+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc');
        end;
      end
      else if cbMeseci.Checked then begin
        if MsSql then begin
          if cbTipi.Checked then
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                          ' and TIP_PROSTOR_ID = '+IntToStr(sqlZasedenost_NTIP_PROSTOR_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and STR(DATEPART(MM,DATUM)) = '+ Copy(sqlZasedenost_NMESEC.AsString,1,2)+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc')
          else if VecKategorij_prm then
            dmSQL.Query('select sum(INVERTI.KAPACITETA*INVERTI.KAPACITETA_L) as Kapaciteta from INVERTI, TIP_PROSTOR ' +
                        ' where TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(sqlZasedenost_NKATEGORIJA_ID.AsInteger)+
                          ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                          ' and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                          ' and INVERTI.OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                          ' and INVERTI.PROSTOR_ID = 0' +
                          ' and STR(DATEPART(MM,DATUM)) = '+ Copy(sqlZasedenost_NMESEC.AsString,1,2)+
                          ' and INVERTI.DATUM >= '+FormatSQLDate(DOd) +
                          ' and INVERTI.DATUM <= '+FormatSQLDate(DDo), 'dbRecepc')
          else
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and STR(DATEPART(MM,DATUM)) = '+ Copy(sqlZasedenost_NMESEC.AsString,1,2)+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc');
        end
        else begin
          if cbTipi.Checked then
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                          ' and TIP_PROSTOR_ID = '+IntToStr(sqlZasedenost_NTIP_PROSTOR_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and TO_CHAR(DATUM,''MM'') = '+ Copy(sqlZasedenost_NMESEC.AsString,1,2)+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc')
          else if VecKategorij_prm then
            dmSQL.Query('select sum(INVERTI.KAPACITETA*INVERTI.KAPACITETA_L) as Kapaciteta from INVERTI, TIP_PROSTOR ' +
                        ' where TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(sqlZasedenost_NKATEGORIJA_ID.AsInteger)+
                          ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                          ' and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                          ' and INVERTI.OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                          ' and INVERTI.PROSTOR_ID = 0' +
                          ' and TO_CHAR(DATUM,''MM'') = '+ Copy(sqlZasedenost_NMESEC.AsString,1,2)+
                          ' and INVERTI.DATUM >= '+FormatSQLDate(DOd) +
                          ' and INVERTI.DATUM <= '+FormatSQLDate(DDo), 'dbRecepc')
          else
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and TO_CHAR(DATUM,''MM'') = '+ Copy(sqlZasedenost_NMESEC.AsString,1,2)+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc');
        end;
      end
      else begin
        if cbTipi.Checked then
          dmSQL.Query('select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                      ' where OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                        ' and TIP_PROSTOR_ID = '+IntToStr(sqlZasedenost_NTIP_PROSTOR_ID.AsInteger)+
                        ' and PROSTOR_ID = 0' +
                        ' and DATUM >= '+FormatSQLDate(DOd) +
                        ' and DATUM <= '+FormatSQLDate(DDo), 'dbRecepc')
        else if VecKategorij_prm then
          dmSQL.Query('select sum(INVERTI.KAPACITETA*INVERTI.KAPACITETA_L) as Kapaciteta from INVERTI, TIP_PROSTOR ' +
                      ' where TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(sqlZasedenost_NKATEGORIJA_ID.AsInteger)+
                        ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                        ' and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                        ' and INVERTI.OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                        ' and INVERTI.PROSTOR_ID = 0' +
                        ' and INVERTI.DATUM >= '+FormatSQLDate(DOd) +
                        ' and INVERTI.DATUM <= '+FormatSQLDate(DDo), 'dbRecepc')
        else
          dmSQL.Query('select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                      ' where OBRAT_ID = '+IntToStr(sqlZasedenost_NOBRAT_ID.AsInteger)+
                        ' and PROSTOR_ID = 0' +
                        ' and DATUM >= '+FormatSQLDate(DOd) +
                        ' and DATUM <= '+FormatSQLDate(DDo), 'dbRecepc');
      end;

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
  with dmObracun do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
  ActiveControl := grdZasedenost;
end;

procedure TfrmZasedenost_N.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'ZASEDENOST_NOCITVE', ImeDat) then begin
        SaveToAscii(sqlZasedenost_N,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlZasedenost_N,PotGosti_prm+'ZASEDENOST_NOCITVE.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmZasedenost_N.cbDneviTedenClick(Sender: TObject);
begin
  if cbDneviTeden.Checked then begin
    cbDnevi.Checked := False;
    cbMeseci.Checked := False;
  end;
end;

procedure TfrmZasedenost_N.cbDneviClick(Sender: TObject);
begin
  if cbDnevi.Checked then begin
    cbMeseci.Checked := False;
    cbDneviTeden.Checked := False;
  end;
end;

procedure TfrmZasedenost_N.cbMeseciClick(Sender: TObject);
begin
  if cbMeseci.Checked then begin
    cbDnevi.Checked := False;
    cbDneviTeden.Checked := False;
  end;
end;

end.
