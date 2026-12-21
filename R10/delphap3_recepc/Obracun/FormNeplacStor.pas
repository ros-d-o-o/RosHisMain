unit FormNeplacStor;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, MipsComp, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, 
  ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;


type
  TfrmNeplacStor = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    grdNeplacStor: TDBGrid;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    EditObrat: TEdit;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    SkupniZnesek: TMaskEdit;
    dsPremestitve: TDataSource;
    sqlNeplacStor: TFDQuery;
    sqlNeplacStorPRIJAVA_ID: TFloatField;
    sqlNeplacStorNAZIV: TStringField;
    sqlNeplacStorOBRAT_ID: TFloatField;
    sqlNeplacStorVRSTA_STORITVE: TFloatField;
    sqlNeplacStorSTORITEV_ID: TFloatField;
    sqlNeplacStorKOLICINA: TFloatField;
    sqlNeplacStorCENA_SIT: TFloatField;
    pnlGlava: TPanel;
    sqlNeplacStorKoliko: TFloatField;
    sqlNeplacStorCENA_VLT: TFloatField;
    sqlNeplacStorZnesek: TFloatField;
    sqlNeplacStorVALUTA_ID: TFloatField;
    sqlNeplacStorCena: TFloatField;
    Panel4: TPanel;
    FDQuery1: TFDQuery;
    sqlNeplacStorSTORITEV: TStringField;
    sqlNeplacStorDATUM: TDateTimeField;
    sqlNeplacStor_mssql: TFDQuery;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure sqlNeplacStorFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure btnTiskajClick(Sender: TObject);
    procedure sqlNeplacStorCalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ObdelajPregledNeplacanihStoritev;
  end;

var
  frmNeplacStor: TfrmNeplacStor;

implementation

uses
  DataObracun, FormQR_NeplacStor, OdjavaGlob, UnitKonvertSQL, Global_params,
  Appglob, FormStylesRcp;

{$R *.DFM}

procedure TfrmNeplacStor.ObdelajPregledNeplacanihStoritev;
begin
  with dmObracun do begin
    EditObrat.Text := NazivObrata(TekociObrat);
    DatumOd := Date;
    DatumDo := Date;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);
    sqlNeplacStor.Close;
    SkupniZnesek.Text := FormatFloat('###,###,##0.00',0);

    PostaviPregled(Self);

    ShowModal;

  end;
end;

procedure TfrmNeplacStor.PostaviPregled(Sender: TObject);
var
  ZnesekSkup : Double;

  procedure DolociZnesekSkupaj;
  begin
    with dmObracun do begin
      sqlNeplacStor.DisableControls;
      ZnesekSkup := 0;
      sqlNeplacStor.First;
      while not sqlNeplacStor.Eof do begin

        ZnesekSkup := ZnesekSkup + sqlNeplacStorZNESEK.AsFloat;

        sqlNeplacStor.Next;
      end;
      SkupniZnesek.Text := FormatFloat('###,###,##0.00',ZnesekSkup);
      sqlNeplacStor.First;
      sqlNeplacStor.EnableControls;
    end;
  end;

begin
  with dmObracun do begin

    sqlNeplacStor.Close;
    sqlNeplacStor.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlNeplacStor.Open;

    DolociZnesekSkupaj;
  end;
end;

procedure TfrmNeplacStor.EditDatumOdExit(Sender: TObject);
begin
 { with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    PostaviPregled(Self);
  end; }
end;

procedure TfrmNeplacStor.FormCreate(Sender: TObject);
begin
  if MsSql then
    sqlNeplacStor.SQL.Text := sqlNeplacStor_mssql.SQL.Text;
end;

procedure TfrmNeplacStor.EditDatumDoExit(Sender: TObject);
begin
 { with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    PostaviPregled(Self);
  end;  }
end;

procedure TfrmNeplacStor.sqlNeplacStorFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  {Accept := sqlNeplacStor['RACUN_ID_PLACILO'] = Null;}
  {Accept := sqlNeplacStorRACUN_ID_PLACILO.Value = 0;}
end;

procedure TfrmNeplacStor.btnTiskajClick(Sender: TObject);
begin
  if SporociloPotrdi('Izpis poroèila na tiskalnik?') then
    try
      if frmIzpisNeplacStor = nil then begin
        frmIzpisNeplacStor:=TfrmIzpisNeplacStor.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIzpisNeplacStor');
        Prevedi_formo(19, frmIzpisNeplacStor);
      end;

      TiskajNeplacStor;
    finally
      frmIzpisNeplacStor.Free;
      frmIzpisNeplacStor:=Nil;
    end;
end;

procedure TfrmNeplacStor.sqlNeplacStorCalcFields(DataSet: TDataSet);
begin
//    if (sqlNeplacStorOBLIKA_STORITVE.AsInteger=1) OR (sqlNeplacStorVRSTA_STORITVE.AsInteger=4) then begin
//      sqlNeplacStor['Koliko'] := Int(sqlNeplacStorDAT_KON.AsDateTime) - Int(sqlNeplacStorDAT_ZAC.AsDateTime);
//    end
//    else begin
//      sqlNeplacStor['Koliko'] := sqlNeplacStorKOLICINA.AsFloat;
//    end;

 {   if (sqlNeplacStorCENA_SIT.AsFloat = 0) AND (sqlNeplacStorCENA_VLT.AsFloat <> 0) then
      sqlNeplacStor['CENA'] := Tolarska_Cena(sqlNeplacStorCENA_SIT.AsFloat,sqlNeplacStorCENA_VLT.AsFloat,
                                            sqlNeplacStorVALUTA_ID.AsInteger,
                                            Date)
    else
      sqlNeplacStor['CENA'] :=  sqlNeplacStorCENA_SIT.AsFloat;  }

    sqlNeplacStor['Znesek'] := sqlNeplacStorKOLICINA.AsFloat *
                              sqlNeplacStorCENA_SIT.AsFloat;
                              {sqlNeplacStorCENA.AsFloat;}

end;

end.
