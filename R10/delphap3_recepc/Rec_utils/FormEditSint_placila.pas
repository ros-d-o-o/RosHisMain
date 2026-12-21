unit FormEditSint_placila;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Mask, StdCtrls, DBCtrls, Buttons, ExtCtrls, ComCtrls, MipsComp, wwdblook, 
  Vcl.Mask;

type
  TfrmEditSint_placila = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlGlava: TPanel;
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label2: TLabel;
    dbeDatum: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    dbeB_Znesek: TDBEdit;
    dbeN_Znesek: TDBEdit;
    EdtSaldo_B: TMaskEdit;
    EdtSaldo_N: TMaskEdit;
    dbePlacilo: TwwDBLookupCombo;
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
    Operacija : byte;
  end;

var
  frmEditSint_placila: TfrmEditSint_placila;

implementation

uses
  DataRec_utils;

{$R *.DFM}

procedure TfrmEditSint_placila.FormShow(Sender: TObject);
begin
  with dmRec_utils do begin
    if Operacija = 0 then begin
      dbePlacilo.Enabled := true;
      ActiveControl := dbePlacilo;
      pnlGlava.Caption := 'Dodajanje podatkov o iztržku';
    end
    else begin
      dbePlacilo.Enabled := false;
      ActiveControl := dbeB_Znesek;
      pnlGlava.Caption := 'Spreminjanje podatkov o iztržku';
    end;

   { EdtSaldo_B.Text := FormatFloat('###,###,##0.00',sqlSint_placilaZNESEK.AsFloat);
    EdtSaldo_N.Text := FormatFloat('###,###,##0.00',sqlSint_placilaNETO_ZNESEK.AsFloat); }
  end;
end;

procedure TfrmEditSint_placila.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

end.
