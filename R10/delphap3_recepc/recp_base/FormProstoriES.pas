unit FormProstoriES;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, ComCtrls, Mask, ExtCtrls, wwdblook;

type
  TfrmProstoriES = class(TForm)
    ScrollBox: TScrollBox;
    Label1: TLabel;
    EditOBRAT_ID: TDBEdit;
    Label2: TLabel;
    EditVRSTA_PROSTORA: TDBEdit;
    Label3: TLabel;
    EditPROSTOR_ID: TDBEdit;
    Label4: TLabel;
    EditTIP_PROSTOR_ID: TDBEdit;
    Label5: TLabel;
    EditSTATUS_PROSTOR: TDBEdit;
    Label6: TLabel;
    EditNADSTROPJE: TDBEdit;
    Label7: TLabel;
    EditOPIS_LEGE: TDBEdit;
    Label8: TLabel;
    EditOPREMA: TDBEdit;
    Label9: TLabel;
    EditBIVANJE: TDBEdit;
    Label10: TLabel;
    EditTEL: TDBEdit;
    Label11: TLabel;
    EditKAPACITETA: TDBEdit;
    DBNavigator: TDBNavigator;
    pnlNavigator: TPanel;
    pnlEntry: TPanel;
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    wwDBLookupCombo1: TwwDBLookupCombo;
    wwDBLookupCombo2: TwwDBLookupCombo;
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  frmProstoriES: TfrmProstoriES;

implementation

{$R *.DFM}

uses DataProstori, DataTipiProstorov;

end.