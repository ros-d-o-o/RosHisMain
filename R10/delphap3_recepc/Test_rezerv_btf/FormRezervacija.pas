unit FormRezervacija;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ExtCtrls, DBCtrls, Db, Grids, DBGrids, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmRezervacije = class(TForm)
    tblRezervacije: TFDTable;
    DBGrid1: TDBGrid;
    dsRezervacije: TDataSource;
    tblDolocila: TFDTable;
    dsDolocila: TDataSource;
    DBGrid2: TDBGrid;
    DBNavigator1: TDBNavigator;
    tblRezervacijeOBRAT_ID: TSmallintField;
    tblRezervacijeODJAVA: TWordField;
    tblRezervacijeREZERVACIJA_ID: TIntegerField;
    tblRezervacijeSTATUS: TWordField;
    tblRezervacijeDATUM: TDateField;
    tblRezervacijePARTNER_ID: TIntegerField;
    tblRezervacijePOGODBA_ID: TIntegerField;
    tblRezervacijeOSEBA: TStringField;
    tblRezervacijeNASLOV: TStringField;
    tblRezervacijePOSTA: TStringField;
    tblRezervacijeSPREJEL: TSmallintField;
    tblRezervacijeOPOMBA: TStringField;
    tblRezervacijeSPOL: TWordField;
    tblRezervacijeSIFRANT: TWordField;
    tblRezervacijeRECEPTOR_ID: TSmallintField;
    tblRezervacijeOPCIJA_ODG: TDateField;
    tblRezervacijeBRUTO_NETO: TWordField;
    tblRezervacijePROVIZIJA: TFloatField;
    tblRezervacijePROMOC_PROV: TFloatField;
    tblDolocilaODJAVA: TWordField;
    tblDolocilaREZERVACIJA_ID: TIntegerField;
    tblDolocilaDOLOCILO_ID: TSmallintField;
    tblDolocilaOBRAT_ID: TSmallintField;
    tblDolocilaDATUM_ZAC: TDateField;
    tblDolocilaDATUM_KON: TDateField;
    tblDolocilaPARTNER_ID: TIntegerField;
    tblDolocilaOSEBA: TStringField;
    tblDolocilaVRSTA_PROSTORA: TWordField;
    tblDolocilaTIP_PROSTORA: TSmallintField;
    tblDolocilaKOLIKO_SOB: TWordField;
    tblDolocilaTIP_OBROK_P: TWordField;
    tblDolocilaTIP_OBROK_O: TWordField;
    tblDolocilaOPOMBA_1: TStringField;
    tblDolocilaSTORITEV_ID: TSmallintField;
    tblDolocilaSIFRANT: TWordField;
    tblDolocilaKORISTI_OSEB: TWordField;
    tblDolocilaPROSTOR_ID: TSmallintField;
    tblDolocilaAG_POPUST: TFloatField;
    tblDolocilaVALUTA_ID_POP: TSmallintField;
    tblDolocilaRECEPCTOR_ID: TSmallintField;
    tblDolocilaKOLIKO_OSEB: TWordField;
    tblDolocilaTIP_GOSTA_ID: TWordField;
    tblDolocilaOPOMBA_2: TStringField;
    tblDolocilaPOPUST_PROC: TFloatField;
    tblDolocilaPOPUST_ZNES: TFloatField;
    tblDolocilaPOGODBA_ID: TIntegerField;
    tblDolocilaAKONTACIJA: TFloatField;
    tblDolocilaDATUM_AKONT: TDateField;
    tblDolocilaVALUTA_ID_AKONT: TSmallintField;
    tblDolocilaTAKSA_ID: TSmallintField;
    tblDolocilaZASEDA_LEZ: TWordField;
    tblDolocilaREZERVA: TStringField;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRezervacije: TfrmRezervacije;

implementation

{$R *.DFM}

procedure TfrmRezervacije.FormCreate(Sender: TObject);
begin
  tblRezervacije.Open;
  tblDolocila.Open;
end;

end.
