unit FormRealizacija_kreditor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, MipsComp, 
  Wwdbigrd, Wwdbgrid, Wwdatsrc, Wwquery, wwdblook, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Mask;

type
  TfrmRealizacija_kreditor = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    pnlGlava: TPanel;
    Label1: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    pnlSkupaj: TPanel;
    edOdKred: TEdit;
    Label3: TLabel;
    NazivOdKred: TEdit;
    Label6: TLabel;
    Label7: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    Label2: TLabel;
    SkupPromet: TMaskEdit;
    SkupPopust: TMaskEdit;
    SkupGostov: TEdit;
    SkupNocitev: TEdit;
    Label8: TLabel;
    Label9: TLabel;
    rgOblika: TRadioGroup;
    SkupProcPop: TMaskEdit;
    SkupPovpProm: TMaskEdit;
    sqlReal_Kreditor: TFDQuery;
    dsReal_Kreditor: TwwDataSource;
    grdReal_Kreditor: TwwDBGrid;
    sqlReal_KreditorSKUPINA: TStringField;
    sqlReal_KreditorSTORITEV_ID: TFloatField;
    sqlReal_KreditorSTORITEV: TStringField;
    sqlReal_KreditorDAVEK_PROC: TFloatField;
    sqlReal_KreditorCENA_SIT: TFloatField;
    sqlReal_KreditorCENA_VLT: TFloatField;
    sqlReal_KreditorNOCITEV: TFloatField;
    sqlReal_KreditorCena: TFloatField;
    sqlReal_KreditorOsnova: TFloatField;
    sqlReal_KreditorDavek: TFloatField;
    sqlReal_KreditorZnesek: TFloatField;
    sqlReal_KreditorKOLIKO: TFloatField;
    sqlReal_KreditorKolicina: TFloatField;
    sqlReal_KreditorVALUTA_ID: TFloatField;
    sqlReal_KreditorVRSTA_STORITVE: TFloatField;
    sqlReal_KreditorVRSTASTORITVE: TStringField;
    sqlReal_KreditorSKUPINA_ID: TFloatField;
    sqlReal_MS: TFDQuery;
    sqlDrzava: TFDQuery;
    sqlDrzavaNAZIV: TStringField;
    sqlDrzavaOZNAKA: TStringField;
    sqlDrzavaDRZAVA_ID: TFloatField;
    sqlDrzavaPRIVZET_JEZIK_SK: TFloatField;
    sqlDrzavaVALUTA_ID: TFloatField;
    sqlDrzavaDRZAVA_ID_SURS: TFloatField;
    sqlDrzavaNAZIV_SURS: TStringField;
    sqlDrzavaTITULA_M: TStringField;
    sqlDrzavaTITULA_Z: TStringField;
    sqlDrzavaNAGOVOR_M: TStringField;
    sqlDrzavaNAGOVOR_Z: TStringField;
    sqlDrzavaNARODNOST: TStringField;
    Label15: TLabel;
    rgDrzava: TRadioGroup;
    Label16: TLabel;
    cmbDrzava: TwwDBLookupCombo;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnTiskajClick(Sender: TObject);
    procedure sqlReal_KreditorCalcFields(DataSet: TDataSet);
    procedure grdReal_KreditorEnter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure rgDrzavaClick(Sender: TObject);
    procedure cmbDrzavaChange(Sender: TObject);
  private
    { Private declarations }
    OdKreditor,DoKreditor : LongInt;
    S_Gostov,S_Nocitev : LongInt;
    S_Promet,S_Popust,S_ProcPop,S_PovpProm,
    S_H,S_D,S_TT : Double;
    Drzava : Integer;

    procedure PostaviPregled;
  public
    { Public declarations }
    procedure ObdelajRealizacijoKreditorjev;
  end;

var
  frmRealizacija_kreditor: TfrmRealizacija_kreditor;

implementation

uses
  DataObracun, DataSQL, UnitListeREC, UnitKonvertSQL, Global_params, 
  FormQR_Realizacija_kreditor, AppGlob;

{$R *.DFM}

procedure TfrmRealizacija_kreditor.ObdelajRealizacijoKreditorjev;
var
  D : TDateTime;

  procedure InitOdDoKreditor;
  begin
    OdKreditor := 0;
    DoKreditor := 0;
    edOdKred.Text := '';
    edDoKred.Text := '';
    NazivOdKred.Text := '';
    NazivDoKred.Text := '';

   { try
      dmSQL.Query('select PARTNER_ID,NAZIV from PARTNER where PARTNER_ID = ' +
                  '(select Min(PARTNER_ID) from PARTNER where TIP_PARTNER<10)', 'dbRecepc');
      if not dmSQL.Prazno then begin
        OdKreditor := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        edOdKred.Text := IntToStr(OdKreditor);
        NazivOdKred.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
      end;
    except
    end;

    try
      dmSQL.Query('select PARTNER_ID,NAZIV from PARTNER where PARTNER_ID = ' +
                  '(select Max(PARTNER_ID) from PARTNER where TIP_PARTNER<10)', 'dbRecepc');
      if not dmSQL.Prazno then begin
        DoKreditor := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        edDoKred.Text := IntToStr(DoKreditor);
        NazivDoKred.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
      end;
    except
    end;  }
  end;

