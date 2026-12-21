unit FormRacuni_TBON;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FormEmpty, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.Mask;

type
  TfrmRacuni_TBON = class(TfrmEmpty)
    sqlRacuni_TBON: TFDQuery;
    sqlRacuni_TBONDOKUMENT: TStringField;
    sqlRacuni_TBONRACUN_ID: TFloatField;
    sqlRacuni_TBONOpis_zapored: TStringField;
    sqlRacuni_TBONRACUN_ZAP: TFloatField;
    sqlRacuni_TBONPRIJAVA_ID: TFloatField;
    sqlRacuni_TBONNAZIV: TStringField;
    sqlRacuni_TBONDATUM_ODHODA: TDateTimeField;
    sqlRacuni_TBONDATUM_PLACILA: TDateTimeField;
    sqlRacuni_TBONZNESEK: TFloatField;
    sqlRacuni_TBONOpis_vrsta: TStringField;
    sqlRacuni_TBONStevilkaSobe: TIntegerField;
    sqlRacuni_TBONPOZICIJA: TFloatField;
    sqlRacuni_TBONTB_UNOVCITEV: TDateTimeField;
    dsRacuni_TBON: TDataSource;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    cxGrid2DBTableView1DOKUMENT: TcxGridDBColumn;
    cxGrid2DBTableView1RACUN_ID: TcxGridDBColumn;
    cxGrid2DBTableView1Opis_zapored: TcxGridDBColumn;
    cxGrid2DBTableView1RACUN_ZAP: TcxGridDBColumn;
    cxGrid2DBTableView1POZICIJA: TcxGridDBColumn;
    cxGrid2DBTableView1PRIJAVA_ID: TcxGridDBColumn;
    cxGrid2DBTableView1NAZIV: TcxGridDBColumn;
    cxGrid2DBTableView1DATUM_ODHODA: TcxGridDBColumn;
    cxGrid2DBTableView1DATUM_PLACILA: TcxGridDBColumn;
    cxGrid2DBTableView1ZNESEK: TcxGridDBColumn;
    cxGrid2DBTableView1TB_UNOVCITEV: TcxGridDBColumn;
    cxGrid2DBTableView1Opis_vrsta: TcxGridDBColumn;
    cxGrid2DBTableView1StevilkaSobe: TcxGridDBColumn;
    pnlGlava: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    EditObrat: TEdit;
    EditDatumDo: TMaskEdit;
    EditDatumOd: TMaskEdit;
    cbVsiObrati: TCheckBox;
    BitBtn1: TBitBtn;
    btnTiskaj: TBitBtn;
    procedure EditDatumOdExit(Sender: TObject);
    procedure cxGrid2Enter(Sender: TObject);
    procedure sqlRacuni_TBONBeforePost(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure sqlRacuni_TBONCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    procedure PostaviPregled;
  public
    { Public declarations }
    procedure ObdelajRacuni_TBON;
  end;

var
  frmRacuni_TBON: TfrmRacuni_TBON;

implementation

{$R *.dfm}

uses DataObracun, Global_params, AsciiStandard, OdjavaGlob, FormQR_Racuni_TBON,
  UnitKonvertSQL;

procedure TfrmRacuni_TBON.ObdelajRacuni_TBON;
var
  D : TDateTime;
begin
  with dmObracun do begin

    EditObrat.Text := NazivObrata(TekociObrat);
    if VecObratov_prm then begin
      cbVsiObrati.Visible := true;
      cbVsiObrati.Checked := false;
      EditObrat.Text := NazivObrata(TekociObrat);
    end
    else begin
      cbVsiObrati.Visible := false;
      cbVsiObrati.Checked := false;
      EditObrat.Text := NazivObrata(TekociObrat);
    end;

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    ActiveControl := EditDatumOd;

    {PostaviPregled(Self);}

    ShowModal;

    sqlRacuni_TBON.Close;

  end;
end;

procedure TfrmRacuni_TBON.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'RACUNI_TBON', ImeDat) then begin
        SaveToAscii(sqlRacuni_TBON,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlRacuni_TBON,PotGosti_prm+'RACUNI_TBON.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmRacuni_TBON.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Racuni_TBON = nil then begin
      QR_Racuni_TBON:=TQR_Racuni_TBON.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Racuni_TBON');
      Prevedi_formo(19, QR_Racuni_TBON);
    end;

    TiskajRacune_TBON;
  finally
    QR_Racuni_TBON.Free;
    QR_Racuni_TBON:=Nil;
  end;
end;

procedure TfrmRacuni_TBON.cxGrid2Enter(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;

  PostaviPregled;
end;

procedure TfrmRacuni_TBON.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;
end;

procedure TfrmRacuni_TBON.PostaviPregled;
begin
  inherited;
  with dmObracun do begin
    sqlRacuni_TBON.Close;
    sqlRacuni_TBON.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlRacuni_TBON.ParamByName('DatumOd').AsDateTime := DatumOd;
    sqlRacuni_TBON.ParamByName('DatumDo').AsDateTime := DatumDo;
    sqlRacuni_TBON.Open;

    cxGrid2DBTableView1.Controller.FocusedColumnIndex := 7;
  end;

end;

procedure TfrmRacuni_TBON.sqlRacuni_TBONBeforePost(DataSet: TDataSet);
begin
  if (sqlRacuni_TBON.State in [dsEdit, dsInsert]) then
  begin
    if MessageDlg('Ali jih želite shraniti spremembe?', mtConfirmation, [mbYes, mbNo], -1) = mrNo then
    begin
//      sqlRacuni_TBON.CancelUpdates;
//      Abort;
      sqlRacuni_TBON.Cancel;

    end;
  end;
end;

procedure TfrmRacuni_TBON.sqlRacuni_TBONCalcFields(DataSet: TDataSet);
begin
  with dmObracun do begin
    case sqlRacuni_TBONRACUN_ZAP.AsInteger of
      0 :  sqlRacuni_TBON['Opis_zapored'] := Koncni_str
      else sqlRacuni_TBON['Opis_zapored'] := IntToStr(sqlRacuni_TBON['RACUN_ZAP']) + Vmesni_str;
    end;

//    case sqlRacuniStornoHOTEL_PROST.AsInteger of
//      0 : sqlRacuniStorno['Opis_vrsta'] := Hotelski_str;
//      1 : sqlRacuniStorno['Opis_vrsta'] := Prosti_str;
//      2 : sqlRacuniStorno['Opis_vrsta'] := Zunanji_str;
//    end;

//    if sqlRacuniStornoPRIJAVA_ID.AsInteger <> 0 then
//      sqlRacuniStorno['StevilkaSobe'] := StevilkaSobeGosta(sqlRacuniStorno['PRIJAVA_ID']);
  end;
end;

end.
