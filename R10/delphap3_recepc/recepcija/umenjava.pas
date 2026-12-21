unit umenjava;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, Grids, Mask, ExtCtrls, wwdblook,
  Wwdbigrd, Wwdbgrid;

type
  TForm3 = class(TForm)
    ScrollBox: TScrollBox;
    Label1: TLabel;
    EditMenjlist_id: TDBEdit;
    Label2: TLabel;
    EditBLAG_DNEVNIK_ID: TDBEdit;
    Label3: TLabel;
    EditDatum: TDBEdit;
    Label4: TLabel;
    Label5: TLabel;
    EditStrm_mesto_id: TDBEdit;
    Label6: TLabel;
    EditPotlist: TDBEdit;
    Label7: TLabel;
    EditImepriimek: TDBEdit;
    Label8: TLabel;
    Label9: TLabel;
    EditNETOSIT: TDBEdit;
    Label10: TLabel;
    EditBRUTOSIT: TDBEdit;
    Label11: TLabel;
    EditProvizija: TDBEdit;
    Label12: TLabel;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Label16: TLabel;
    DBEdit4: TDBEdit;
    Label17: TLabel;
    DBEdit5: TDBEdit;
    Label18: TLabel;
    DBEdit6: TDBEdit;
    Label19: TLabel;
    DBEdit7: TDBEdit;
    Label20: TLabel;
    DBEdit8: TDBEdit;
    Label21: TLabel;
    DBEdit9: TDBEdit;
    Label22: TLabel;
    DBEdit10: TDBEdit;
    Label23: TLabel;
    DBEdit11: TDBEdit;
    Label24: TLabel;
    DBEdit12: TDBEdit;
    wwDBGrid1: TwwDBGrid;
    wwLookupvaluta: TwwDBLookupCombo;
    wwDBLookupvrpromet: TwwDBLookupCombo;
    wwDBLookupdrzava: TwwDBLookupCombo;
    wwDBLookupOSEBA: TwwDBLookupCombo;
    DBNavigator2: TDBNavigator;
    procedure wwLookupvalutaExit(Sender: TObject);
  
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  Form3: TForm3;

implementation

{$R *.DFM}

uses udatamenjalnica;



procedure TForm3.wwLookupvalutaExit(Sender: TObject);
begin
     DATAMENJALNICA.TECAJ.FINDLAST;
     WITH DATAMENJALNICA.TECAJ DO
     BEGIN
          SETRANGESTART;
          FIELDBYNAME('Valuta_id').asstring:=datamenjalnica.valuta.fieldbyname('Valuta_id').asstring;
          ApplyRange;
          FindLast;
          DATAMENJALNICA.BLAGDNEVNIKTECAJ.VALUE:=DATAMENJALNICA.TECAJNAK_TEC_EFE.VALUE;
     end;
end;

end.


