unit FormStat_ProstoriStoritve;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Mask, StdCtrls, ExtCtrls, ComCtrls, Db, Grids, DBCGrids, DBCtrls, 
  //mxgrid, mxpivsrc, mxDB, mxstore, mxtables, mxcommon,
  Buttons, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;


type
  TfrmStat_ProstoriStoritve = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    EditObrat: TEdit;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    sqlStat_ProstStor: TFDQuery;
    {
    dcStat_ProstStor: TDecisionCube;
    dsStat_ProstStor: TDecisionSource;
    DecisionPivot1: TDecisionPivot;
    DecisionGrid1: TDecisionGrid;
    }
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    sqlStat_ProstStorNAZIV_TIPA: TStringField;
    sqlStat_ProstStorNAZIV_STOR: TStringField;
    sqlStat_ProstStorDATUM: TDateTimeField;
    sqlStat_ProstStorNOCITVE: TFloatField;
    sqlStat_ProstStorNOCITVE_D: TFloatField;
    sqlStat_ProstStorNOCITVE_T: TFloatField;
    sqlStat_ProstStorGOSTI: TFloatField;
    sqlStat_ProstStorGOSTI_D: TFloatField;
    sqlStat_ProstStorGOSTI_T: TFloatField;
    sqlStat_ProstStorTIP_PROSTOR_ID: TFloatField;
    sqlStat_ProstStorBIVANJE_ID: TFloatField;
    btnExcel_sum: TBitBtn;
    sqlExcel: TFDQuery;
    sqlExcelDATUM: TDateTimeField;
    sqlExcelBIVANJE_ID: TFloatField;
    sqlExcelNAZIV_STOR: TStringField;
    sqlExcelNOCITVE: TFloatField;
    sqlExcel_osn: TFDQuery;
    sqlExcelTIP_PROSTOR_ID: TFloatField;
    sqlExcelNAZIV_TIPA: TStringField;
    btnExcel_dan: TBitBtn;
    Panel4: TPanel;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure DecisionGrid1Enter(Sender: TObject);
    procedure btnExcel_sumClick(Sender: TObject);
    procedure btnExcel_danClick(Sender: TObject);
  private
    { Private declarations }
    procedure PostaviPregled;
    procedure SaveToExcel(cds:TDataSet;AsciiName:string;NewFile,Glava:Boolean);
  public
    { Public declarations }
    procedure ObdelajStatistiko_ProstoriStoritve;
  end;

var
  frmStat_ProstoriStoritve: TfrmStat_ProstoriStoritve;

implementation

uses
  DataObracun, Global_params, AsciiStandard, OdjavaGlob, DataSQL, AppGlob, 
  UnitKonvertSQL, FormStylesRcp;

{$R *.DFM}

procedure TfrmStat_ProstoriStoritve.ObdelajStatistiko_ProstoriStoritve;
begin
  with dmObracun do begin
    EditObrat.Text := NazivObrata(TekociObrat);
    DatumOd := Date-1;
    DatumDo := Date-1;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    ActiveControl := EditDatumOd;
    try
      PostaviPregled;
    except
    end;

    ShowModal;

    if sqlStat_ProstStor.Active = true then
      sqlStat_ProstStor.Close;
  end;
end;

procedure TfrmStat_ProstoriStoritve.PostaviPregled;
begin
  with dmObracun do begin
    sqlStat_ProstStor.Close;
    sqlStat_ProstStor.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlStat_ProstStor.paramByName('OdDatum').AsDateTime:=DatumOd;
    sqlStat_ProstStor.paramByName('DoDatum').AsDateTime:=DatumDo;
    sqlStat_ProstStor.Open;
  end;
end;

procedure TfrmStat_ProstoriStoritve.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmStat_ProstoriStoritve.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmStat_ProstoriStoritve.DecisionGrid1Enter(Sender: TObject);
begin
  PostaviPregled;
end;

{
SELECT A.DATUM,A.BIVANJE_ID,A.NAZIV_STOR,B.NOCITVE
FROM
(
SELECT DATUM, BIVANJE_ID, NAZIV_STOR
FROM
(
SELECT DISTINCT DATUM FROM INVERTI WHERE TIP_PROSTOR_ID=1
   AND DATUM>=:OdDatum
   AND DATUM<=:DoDatum
) D,
(
SELECT DISTINCT SINT_GOSTI.BIVANJE_ID, STORITEV.NAZIV as NAZIV_STOR
FROM SINT_GOSTI, STORITEV
WHERE SINT_GOSTI.OBRAT_ID=:Obrat AND
      SINT_GOSTI.DATUM>=:OdDatum AND
      SINT_GOSTI.DATUM<=:DoDatum AND
      SINT_GOSTI.BIVANJE_ID = STORITEV.STORITEV_ID(+) and
      STORITEV.VRSTA_STORITVE(+) = 3
) S
) A,
(
SELECT BIVANJE_ID, NAZIV_STOR, DATUM, SUM(NOCITVE) NOCITVE
FROM (
SELECT SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TIPA,
       SINT_GOSTI.BIVANJE_ID, STORITEV.NAZIV as NAZIV_STOR,
       SINT_GOSTI.DATUM,
       SUM(SINT_GOSTI.STEV_NOCITEV) as NOCITVE,
       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV,0)) as NOCITVE_D,
       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,0,SINT_GOSTI.STEV_NOCITEV)) as NOCITVE_T,
       SUM(SINT_GOSTI.STEV_PRIJAV) as GOSTI,
       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_PRIJAV,0)) as GOSTI_D,
       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,0,SINT_GOSTI.STEV_PRIJAV)) as GOSTI_T
