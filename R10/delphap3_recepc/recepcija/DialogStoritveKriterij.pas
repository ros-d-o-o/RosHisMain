unit DialogStoritveKriterij;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, DBCtrls, Mask;

type
  TdlgStoritveKriterij = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    DBLookupComboBox3: TDBLookupComboBox;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit4: TDBEdit;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Spreminjanje;
  end;

var
  dlgStoritveKriterij: TdlgStoritveKriterij;

implementation

uses DataStoritve, DataStor_kriterij, DialogOsnova;

{$R *.DFM}

procedure TdlgStoritveKriterij.Spreminjanje;
begin
  dmStoritve.tblStoritve.Edit;
  case dmStoritve.TekociKrit of
    1 : begin
          DBEdit4.DataField := 'KRITERIJ_ID_1';
          DBLookupComboBox3.DataField := 'KRITERIJ_ID_1';
        end;
    2 : begin
          DBEdit4.DataField := 'KRITERIJ_ID_2';
          DBLookupComboBox3.DataField := 'KRITERIJ_ID_2';
        end;
    3 : begin
          DBEdit4.DataField := 'KRITERIJ_ID_3';
          DBLookupComboBox3.DataField := 'KRITERIJ_ID_3';
        end;
    4 : begin
          DBEdit4.DataField := 'KRITERIJ_ID_4';
          DBLookupComboBox3.DataField := 'KRITERIJ_ID_4';
        end;
  end;
  ActiveControl := DBLookupComboBox3;
  if ShowModal=mrOk then
    begin
      dmStoritve.tblStoritve.Post;
    end
  else
    dmStoritve.tblStoritve.Cancel;
end;

procedure TdlgStoritveKriterij.FormCreate(Sender: TObject);
begin
  OnKeyPress := dlgOsnova.FormKeyPress;
end;

end.