begin
  with dmObracun do begin
    {EditObrat.Text := NazivObrata(TekociObrat);}

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    InitOdDoKreditor;

    rgDrzava.ItemIndex := 0;
    cmbDrzava.Visible := false;
    Label16.Visible := false;
    sqlDrzava.Open;

    rgOblika.ItemIndex := 0;


    SkupGostov.Text := '';
    SkupNocitev.Text := '';
    SkupPromet.Text := '';
    SkupPopust.Text := '';
    SkupProcPop.Text := '';
    SkupPovpProm.Text := '';

    ActiveControl := EditDatumOd;

    ShowModal;

    sqlReal_Kreditor.Close;
  end;
end;

procedure TfrmRealizacija_kreditor.PostaviPregled;
var
  OdK,DoK : LongInt;
  CurrKred : LongInt;
  Row : LOngInt;

begin
  with dmObracun do begin
    if (OdKreditor<>0) OR (DoKreditor<>0) then begin
      if (OdKreditor<>0) then
        OdK := OdKreditor
      else
        OdK := DoKreditor;
      if (DoKreditor<>0) then
        DoK := DoKreditor
      else
        DoK := OdKreditor;
    end
    else begin
      OdK := 1;
      DoK := 2147483647;
    end;

    sqlReal_Kreditor.Close;
    sqlReal_Kreditor.ParamByName('OdKred').AsInteger := OdK;
    sqlReal_Kreditor.ParamByName('DoKred').AsInteger := DoK;
    sqlReal_Kreditor.ParamByName('OdDatum').AsDateTime := DatumOd;
    sqlReal_Kreditor.ParamByName('DoDatum').AsDateTime := DatumDo+1;
    if rgDrzava.ItemIndex = 0 then begin
      sqlReal_Kreditor.paramByName('OdDrz').AsInteger:= 1;
      sqlReal_Kreditor.paramByName('DoDrz').AsInteger:= 999999999;
    end
    else begin
      sqlReal_Kreditor.paramByName('OdDrz').AsInteger:= Drzava;
      sqlReal_Kreditor.paramByName('DoDrz').AsInteger:= Drzava;
    end;
    sqlReal_Kreditor.Prepare;
    sqlReal_Kreditor.Open;
  end;

  {DolociSkupneVrednosti;}
end;

procedure TfrmRealizacija_kreditor.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmRealizacija_kreditor.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmRealizacija_kreditor.edOdKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  OdKreditor := SifK;
                  edOdKred.Text := IntToStr(SifK);
                  NazivOdKred.Text := NazK;
                end;
    VK_BACK   : begin
                  OdKreditor := 0;
                  edOdKred.Text := '';
                  NazivOdKred.Text := '';
                end;
  end;
end;

procedure TfrmRealizacija_kreditor.edDoKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  DoKreditor := SifK;
                  edDoKred.Text := IntToStr(SifK);
                  NazivDoKred.Text := NazK;
                end;
    VK_BACK   : begin
                  DoKreditor := 0;
                  edDoKred.Text := '';
                  NazivDoKred.Text := '';
                end;
  end;
end;


procedure TfrmRealizacija_kreditor.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Realizacija_kreditor = nil then begin
      QR_Realizacija_kreditor:=TQR_Realizacija_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Realizacija_kreditor');
      Prevedi_formo(19, QR_Realizacija_kreditor);
    end;

    TiskajRealizacijoKreditorjev;
  finally
    QR_Realizacija_kreditor.Free;
    QR_Realizacija_kreditor:=Nil;
  end;
end;

procedure TfrmRealizacija_kreditor.sqlReal_KreditorCalcFields(
  DataSet: TDataSet);
begin
  if sqlReal_KreditorVRSTA_STORITVE.AsInteger < 5 then
    sqlReal_Kreditor['Kolicina'] := sqlReal_KreditorNOCITEV.AsInteger
  else
    sqlReal_Kreditor['Kolicina'] := sqlReal_KreditorKOLIKO.AsFloat;


  if sqlReal_KreditorCENA_SIT.AsFloat <> 0 then
    sqlReal_Kreditor['Cena'] := sqlReal_KreditorCENA_SIT.AsFloat
  else
    sqlReal_Kreditor['Cena'] := Tolarska_Cena(sqlReal_KreditorCENA_SIT.AsFloat,
                                              sqlReal_KreditorCENA_VLT.AsFloat,
                                              sqlReal_KreditorVALUTA_ID.AsInteger,
                                              Date);

  sqlReal_Kreditor['Znesek'] := sqlReal_KreditorKolicina.AsFloat *
                                sqlReal_KreditorCena.AsFloat;

  sqlReal_Kreditor['Osnova'] := sqlReal_KreditorZnesek.AsFloat / (100 + sqlReal_KreditorDAVEK_PROC.AsFloat) * 100;

  sqlReal_Kreditor['Davek'] := sqlReal_KreditorZnesek.AsFloat - sqlReal_KreditorOsnova.AsFloat;

end;

procedure TfrmRealizacija_kreditor.grdReal_KreditorEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmRealizacija_kreditor.FormCreate(Sender: TObject);
begin
  if MsSQL then
    sqlReal_Kreditor.SQL.Text := sqlReal_MS.SQL.Text;
end;

procedure TfrmRealizacija_kreditor.rgDrzavaClick(Sender: TObject);
begin
  if rgDrzava.ItemIndex = 0 then begin
    cmbDrzava.Visible := false;
    Label16.Visible := false;
  end
  else begin
    cmbDrzava.Visible := true;
    Label16.Visible := true;
    ActiveControl := cmbDrzava;
  end;
end;

procedure TfrmRealizacija_kreditor.cmbDrzavaChange(Sender: TObject);
begin
  Drzava := sqlDrzavaDRZAVA_ID.AsInteger;
end;

end.
