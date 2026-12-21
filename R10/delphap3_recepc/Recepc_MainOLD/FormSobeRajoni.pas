unit FormSobeRajoni;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, StdCtrls, Buttons, ComCtrls, Mask, wwdbedit, ExtCtrls, 
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, 
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData, cxButtonEdit, 
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, 
  cxClasses, cxGridCustomView, cxGrid, cxContainer, cxTextEdit, Menus, 
  cxButtons, FloatingWindow, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmSobeRajoni = class(TForm)
    pnlGlava: TPanel;
    StatusBar1: TStatusBar;
    pnlButtons: TPanel;
    grdProstori: TcxGrid;
    grdProstoriDBTableView1: TcxGridDBTableView;
    grdProstoriLevel1: TcxGridLevel;
    btn_zapripaketinfo: TcxButton;
    sqlProstori: TFDQuery;
    sqlProstoriPROSTOR_ID: TFloatField;
    sqlProstoriNAZIV: TStringField;
    sqlProstoriNADSTROPJE: TFloatField;
    sqlProstoriRAJON: TStringField;
    sqlProstoriOPIS_LEGE: TStringField;
    sqlProstoriOPREMA: TStringField;
    dsProstori: TDataSource;
    cxButton2: TcxButton;
    pnl_KK: TROS_L_okno;
    Panel1: TPanel;
    cxButton1: TcxButton;
    Panel8: TPanel;
    Label4: TLabel;
    edSt: TcxTextEdit;
    cxButton3: TcxButton;
    sqlProstoriStatus: TStringField;
    sqlProstoriSTATUS_PROSTOR: TFloatField;
    Label1: TLabel;
    sqlProstoriSTATUS_Z: TFloatField;
    sqlProstoriSTATUS_N: TFloatField;
    sqlProstoriDAT_NEUPORAB_OD: TDateTimeField;
    sqlProstoriDAT_NEUPORAB_DO: TDateTimeField;
    sqlProstoriVRSTA_PROSTORA: TFloatField;
    sqlProstoriNeuporabna: TStringField;
    grdProstoriDBTableView1PROSTOR_ID: TcxGridDBColumn;
    grdProstoriDBTableView1NAZIV: TcxGridDBColumn;
    grdProstoriDBTableView1NADSTROPJE: TcxGridDBColumn;
    grdProstoriDBTableView1RAJON: TcxGridDBColumn;
    grdProstoriDBTableView1Status: TcxGridDBColumn;
    grdProstoriDBTableView1Neuporabna: TcxGridDBColumn;
    grdProstoriDBTableView1OPIS_LEGE: TcxGridDBColumn;
    grdProstoriDBTableView1OPREMA: TcxGridDBColumn;
    grdProstoriDBTableView1STATUS_PROSTOR: TcxGridDBColumn;
    grdProstoriDBTableView1STATUS_Z: TcxGridDBColumn;
    grdProstoriDBTableView1STATUS_N: TcxGridDBColumn;
    grdProstoriDBTableView1DAT_NEUPORAB_OD: TcxGridDBColumn;
    grdProstoriDBTableView1DAT_NEUPORAB_DO: TcxGridDBColumn;
    grdProstoriDBTableView1VRSTA_PROSTORA: TcxGridDBColumn;
    procedure grdProstoriDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var FDone: Boolean);
    procedure grdPromGostDBTableView1OPERACIJAPropertiesButtonClick(
      Sender: TObject; AButtonIndex: Integer);
    procedure grdProstoriDBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure pnl_KKShow(Sender: TObject);
    procedure sqlProstoriCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    PRajon : string;
    PObrat : Integer;
    procedure PostaviPodatke;
    procedure PostaviOznaceneSobe;
  public
    { Public declarations }
    procedure ObdelajSobeRajoni(Obrat : Integer);
  end;

var
  frmSobeRajoni: TfrmSobeRajoni;

implementation

uses
  Appglob, UnitListeREC, Rezervacije, DialogDodatneStoritve, Globals, 
  Global_params, DataSQL, UnitPrevod;

{$R *.dfm}

procedure TfrmSobeRajoni.PostaviPodatke;
begin
  sqlProstori.Close;
  sqlProstori.paramByName('Obrat').AsInteger := PObrat;
  sqlProstori.Open;