FROM SINT_GOSTI, TIP_PROSTOR, STORITEV
WHERE SINT_GOSTI.OBRAT_ID=:Obrat AND
      SINT_GOSTI.DATUM>=:OdDatum AND
      SINT_GOSTI.DATUM<=:DoDatum AND
      SINT_GOSTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND
      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND
      SINT_GOSTI.BIVANJE_ID = STORITEV.STORITEV_ID(+) and
      STORITEV.VRSTA_STORITVE(+) = 3
GROUP BY SINT_GOSTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,
         SINT_GOSTI.BIVANJE_ID,STORITEV.NAZIV,SINT_GOSTI.DATUM
)
GROUP BY BIVANJE_ID, NAZIV_STOR, DATUM
) B
WHERE A.DATUM = B.DATUM(+)
  AND A.BIVANJE_ID = B.BIVANJE_ID(+)
ORDER BY BIVANJE_ID,DATUM
}


procedure TfrmStat_ProstoriStoritve.SaveToExcel(cds:TDataSet;AsciiName:string;NewFile,Glava:Boolean);
var s:string;
    i:integer;
    AsciiFile:TextFile;
    CurrB_id : Integer;

  function CurrId_OK : boolean;
  begin
  {
    if dsStat_ProstStor.GetState(0) = dmOpen then
      Result := CurrB_id = sqlExcelTIP_PROSTOR_ID.AsInteger
    else
      Result := CurrB_id = sqlExcelBIVANJE_ID.AsInteger;
  }
  end;

begin
  AssignFile(AsciiFile,AsciiName);
  If NewFile then Rewrite(AsciiFile);
  system.Reset(AsciiFile);
  system.Append(AsciiFile);
//imena polj v prvo vrstico
  s:='';
  If NewFile AND Glava then begin

    dmSql.Query('SELECT DISTINCT DATUM FROM INVERTI '+
                ' WHERE TIP_PROSTOR_ID=1 '+
                  ' AND DATUM>='+FormatSQLDate(dmObracun.DatumOd) +
                  ' AND DATUM<='+FormatSQLDate(dmObracun.DatumDo) +
                  ' order by DATUM','DBRECEPC');
    s:=s+TextQualifier+''+TextQualifier+Delimiter;
    s:=s+TextQualifier+''+TextQualifier+Delimiter;
    while not dmSQL.SQL.EOF do begin

      s:=s+TextQualifier+DateToStr(dmSQL.SQL.FieldByName('DATUM').AsDateTime)+TextQualifier+Delimiter;

      dmSQL.SQL.Next;
    end;

    s:=copy(s,1,length(s)-1)+#13+#10; //odreži zadnji Delimiter in dodaj CR LF
    Write(AsciiFile,s);
  end;

