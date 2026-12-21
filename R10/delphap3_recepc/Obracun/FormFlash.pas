unit FormFlash;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Grids, DBGrids, StdCtrls, Buttons, ComCtrls, Mask, ExtCtrls, 
  Provider, DBClient, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid;

type
  TfrmFlash = class(TForm)
    Panel1: TPanel;
    Label2: TLabel;
    cbObrat: TComboBox;
    Label4: TLabel;
    EditDatumOd: TMaskEdit;
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    BitBtn1: TBitBtn;
    DBGrid1: TDBGrid;
    sqlFlash: TFDQuery;
    dsFlash: TDataSource;
    cdsFlash: TClientDataSet;
    cbVsiObrati: TCheckBox;
    sql_osn: TFDQuery;
    cbIzlociHotele: TCheckBox;
    Provider1: TDataSetProvider;
    sql_osnLEK: TFDQuery;
    Panel4: TPanel;
    FDQuery1: TFDQuery;
    cdsFlashID: TFloatField;
    cdsFlashOPIS: TStringField;
    cdsFlashDAN: TFloatField;
    cdsFlashMESEC: TFloatField;
    cdsFlashLETO: TFloatField;
    cdsFlashDAN_LANI: TFloatField;
    cdsFlashMESEC_LANI: TFloatField;
    cdsFlashLETO_LANI: TFloatField;
    sqlFlashID: TFloatField;
    sqlFlashOPIS: TStringField;
    sqlFlashDAN: TFloatField;
    sqlFlashMESEC: TFloatField;
    sqlFlashLETO: TFloatField;
    sqlFlashDAN_LANI: TFloatField;
    sqlFlashMESEC_LANI: TFloatField;
    sqlFlashLETO_LANI: TFloatField;
    procedure cbObratChange(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure IzlociHotele;
    procedure PostaviPregled(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
  private
    { Private declarations }
    IzbraniObrat : Integer;
    O_tmp,V_tmp,I_tmp : Integer;
    D_tpm : TDateTime;
  public
    { Public declarations }
    procedure ObdelajFlash;
  end;

var
  frmFlash: TfrmFlash;

implementation

uses
  DataObracun, Global_params, AsciiStandard, OdjavaGlob, FormQR_Flash, 
  UnitKonvertSQL, FormDelamPozor, UnitListeREC, StrFunc, DataSQL, FormStylesRcp,
  Appglob;

{$R *.DFM}

procedure TfrmFlash.ObdelajFlash;
begin
  with dmObracun do begin
    with cbObrat do begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
      IzbraniObrat := TekociObrat;
    end;

    cbObrat.Enabled := VecObratov_prm;
    cbVsiObrati.Visible := VecObratov_prm;
    if not cbObrat.Enabled then
      cbObrat.Style := csSimple;

    cbVsiObrati.Checked := false;

    DatumOd := Date-1;
    EditDatumOd.Text := DateToStr(DatumOd);

    O_tmp := 0;
    D_tpm := 0;
    V_tmp := -1;
    I_tmp := -1;

    ActiveControl := cbObrat;

    ShowModal;

//    sqlFlash.Close;
    cdsFlash.Close;
  end;
end;


procedure TfrmFlash.IzlociHotele;
var
  Stavek,IzlociHotele_str : string;
begin
  IzlociHotele_str := '1004050,1008090,1007077';

  if cbIzlociHotele.Checked then
    try
      dmSQL.Query('select OBRAT_ID from PROSTOR '+
                  ' where VRSTA_PROSTORA=0 '+
                  'group by OBRAT_ID '+
                  'having count(case when STATUS_PROSTOR=1 then PROSTOR_ID else null end)=0', 'dbRecepc');
      while (not dmSQL.SQL.Eof) do begin
        IzlociHotele_str := IzlociHotele_str + ',' + IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger);
        dmSQL.SQL.Next;
      end;
    except
    end;

  if Recepcija_prm = 'LARIX' then
    Stavek := sql_osn.SQL.Text
  else if MsSql then
    Stavek := sql_osnLEK.SQL.Text
  else
    Stavek := sql_osn.SQL.Text;

  sqlFlash.SQL.Text := Replace(Stavek, 'IzlociHotele', IzlociHotele_str, false);
end;

procedure TfrmFlash.PostaviPregled(Sender: TObject);
begin
  with dmObracun do begin
//    sqlFlash.Close;
//    sqlFlash.ParamByName('Obrat').AsInteger := IzbraniObrat;
//    sqlFlash.ParamByName('Dan').AsDateTime := DatumOd;
//    sqlFlash.Prepare;
//    sqlFlash.Open;

    if (O_tmp <> IzbraniObrat) OR (V_tmp<>Ord(cbVsiObrati.Checked)) OR (I_tmp<>Ord(cbIzlociHotele.Checked)) OR (D_tpm <> DatumOd) then begin

      IzlociHotele;

      O_tmp := IzbraniObrat;
      V_tmp := Ord(cbVsiObrati.Checked);
      I_tmp := Ord(cbIzlociHotele.Checked);
      D_tpm := DatumOd;
      frmDelamPozor.PrikazOpozorilo('          Priprava podatkov ','Delam...');
      if cbVsiObrati.Checked then
        sqlFlash.ParamByName('Obrat').AsInteger := 0
      else
        sqlFlash.ParamByName('Obrat').AsInteger := IzbraniObrat;
//      sqlFlash.ParamByName('IzlociHotele').AsString := '1004050,1008090,1007077';
      sqlFlash.ParamByName('Dan').AsDateTime := DatumOd;
      cdsFlashOPIS.DisplayLabel := '';

      if cdsFlash.Active then
        cdsFlash.Refresh
      else
        cdsFlash.Open;

//      sqlFlash.Open;


      frmDelamPozor.Close;
    end;
  end;
end;

procedure TfrmFlash.cbObratChange(Sender: TObject);
begin
  IzbraniObrat := dmObracun.SifraObrataIzPozicije(cbObrat.ItemIndex);
end;

procedure TfrmFlash.EditDatumOdExit(Sender: TObject);
begin
  dmObracun.DatumOd := Int(StrToDate(EditDatumOd.Text));
end;

procedure TfrmFlash.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if cbVsiObrati.Checked then
      cdsFlashOPIS.DisplayLabel := 'VSI HOTELI' + ' ' + FormatDateTime('dd.mm.yyyy',dmObracun.DatumOd)
    else
      cdsFlashOPIS.DisplayLabel := NazivSTR_MEST(IzbraniObrat) + ' ' + FormatDateTime('dd.mm.yyyy',dmObracun.DatumOd);

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'MANAGER_FLASH', ImeDat) then begin
        SaveToAscii(cdsFlash,ImeDat,true,true);
//        SaveToAscii(sqlFlash,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(cdsFlash,PotGosti_prm+'MANAGER_FLASH.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmFlash.btnTiskajClick(Sender: TObject);
var
  Obrat : string;
begin
  try
    if QR_Flash = nil then begin
      QR_Flash:=TQR_Flash.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Flash');
      Prevedi_formo(19, QR_Flash);
    end;

    if cbVsiObrati.Checked then
      Obrat := 'VSI HOTELI'
    else
      Obrat := NazivSTR_MEST(IzbraniObrat);

    TiskajFlash(Obrat);
  finally
    QR_Flash.Free;
    QR_Flash:=Nil;
  end;
end;

end.
