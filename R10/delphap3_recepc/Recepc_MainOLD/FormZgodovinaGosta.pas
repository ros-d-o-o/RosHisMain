unit FormZgodovinaGosta;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, StdCtrls, Buttons, ComCtrls, Mask, wwdbedit, ExtCtrls, 
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, 
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData, cxButtonEdit, 
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, 
  cxClasses, cxGridCustomView, cxGrid, cxContainer, cxTextEdit, Menus, 
  cxButtons, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmZgodovinaGosta = class(TForm)
    pnlGlava: TPanel;
    Label41: TLabel;
    StatusBar1: TStatusBar;
    pnlButtons: TPanel;
    sqlPromGost: TFDQuery;
    sqlPromGostOPERACIJA: TStringField;
    sqlPromGostR_ID: TFloatField;
    sqlPromGostD_ID: TFloatField;
    sqlPromGostP_ID: TFloatField;
    sqlPromGostHOTEL: TStringField;
    sqlPromGostIME_GOSTA: TStringField;
    sqlPromGostPRIHOD: TDateTimeField;
    sqlPromGostODHOD: TDateTimeField;
    sqlPromGostDNI: TFloatField;
    sqlPromGostTIP_PROSTOR: TStringField;
    sqlPromGostSOB: TFloatField;
    sqlPromGostOSEB: TFloatField;
    sqlPromGostPRIJ: TFloatField;
    sqlPromGostOPOMBA: TStringField;
    sqlPromGostCENIK: TStringField;
    sqlPromGostS_ID: TFloatField;
    sqlPromGostSTORITEV: TStringField;
    sqlPromGostCENA: TFloatField;
    sqlPromGostPOG: TFloatField;
    sqlPromGostPARTNER: TStringField;
    sqlPromGostSTATUS_R: TStringField;
    sqlPromGostSTATUS: TStringField;
    sqlPromGostOBRAT_ID: TFloatField;
    dsPromGost: TDataSource;
    sqlPromGost_ms: TFDQuery;
    grdPromGost: TcxGrid;
    grdPromGostDBTableView1: TcxGridDBTableView;
    grdPromGostDBTableView1OPERACIJA: TcxGridDBColumn;
    grdPromGostDBTableView1R_ID: TcxGridDBColumn;
    grdPromGostDBTableView1D_ID: TcxGridDBColumn;
    grdPromGostDBTableView1P_ID: TcxGridDBColumn;
    grdPromGostDBTableView1HOTEL: TcxGridDBColumn;
    grdPromGostDBTableView1PRIHOD: TcxGridDBColumn;
    grdPromGostDBTableView1ODHOD: TcxGridDBColumn;
    grdPromGostDBTableView1DNI: TcxGridDBColumn;
    grdPromGostDBTableView1CENA: TcxGridDBColumn;
    grdPromGostDBTableView1OPOMBA: TcxGridDBColumn;
    grdPromGostDBTableView1TIP_PROSTOR: TcxGridDBColumn;
    grdPromGostDBTableView1SOB: TcxGridDBColumn;
    grdPromGostDBTableView1OSEB: TcxGridDBColumn;
    grdPromGostDBTableView1PRIJ: TcxGridDBColumn;
    grdPromGostDBTableView1STORITEV: TcxGridDBColumn;
    grdPromGostDBTableView1CENIK: TcxGridDBColumn;
    grdPromGostDBTableView1S_ID: TcxGridDBColumn;
    grdPromGostDBTableView1POG: TcxGridDBColumn;
    grdPromGostDBTableView1IME_GOSTA: TcxGridDBColumn;
    grdPromGostDBTableView1PARTNER: TcxGridDBColumn;
    grdPromGostDBTableView1STATUS_R: TcxGridDBColumn;
    grdPromGostDBTableView1STATUS: TcxGridDBColumn;
    grdPromGostLevel1: TcxGridLevel;
    edGostId: TcxTextEdit;
    edImeGosta: TcxTextEdit;
    btn_zapripaketinfo: TcxButton;
    sqlPromGostSOBA: TFloatField;
    grdPromGostDBTableView1SOBA: TcxGridDBColumn;
    procedure grdPromGostDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var FDone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure grdPromGostDBTableView1OPERACIJAPropertiesButtonClick(
      Sender: TObject; AButtonIndex: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ObdelajZgodovinoGosta(G_id : double);
  end;

var
  frmZgodovinaGosta: TfrmZgodovinaGosta;

implementation

uses
  Appglob, UnitListeREC, Rezervacije, DialogDodatneStoritve, Globals, 
  Global_params;

{$R *.dfm}

procedure TfrmZgodovinaGosta.ObdelajZgodovinoGosta(G_id : double);
begin
  edGostId.Text := FloatToStr(G_id);
  edImeGosta.Text := NazivGostaIzSifranta(G_id);

  sqlPromGost.Close;
  sqlPromGost.paramByName('G_ID').AsFloat := G_id;
  sqlPromGost.Open;

  ShowModal;
end;

procedure TfrmZgodovinaGosta.FormCreate(Sender: TObject);
begin
  if MsSQL then begin
    sqlPromGost.SQL.Text := sqlPromGost_ms.SQL.Text;
  end;
end;

procedure TfrmZgodovinaGosta.grdPromGostDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var FDone: Boolean);
var
  oper,status: string;
  prij: integer;
begin
  try
    if AViewInfo.GridRecord.Focused then
      Exit;

    oper := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdPromGostDBTableView1OPERACIJA.Index], varString);
    status := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdPromGostDBTableView1STATUS.Index], varString);
    prij := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdPromGostDBTableView1PRIJ.Index], varInteger);

    if (status = 'S') then begin
      ACanvas.Canvas.Brush.Color := clWhite;
      ACanvas.Canvas.Font.Color := clSilver;
    end

    else if (prij = 0) then begin
      ACanvas.Canvas.Brush.Color := clWhite;
      //ACanvas.Canvas.Font.Color := clSilver;
      ACanvas.Canvas.Font.Color := clRed;
      ACanvas.Canvas.Font.Style := [fsItalic]
    end

    else if oper = 'R' then begin
      ACanvas.Canvas.Brush.Color := clMoneyGreen;
      ACanvas.Canvas.Font.Color := clBlack;
    end

    else begin
      ACanvas.Canvas.Brush.Color := clSilver; //$00DFDFDF;
      ACanvas.Canvas.Font.Color := clBlack;
    end;

  except
  end;
end;

procedure TfrmZgodovinaGosta.grdPromGostDBTableView1OPERACIJAPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
   if sqlPromGostOPERACIJA.AsString = 'R' then
     Rezervacije.VsebinaRezervacije(sqlPromGostR_ID.AsInteger)
   else begin
      try
        if DlgDodatneStoritve = nil then begin
           DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
           Prevedi_formo(11, DlgDodatneStoritve);
        end;

        TekociObrat := sqlPromGostOBRAT_ID.AsInteger;
        Tekocaprijava := sqlPromGostP_ID.AsInteger;
        DlgDodatneStoritve.IzpisDodatnih:=False;
        DlgDodatneStoritve.Showmodal;

      finally
        DlgDodatneStoritve.Free;
        DlgDodatneStoritve:=Nil;
      end;
   end;
end;

end.
