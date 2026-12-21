unit FormZasedenost_sobe;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, Grids, StdCtrls, Buttons, Mask, ExtCtrls, ComCtrls, DBGrids, 
  Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmZasedenost_S = class(TForm)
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
    cbTipi: TCheckBox;
    cbDnevi: TCheckBox;
    sqlZasedenost_SDATUM: TDateTimeField;
    cbDneviTeden: TCheckBox;
    sqlZasedenost_SDAN: TStringField;
    sqlZasedenost_SDANV_TEDNU: TStringField;
    sqlZasedenost_SMESEC: TStringField;
    cbMeseci: TCheckBox;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure sqlZasedenost_SCalcFields(DataSet: TDataSet);
    procedure grdZasedenostEnter(Sender: TObject);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cbDneviClick(Sender: TObject);
    procedure cbDneviTedenClick(Sender: TObject);
    procedure cbMeseciClick(Sender: TObject);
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
  DataObracun, FormQR_Zasedenost_sobe, DataSQL, AppGlob, UnitKonvertSQL, 
  Global_params, AsciiStandard, OdjavaGlob, FormStylesRcp;

{$R *.DFM}

procedure TfrmZasedenost_S.ObdelajZasedenost_sobe;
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
    with dmObracun do begin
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
    with dmObracun do begin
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

      sqlZasedenost_S.Close;

      if MsSql then
        Stavek := 'SELECT '
      else
        Stavek := 'SELECT /*+ cursor_sharing_exact */ ';

      Stavek := Stavek + 'SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, ';

      if VecKategorij_prm then
        Stavek := Stavek + 'SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT, '
      else
        Stavek := Stavek + '0.0 as KATEGORIJA_ID, ''                              '' as NAZIV_KAT, ';

      if cbTipi.Checked then
        Stavek := Stavek + 'SINT_SOBE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TP, '
      else
        Stavek := Stavek + '0.0 as TIP_PROSTOR_ID, ''                              '' as NAZIV_TP, ';

      if cbDnevi.Checked then
        Stavek := Stavek + 'SINT_SOBE.DATUM, '
      else
        Stavek := Stavek + 'SysDate as DATUM, ';

      if MsSQL then begin
        if cbDneviTeden.Checked then
          Stavek := Stavek + 'CONVERT(VARCHAR(1),Ltrim(RTrim(str(DATEPART(dw, SINT_SOBE.DATUM))))) Dan, '+
                             'CONVERT(VARCHAR(12),DATENAME(DW,SINT_SOBE.DATUM) + REPLICATE('' '',12 - LEN(DATENAME(DW,SINT_SOBE.DATUM)))) DanV_Tednu, '
        else
          Stavek := Stavek + 'CONVERT(VARCHAR(1),Ltrim(RTrim(str(DATEPART(dw, GETDATE()))))) Dan, '+
                             'CONVERT(VARCHAR(12),DATENAME(DW,GETDATE()) + REPLICATE('' '',12 - LEN(DATENAME(DW,GETDATE())))) DanV_Tednu, ';
      end
      else begin
        if cbDneviTeden.Checked then
          Stavek := Stavek + 'RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,''D''),1,1),1) Dan, '+
                             'RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,''Day''),1,12),12) DanV_Tednu, '
        else
          Stavek := Stavek + 'RPAD(SUBSTR(TO_CHAR(SysDate,''D''),1,1),1) Dan, '+
                             'RPAD(SUBSTR(TO_CHAR(SysDate,''Day''),1,12),12) DanV_Tednu, ';
      end;

      if MsSQL then begin
        if cbMeseci.Checked then
          Stavek := Stavek + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,SINT_SOBE.DATUM))),2)+''-''+DATENAME(month,SINT_SOBE.DATUM),1,6)) as Mesec, '
        else
          Stavek := Stavek + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,GETDATE()))),2)+''-''+DATENAME(month,GETDATE()),1,6)) as Mesec, ';
      end
      else begin
        if cbMeseci.Checked then
          Stavek := Stavek + 'RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,''MM'')||''-''||TO_CHAR(SINT_SOBE.DATUM,''MON''),1,6),6) as Mesec, '
        else
          Stavek := Stavek + 'RPAD(SUBSTR(TO_CHAR(SysDate,''MM'')||''-''||TO_CHAR(SysDate,''MON''),1,6),6) as Mesec, ';
      end;

      Stavek := Stavek + 'SUM(SINT_SOBE.ZASEDENE_SOBE) as StevZasedenih '+
                   ' FROM SINT_SOBE, STR_MESTO ';

      if VecKategorij_prm then
        Stavek := Stavek + ', KATEGORIJA ';

      if cbTipi.Checked then
        Stavek := Stavek + ', TIP_PROSTOR ';

      Stavek := Stavek + ' WHERE SINT_SOBE.OBRAT_ID>=:ObratOd AND '+
                                'SINT_SOBE.OBRAT_ID<=:ObratDo AND '+
                                'SINT_SOBE.DATUM>=:OdDatum AND '+
                                'SINT_SOBE.DATUM<=:DoDatum AND ';

      if VecKategorij_prm then
        Stavek := Stavek + 'SINT_SOBE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND ';

      if cbTipi.Checked then
        Stavek := Stavek + 'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '+
                           'SINT_SOBE.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND ';

      Stavek := Stavek + 'SINT_SOBE.OBRAT_ID = STR_MESTO.STR_MESTO_ID ';


      Stavek := Stavek + ' GROUP BY SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV ';

      if VecKategorij_prm then
        Stavek := Stavek + ', SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV ';

      if cbTipi.Checked then
        Stavek := Stavek + ', SINT_SOBE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV ';

      if cbDnevi.Checked then
        Stavek := Stavek + ', SINT_SOBE.DATUM ';

      if cbDneviTeden.Checked then begin
        if MsSQL then
          Stavek := Stavek + ', CONVERT(VARCHAR(1),Ltrim(RTrim(str(DATEPART(dw, SINT_SOBE.DATUM))))), CONVERT(VARCHAR(12),DATENAME(DW,SINT_SOBE.DATUM) + REPLICATE('' '',12 - LEN(DATENAME(DW,SINT_SOBE.DATUM)))) '
        else
          Stavek := Stavek + ', RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,''D''),1,1),1), RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,''Day''),1,12),12) ';
      end;

      if cbMeseci.Checked then begin
        if MsSQL then
          Stavek := Stavek + ', CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,SINT_SOBE.DATUM))),2)+''-''+DATENAME(month,SINT_SOBE.DATUM),1,6)) '
        else
          Stavek := Stavek + ', RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,''MM'')||''-''||TO_CHAR(SINT_SOBE.DATUM,''MON''),1,6),6) ';
      end;

      Stavek := Stavek + ' ORDER BY SINT_SOBE.OBRAT_ID ';

      if VecKategorij_prm then
        Stavek := Stavek + ', SINT_SOBE.KATEGORIJA_ID ';

      if cbDnevi.Checked then
        Stavek := Stavek + ', SINT_SOBE.DATUM ';

      if cbDneviTeden.Checked then begin
        if MsSQL then
          Stavek := Stavek + ', CONVERT(VARCHAR(1),Ltrim(RTrim(str(DATEPART(dw, SINT_SOBE.DATUM))))) '
        else
          Stavek := Stavek + ', RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,''D''),1,1),1) ';
      end;

      if cbMeseci.Checked then begin
        if MsSQL then
          Stavek := Stavek + ', CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,SINT_SOBE.DATUM))),2)+''-''+DATENAME(month,SINT_SOBE.DATUM),1,6)) '
        else
          Stavek := Stavek + ', RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,''MM'')||''-''||TO_CHAR(SINT_SOBE.DATUM,''MON''),1,6),6) ';
      end;

      if cbTipi.Checked then
        Stavek := Stavek + ', SINT_SOBE.TIP_PROSTOR_ID';



 (*   if cbTipi.Checked then begin
        if cbDnevi.Checked then
          sqlZasedenost_S.SQL.Text :=
                 'SELECT SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, '+
                        'SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT, '+
                        'SINT_SOBE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TP, '+
                        'SINT_SOBE.DATUM, '+
                        'SUM(SINT_SOBE.ZASEDENE_SOBE) as StevZasedenih '+
                  ' FROM SINT_SOBE, KATEGORIJA, TIP_PROSTOR, STR_MESTO '+
                  ' WHERE SINT_SOBE.OBRAT_ID>=:ObratOd AND '+
                        'SINT_SOBE.OBRAT_ID<=:ObratDo AND '+
                        'SINT_SOBE.DATUM>=:OdDatum AND '+
                        'SINT_SOBE.DATUM<=:DoDatum AND '+
                        'SINT_SOBE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND '+
                        'SINT_SOBE.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
                        'SINT_SOBE.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND '+
                        'TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                 ' GROUP BY SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV, '+
                         'SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV, '+
                         'SINT_SOBE.DATUM, '+
                         'SINT_SOBE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV '+
                 ' ORDER BY SINT_SOBE.OBRAT_ID,SINT_SOBE.KATEGORIJA_ID,SINT_SOBE.DATUM,SINT_SOBE.TIP_PROSTOR_ID '
        else
          sqlZasedenost_S.SQL.Text :=
                 'SELECT SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, '+
                        'SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT, '+
                        'SINT_SOBE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TP, '+
	                'SysDate as DATUM, '+
                        'SUM(SINT_SOBE.ZASEDENE_SOBE) as StevZasedenih '+
                  ' FROM SINT_SOBE, KATEGORIJA, TIP_PROSTOR, STR_MESTO '+
                  ' WHERE SINT_SOBE.OBRAT_ID>=:ObratOd AND '+
                        'SINT_SOBE.OBRAT_ID<=:ObratDo AND '+
                        'SINT_SOBE.DATUM>=:OdDatum AND '+
                        'SINT_SOBE.DATUM<=:DoDatum AND '+
                        'SINT_SOBE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND '+
                        'SINT_SOBE.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
                        'SINT_SOBE.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND '+
                        'TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                 ' GROUP BY SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV, '+
                         'SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV, '+
                         'SINT_SOBE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV '+
                 ' ORDER BY SINT_SOBE.OBRAT_ID,SINT_SOBE.KATEGORIJA_ID,SINT_SOBE.TIP_PROSTOR_ID ';
      end
      else begin
        if cbDnevi.Checked then
          sqlZasedenost_S.SQL.Text :=
                 'SELECT SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, '+
                        'SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT, '+
                        '0.0 as TIP_PROSTOR_ID, ''                              '' as NAZIV_TP, '+
                        'SINT_SOBE.DATUM, '+
                        'SUM(SINT_SOBE.ZASEDENE_SOBE) as StevZasedenih '+
                  ' FROM SINT_SOBE, KATEGORIJA, STR_MESTO '+
                  ' WHERE SINT_SOBE.OBRAT_ID>=:ObratOd AND '+
                        'SINT_SOBE.OBRAT_ID<=:ObratDo AND '+
                        'SINT_SOBE.DATUM>=:OdDatum AND '+
                        'SINT_SOBE.DATUM<=:DoDatum AND '+
                        'SINT_SOBE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND '+
                        'SINT_SOBE.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                 ' GROUP BY SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV, '+
                         'SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV, '+
                         'SINT_SOBE.DATUM '+
                 ' ORDER BY SINT_SOBE.OBRAT_ID,SINT_SOBE.KATEGORIJA_ID,SINT_SOBE.DATUM '
        else
          sqlZasedenost_S.SQL.Text :=
                 'SELECT SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR, '+
                        'SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT, '+
                        '0.0 as TIP_PROSTOR_ID, ''                              '' as NAZIV_TP, '+
	                'SysDate as DATUM, '+
                        'SUM(SINT_SOBE.ZASEDENE_SOBE) as StevZasedenih '+
                  ' FROM SINT_SOBE, KATEGORIJA, STR_MESTO '+
                  ' WHERE SINT_SOBE.OBRAT_ID>=:ObratOd AND '+
                        'SINT_SOBE.OBRAT_ID<=:ObratDo AND '+
                        'SINT_SOBE.DATUM>=:OdDatum AND '+
                        'SINT_SOBE.DATUM<=:DoDatum AND '+
                        'SINT_SOBE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND '+
                        'SINT_SOBE.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                 ' GROUP BY SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV, '+
                         'SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV '+
                 ' ORDER BY SINT_SOBE.OBRAT_ID,SINT_SOBE.KATEGORIJA_ID ';
      end;

      sqlZasedenost_S.SQL.Text := KonvertSQL.Prevedi_SQL(sqlZasedenost_S.SQL.Text); *)

      sqlZasedenost_S.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);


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
  with dmObracun do begin
    SkupSob := 0;
    SkupP := 0;
    SkupProc := 0;

    Skup_sobe.Text := IntToStr(0);
    Skup_P.Text := IntToStr(0);
    Skup_N.Text := IntToStr(0);
    Skup_Proc.Text := IntToStr(0);

    ObdelajZasedenost;

    sqlZasedenost_SNAZIV_OBR.Visible := cbVsiObrati.Checked;
    sqlZasedenost_SNAZIV_TP.Visible := cbTipi.Checked;
    sqlZasedenost_SDATUM.Visible := cbDnevi.Checked;
    sqlZasedenost_SDANV_TEDNU.Visible := cbDneviTeden.Checked;
    sqlZasedenost_SMESEC.Visible := cbMeseci.Checked;


    Skup_sobe.Text := IntToStr(SkupSob);
    Skup_P.Text := IntToStr(SkupP);
    Skup_N.Text := IntToStr(SkupSob-SkupP);
    Skup_Proc.Text := FormatFloat('####0.00',SkupProc);
  end;
