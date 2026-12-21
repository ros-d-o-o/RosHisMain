unit FormEditSint_statist;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Mask, StdCtrls, DBCtrls, Buttons, ExtCtrls, ComCtrls, MipsComp, wwdblook, 
  Vcl.Mask;

type
  TfrmEditSint_statist = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlGlava: TPanel;
    ScrollBox1: TScrollBox;
    Label4: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    dbeB_Znesek: TDBEdit;
    dbeN_Znesek: TDBEdit;
    EdtSaldo_B: TMaskEdit;
    EdtSaldo_N: TMaskEdit;
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
    Operacija : byte;
  end;

var
  frmEditSint_statist: TfrmEditSint_statist;

implementation

uses
  DataRec_utils;

{$R *.DFM}

procedure TfrmEditSint_statist.FormShow(Sender: TObject);
begin
  with dmRec_utils do begin
    if Operacija = 0 then begin
      ActiveControl := dbeB_Znesek;
      pnlGlava.Caption := 'Dodajanje podatkov statistike';
    end
    else begin
      ActiveControl := dbeB_Znesek;
      pnlGlava.Caption := 'Spreminjanje podatkov statistike';
    end;

    EdtSaldo_B.Text := FormatFloat('###,###,##0',sqlSint_statistSTEV_PRIJAV.AsFloat);
    EdtSaldo_N.Text := FormatFloat('###,###,##0',sqlSint_statistSTEV_NOCITEV.AsFloat);
  end;
end;

procedure TfrmEditSint_statist.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

end.
