unit FormGostjeVSobi;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, DB, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmGostjeVSobi = class(TForm)
    grdGostjeVSobi: TDBGrid;
    pnlGumbi: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    sqlGibVSobi: TFDQuery;
    dssqlGibVSobi: TDataSource;
    sqlGibVSobiPRIJAVA_ID: TFloatField;
    sqlGibVSobiIMEGOSTA: TStringField;
    sqlGibVSobiIMESKUPINE: TStringField;
    sqlGibVSobiDAT_PRI: TDateTimeField;
    sqlGibVSobiDAT_ODH: TDateTimeField;
    sqlGibVSobiDatumOd: TDateTimeField;
    sqlGibVSobiDatumDo: TDateTimeField;
    sqlGibVSobiCRM: TFloatField;
    procedure grdGostjeVSobiDblClick(Sender: TObject);
    procedure sqlGibVSobiCalcFields(DataSet: TDataSet);
    procedure grdGostjeVSobiDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmGostjeVSobi: TfrmGostjeVSobi;

  procedure IzberiGostaIzListaPrijavVSobi(Obrat,Soba : LongInt;
                                          var Prijava : LongInt;
                                          var Esc : boolean);

implementation

uses
  Global_params, FormStylesRcp;

{$R *.DFM}

procedure IzberiGostaIzListaPrijavVSobi(Obrat,Soba : LongInt;
                                        var Prijava : LongInt;
                                        var Esc : boolean);
begin
  with frmGostjeVSobi do begin
    Esc := true;
    ActiveControl := grdGostjeVSobi;

    sqlGibVSobi.Close;
    sqlGibVSobi.paramByName('Obrat').AsInteger:=Obrat;
    sqlGibVSobi.paramByName('Vrsta').AsInteger:=3{Bivanje};
    sqlGibVSobi.paramByName('Soba').AsInteger:=Soba;
    sqlGibVSobi.Open;

    Caption := ' Gostje v sobi ' + IntToStr(Soba);

    if ShowModal = mrOK then begin
      Esc := false;
      Prijava := sqlGibVSobiPRIJAVA_ID.AsInteger;
    end;

    sqlGibVSobi.Close;
  end;
end;

procedure TfrmGostjeVSobi.grdGostjeVSobiDblClick(Sender: TObject);
begin
btnOk.click;
end;

procedure TfrmGostjeVSobi.sqlGibVSobiCalcFields(DataSet: TDataSet);
begin
  sqlGibVSobi['DatumOd'] := Int(sqlGibVSobiDAT_PRI.AsDateTime);
  sqlGibVSobi['DatumDo'] := Int(sqlGibVSobiDAT_ODH.AsDateTime);
end;

procedure TfrmGostjeVSobi.grdGostjeVSobiDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if SAVA_Tocka_prm AND (sqlGibVSobiCRM.AsInteger=1) then

    with Sender as TDBGrid do begin
   //   Canvas.Brush.Color:= clRed;
      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
        Canvas.Font.Color:= clGreen;
  //    Canvas.Font.Color:= clBlue;
      Canvas.Font.Style := [fsBold];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;

end;

end.