end;

procedure TfrmZasedenost_S.EditDatumExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;
end;

procedure TfrmZasedenost_S.grdZasedenostEnter(Sender: TObject);
begin
  with dmObracun do begin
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
  DOd, DDo : TDateTime;
begin
  with dmObracun do begin
    Kapac := 0;

    try
      if cbDnevi.Checked then begin
        DOd := sqlZasedenost_SDATUM.AsDateTime;
        DDo := sqlZasedenost_SDATUM.AsDateTime;
      end
      else begin
        DOd := DatumOd;
        DDo := DatumDo;
      end;

      if cbDneviTeden.Checked then begin
        if MsSql then begin
          if cbTipi.Checked then
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                          ' and TIP_PROSTOR_ID = '+IntToStr(sqlZasedenost_STIP_PROSTOR_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and STR(DATEPART(dw,DATUM)) = '+ sqlZasedenost_SDAN.AsString+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc')
          else if VecKategorij_prm then
            dmSQL.Query('select sum(INVERTI.KAPACITETA) as Kapaciteta from INVERTI, TIP_PROSTOR ' +
                        ' where TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(sqlZasedenost_SKATEGORIJA_ID.AsInteger)+
                          ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                          ' and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                          ' and INVERTI.OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                          ' and INVERTI.PROSTOR_ID = 0' +
                          ' and STR(DATEPART(dw,DATUM)) = '+ sqlZasedenost_SDAN.AsString+
                          ' and INVERTI.DATUM >= '+FormatSQLDate(DOd) +
                          ' and INVERTI.DATUM <= '+FormatSQLDate(DDo), 'dbRecepc')
          else
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and STR(DATEPART(dw,DATUM)) = '+ sqlZasedenost_SDAN.AsString+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc');
        end
        else begin
          if cbTipi.Checked then
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                          ' and TIP_PROSTOR_ID = '+IntToStr(sqlZasedenost_STIP_PROSTOR_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and TO_CHAR(DATUM,''D'') = '+ sqlZasedenost_SDAN.AsString+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc')
          else if VecKategorij_prm then
            dmSQL.Query('select sum(INVERTI.KAPACITETA) as Kapaciteta from INVERTI, TIP_PROSTOR ' +
                        ' where TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(sqlZasedenost_SKATEGORIJA_ID.AsInteger)+
                          ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                          ' and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                          ' and INVERTI.OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                          ' and INVERTI.PROSTOR_ID = 0' +
                          ' and TO_CHAR(DATUM,''D'') = '+ sqlZasedenost_SDAN.AsString+
                          ' and INVERTI.DATUM >= '+FormatSQLDate(DOd) +
                          ' and INVERTI.DATUM <= '+FormatSQLDate(DDo), 'dbRecepc')
          else
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and TO_CHAR(DATUM,''D'') = '+ sqlZasedenost_SDAN.AsString+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc');
        end;
      end
      else if cbMeseci.Checked then begin
        if MsSql then begin
          if cbTipi.Checked then
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                          ' and TIP_PROSTOR_ID = '+IntToStr(sqlZasedenost_STIP_PROSTOR_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and STR(DATEPART(MM,DATUM)) = '+ Copy(sqlZasedenost_SMESEC.AsString,1,2)+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc')
          else if VecKategorij_prm then
            dmSQL.Query('select sum(INVERTI.KAPACITETA) as Kapaciteta from INVERTI, TIP_PROSTOR ' +
                        ' where TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(sqlZasedenost_SKATEGORIJA_ID.AsInteger)+
                          ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                          ' and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                          ' and INVERTI.OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                          ' and INVERTI.PROSTOR_ID = 0' +
                          ' and STR(DATEPART(MM,DATUM)) = '+ Copy(sqlZasedenost_SMESEC.AsString,1,2)+
                          ' and INVERTI.DATUM >= '+FormatSQLDate(DOd) +
                          ' and INVERTI.DATUM <= '+FormatSQLDate(DDo), 'dbRecepc')
          else
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and STR(DATEPART(MM,DATUM)) = '+ Copy(sqlZasedenost_SMESEC.AsString,1,2)+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc');
        end
        else begin
          if cbTipi.Checked then
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                          ' and TIP_PROSTOR_ID = '+IntToStr(sqlZasedenost_STIP_PROSTOR_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and TO_CHAR(DATUM,''MM'') = '+ Copy(sqlZasedenost_SMESEC.AsString,1,2)+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc')
          else if VecKategorij_prm then
            dmSQL.Query('select sum(INVERTI.KAPACITETA) as Kapaciteta from INVERTI, TIP_PROSTOR ' +
                        ' where TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(sqlZasedenost_SKATEGORIJA_ID.AsInteger)+
                          ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                          ' and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                          ' and INVERTI.OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                          ' and INVERTI.PROSTOR_ID = 0' +
                          ' and TO_CHAR(DATUM,''MM'') = '+ Copy(sqlZasedenost_SMESEC.AsString,1,2)+
                          ' and INVERTI.DATUM >= '+FormatSQLDate(DOd) +
                          ' and INVERTI.DATUM <= '+FormatSQLDate(DDo), 'dbRecepc')
          else
            dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                        ' where OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                          ' and PROSTOR_ID = 0' +
                          ' and TO_CHAR(DATUM,''MM'') = '+ Copy(sqlZasedenost_SMESEC.AsString,1,2)+
                          ' and DATUM >= '+FormatSQLDate(DOd) +
                          ' and DATUM <= '+FormatSQLDate(DDo)), 'dbRecepc');
        end;
      end
      else begin
        if cbTipi.Checked then
          dmSQL.Query('select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                      ' where OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                        ' and TIP_PROSTOR_ID = '+IntToStr(sqlZasedenost_STIP_PROSTOR_ID.AsInteger)+
                        ' and PROSTOR_ID = 0' +
                        ' and DATUM >= '+FormatSQLDate(DOd) +
                        ' and DATUM <= '+FormatSQLDate(DDo), 'dbRecepc')
        else if VecKategorij_prm then
          dmSQL.Query('select sum(INVERTI.KAPACITETA) as Kapaciteta from INVERTI, TIP_PROSTOR ' +
                      ' where TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(sqlZasedenost_SKATEGORIJA_ID.AsInteger)+
                        ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                        ' and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                        ' and INVERTI.OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                        ' and INVERTI.PROSTOR_ID = 0' +
                        ' and INVERTI.DATUM >= '+FormatSQLDate(DOd) +
                        ' and INVERTI.DATUM <= '+FormatSQLDate(DDo), 'dbRecepc')
        else
          dmSQL.Query('select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                      ' where OBRAT_ID = '+IntToStr(sqlZasedenost_SOBRAT_ID.AsInteger)+
                        ' and PROSTOR_ID = 0' +
                        ' and DATUM >= '+FormatSQLDate(DOd) +
                        ' and DATUM <= '+FormatSQLDate(DDo), 'dbRecepc');
      end;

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
  with dmObracun do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
  ActiveControl := grdZasedenost;
end;

procedure TfrmZasedenost_S.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'ZASEDENOST_SOBE', ImeDat) then begin
        SaveToAscii(sqlZasedenost_S,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlZasedenost_S,PotGosti_prm+'ZASEDENOST_SOBE.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmZasedenost_S.cbDneviClick(Sender: TObject);
begin
  if cbDnevi.Checked then begin
    cbMeseci.Checked := False;
    cbDneviTeden.Checked := False;
  end;
end;

procedure TfrmZasedenost_S.cbDneviTedenClick(Sender: TObject);
begin
  if cbDneviTeden.Checked then begin
    cbDnevi.Checked := False;
    cbMeseci.Checked := False;
  end;
end;

procedure TfrmZasedenost_S.cbMeseciClick(Sender: TObject);
begin
  if cbMeseci.Checked then begin
    cbDnevi.Checked := False;
    cbDneviTeden.Checked := False;
  end;
end;

end.