end;
procedure TfrmSobeRajoni.sqlProstoriCalcFields(DataSet: TDataSet);
begin
  case sqlProstoriSTATUS_PROSTOR.AsInteger of
    0 : begin
          if sqlProstoriSTATUS_Z.AsInteger = -1 then
            sqlProstoriStatus.AsString := 'Brezhibna'
          else
            sqlProstoriStatus.AsString := 'Prosta';
        end;
    1 : if Zasedena_StatusSobe_prm then begin
          if sqlProstoriSTATUS_Z.AsInteger = 1 then
            sqlProstoriStatus.AsString := 'Zasedena - oèišèena'
          else
            sqlProstoriStatus.AsString := 'Zasedena - neoèišèena';
        end
        else
          sqlProstoriStatus.AsString := 'Zasedena';
    2 : sqlProstoriStatus.AsString := 'Neoèišèena';
    3 : sqlProstoriStatus.AsString := 'Neuporabna';
    4 : sqlProstoriStatus.AsString := 'Urgentno èišèenje';
  end;

  if sqlProstoriSTATUS_N.AsInteger = 3 then
    sqlProstoriNeuporabna.AsString := FormatDateTime('dd.mm.yyyy',sqlProstoriDAT_NEUPORAB_OD.AsDateTime)+' - '+FormatDateTime('dd.mm.yyyy',sqlProstoriDAT_NEUPORAB_OD.AsDateTime);
end;

procedure TfrmSobeRajoni.ObdelajSobeRajoni(Obrat : Integer);
begin
  PObrat := Obrat;
  pnl_KK.visible := false;

  PostaviPodatke;

  ShowModal;
end;

procedure TfrmSobeRajoni.pnl_KKShow(Sender: TObject);
begin
  edSt.SetFocus;
end;

procedure TfrmSobeRajoni.grdProstoriDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var FDone: Boolean);
var
  oper,status: string;
  prij: integer;
begin
(*  try
    if AViewInfo.GridRecord.Focused then
      Exit;

{    oper := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdPromGostDBTableView1OPERACIJA.Index], varString);
    status := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdPromGostDBTableView1STATUS.Index], varString);
    prij := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdPromGostDBTableView1PRIJ.Index], varInteger);
 }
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
  end;      *)
end;

procedure TfrmSobeRajoni.grdProstoriDBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key=VK_RETURN then
    cxButton2Click(Self);
end;

procedure TfrmSobeRajoni.cxButton1Click(Sender: TObject);
begin
  pnl_KK.Hide;
end;

procedure TfrmSobeRajoni.cxButton2Click(Sender: TObject);
begin
  pnl_KK.Show;
end;

procedure TfrmSobeRajoni.cxButton3Click(Sender: TObject);
begin
  pnl_KK.Hide;
  PostaviOznaceneSobe;
end;

procedure TfrmSobeRajoni.grdPromGostDBTableView1OPERACIJAPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
{   if sqlPromGostOPERACIJA.AsString = 'R' then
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
   end;}
end;

procedure TfrmSobeRajoni.PostaviOznaceneSobe;
var
  Tekst,SeznamSob : string;
  I,SobaSave : integer;
  ARowIndex: Integer;
  ARowInfo: TcxRowInfo;
begin
  PRajon := edSt.Text;
  SobaSave := sqlProstoriPROSTOR_ID.AsInteger;

  with grdProstoriDBTableView1.DataController do begin
    BeginUpdate;
    SeznamSob := '';
    try
      for I := 0 to GetSelectedCount - 1 do begin
        if I>0 then
          SeznamSob := SeznamSob + ',';

        ARowIndex := GetSelectedRowIndex(I);
        ARowInfo := GetRowInfo(ARowIndex);
        //Test whether a row is a grouping row
        if ARowInfo.Level < Groups.GroupingItemCount then
          Continue
        else begin
          //unbound or provider mode
          SeznamSob := SeznamSob + IntToStr(GetValue(ARowInfo.RecordIndex,grdProstoriDBTableView1PROSTOR_ID.Index));

         end;
      end;

    finally
      EndUpdate;
    end;
  end;

  if Prevedi_prm then
    Tekst := 'Potrdi spremembo rajona izbranih sob '
  else
    Tekst := 'Potrdi spremembo rajona izbranih sob ';

  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    dmsql.exec('update PROSTOR set RAJON = '''+Copy(PRajon,1,5)+''''+
               ' where OBRAT_ID='+IntToStr(PObrat) +
                '  and PROSTOR_ID in ('+SeznamSob+')', 'dbRecepc');

    PostaviPodatke;
    sqlProstori.Locate('PROSTOR_ID',SobaSave,[]);

  end;
end;

end.
