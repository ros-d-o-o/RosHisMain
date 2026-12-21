unit DialogCenikVr;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls;

type
  TdlgCenikVr = class(TdlgOsnova)
    Label2: TLabel;
    edNivo4: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label8: TLabel;
    DBEdit8: TDBEdit;
    Label9: TLabel;
    DBEdit9: TDBEdit;
    Label10: TLabel;
    DBEdit10: TDBEdit;
    Label11: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    DBLookupComboBox2: TDBLookupComboBox;
    DBLookupComboBox3: TDBLookupComboBox;
    procedure edNivo4KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgCenikVr: TdlgCenikVr;

implementation

uses DataCenikVr, DataNivo4;

{$R *.DFM}

procedure TdlgCenikVr.edNivo4KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F2 Then Begin
     if dmNivo4.Izbira then Begin
        dmCenikVr.tblCenikVrNIVO4_ID.AsInteger:=dmNivo4.tblNivo4.FieldByName('NIVO4_ID').AsInteger;
        dmCenikVr.tblCenikVrNAZIV_ZA_RAC.AsString:=dmNivo4.tblNivo4.FieldByName('NAZIV_ZA_RAC').AsString;
        dmCenikVr.tblCenikVrNAZIV.AsString:=dmNivo4.tblNivo4.FieldByName('NAZIV').AsString;
        dmCenikVr.tblCenikVrTARIFA_ID.AsInteger:=dmNivo4.tblNivo4.FieldByName('TARIFA_ID').AsInteger;
    end;
  end;

end;

end.