//vrstice
  with dmObracun do begin
    sqlExcel.Close;
    {
    if dsStat_ProstStor.GetState(0) = dmOpen then begin
      sqlExcel.SQL.Text := 'SELECT DATUM,'+
                                  'TIP_PROSTOR_ID, NAZIV_TIPA,'+
                                  '0.0 as BIVANJE_ID, ''                              '' as NAZIV_STOR, '+
                                  //'BIVANJE_ID, NAZIV_STOR,'+
                                  'sum(NOCITVE) NOCITVE '+
                            'from ( '+
                            sqlExcel_osn.SQL.Text +
                            ') group by DATUM '+
                                      ',TIP_PROSTOR_ID, NAZIV_TIPA '+
                                      //',BIVANJE_ID, NAZIV_STOR '+
                            ' order by '+
                                      'NAZIV_TIPA, '+
                                      //'NAZIV_STOR, '+
                                      'DATUM'
    end
    else begin
      sqlExcel.SQL.Text := 'SELECT DATUM,'+
                                  //'TIP_PROSTOR_ID, NAZIV_TIPA,'+
                                  '0.0 as TIP_PROSTOR_ID, ''                              '' as NAZIV_TIPA, '+
                                  'BIVANJE_ID, NAZIV_STOR,'+
                                  'sum(NOCITVE) NOCITVE '+
                            'from ( '+
                            sqlExcel_osn.SQL.Text +
                            ') group by DATUM '+
                                      //',TIP_PROSTOR_ID, NAZIV_TIPA '+
                                      ',BIVANJE_ID, NAZIV_STOR '+
                            ' order by '+
                                      //'TIP_PROSTOR_ID, '+
                                      'NAZIV_STOR, '+
                                      'DATUM';
    end;

    sqlExcel.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlExcel.paramByName('OdDatum').AsDateTime:=DatumOd;
    sqlExcel.paramByName('DoDatum').AsDateTime:=DatumDo;
    sqlExcel.Open;
    }
  end;

  while not sqlExcel.Eof do begin
  {
    if dsStat_ProstStor.GetState(0) = dmOpen then
      CurrB_id := sqlExcelTIP_PROSTOR_ID.AsInteger
    else
      CurrB_id := sqlExcelBIVANJE_ID.AsInteger;
    s:='';
    if dsStat_ProstStor.GetState(0) = dmOpen then begin
      s:=s+TextQualifier+sqlExcelTIP_PROSTOR_ID.AsString+TextQualifier+Delimiter;
      s:=s+TextQualifier+sqlExcelNAZIV_TIPA.AsString+TextQualifier+Delimiter;
    end
    else begin
      s:=s+TextQualifier+sqlExcelBIVANJE_ID.AsString+TextQualifier+Delimiter;
      s:=s+TextQualifier+sqlExcelNAZIV_STOR.AsString+TextQualifier+Delimiter;
    end;
   }
    while (not sqlExcel.Eof) AND CurrId_OK do begin

      s:=s+TextQualifier+sqlExcelNOCITVE.AsString+TextQualifier+Delimiter;

      sqlExcel.Next;
    end;
    s:=copy(s,1,length(s)-1)+#13+#10; //odreži zadnji Delimiter in dodaj CR LF
    Write(AsciiFile,s);
  end;
  Flush(AsciiFile);
  CloseFile(AsciiFile);
  sqlExcel.Close;
end;


procedure TfrmStat_ProstoriStoritve.btnExcel_sumClick(Sender: TObject);
var
  ImeDat : string;
begin
{
  try
    with dmObracun do begin
      sqlExcel.Close;
      if dsStat_ProstStor.GetState(0) = dmOpen then begin
        sqlExcel.SQL.Text := KonvertSQL.Prevedi_SQL(
                             'SELECT sysdate as DATUM, '+
                                    'TIP_PROSTOR_ID, NAZIV_TIPA,'+
                                    '0.0 as BIVANJE_ID, ''                              '' as NAZIV_STOR, '+
                                    'sum(NOCITVE) NOCITVE '+
                              'from ( '+
                              sqlExcel_osn.SQL.Text +
                              ') group by TIP_PROSTOR_ID, NAZIV_TIPA '+
                              ' order by NAZIV_TIPA');

        sqlExcelDATUM.Visible := false;
        sqlExcelBIVANJE_ID.Visible := false;
        sqlExcelNAZIV_STOR.Visible := false;
        sqlExcelTIP_PROSTOR_ID.Visible := true;
        sqlExcelNAZIV_TIPA.Visible := true;
      end
      else begin
        sqlExcel.SQL.Text := KonvertSQL.Prevedi_SQL(
                             'SELECT sysdate as DATUM, '+
                                    '0.0 as TIP_PROSTOR_ID, ''                              '' as NAZIV_TIPA, '+
                                    'BIVANJE_ID, NAZIV_STOR,'+
                                    'sum(NOCITVE) NOCITVE '+
                              'from ( '+
                              sqlExcel_osn.SQL.Text +
                              ') group by BIVANJE_ID, NAZIV_STOR '+
                              ' order by NAZIV_STOR');

        sqlExcelDATUM.Visible := false;
        sqlExcelBIVANJE_ID.Visible := true;
        sqlExcelNAZIV_STOR.Visible := true;
        sqlExcelTIP_PROSTOR_ID.Visible := false;
        sqlExcelNAZIV_TIPA.Visible := false;
      end;

      sqlExcel.paramByName('Obrat').AsInteger:=TekociObrat;
      sqlExcel.paramByName('OdDatum').AsDateTime:=DatumOd;
      sqlExcel.paramByName('DoDatum').AsDateTime:=DatumDo;
      sqlExcel.Open;

    end;

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'PROSTORI_STORITVE', ImeDat) then begin
        SaveToAscii(sqlExcel,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlExcel,PotGosti_prm+'PROSTORI_STORITVE.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

    sqlExcel.Close;

  except
  end;
  }
end;

procedure TfrmStat_ProstoriStoritve.btnExcel_danClick(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'PROSTORI_STORITVE', ImeDat) then begin
        SaveToExcel(sqlStat_ProstStor,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToExcel(sqlStat_ProstStor,PotGosti_prm+'PROSTORI_STORITVE.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
