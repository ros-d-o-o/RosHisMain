unit DialogOcenaAlotma;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DIALOGOSNOVA, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls;

type
  TdlgOcenaAlotma = class(TdlgOsnova)
    cbObrat: TComboBox;
    Label1: TLabel;
    edTipProstora: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    cbTipProstora: TDBLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edTipProstoraKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgOcenaAlotma: TdlgOcenaAlotma;

implementation

uses DataRezervacije, RecpGlob, DataOcenaAlotma;

{$R *.DFM}

procedure TdlgOcenaAlotma.FormShow(Sender: TObject);
var
  Obrat : Integer;
begin
  inherited;
  Obrat := dmOcenaAlotma.tblOcenaAlotmaOBRAT_ID.AsInteger;
  if Obrat<0 then
    Obrat := 0;
  cbObrat.ItemIndex := PozicijaObrata(Obrat);
end;

procedure TdlgOcenaAlotma.cbObratChange(Sender: TObject);
begin
  dmOcenaAlotma.tblOcenaAlotmaOBRAT_ID.AsInteger := SifraObrataIzPozicije(cbObrat.ItemIndex);
end;

procedure TdlgOcenaAlotma.FormCreate(Sender: TObject);
begin
  inherited;
  with cbObrat do
    begin
      Items.Assign(SeznamObratov);
      ItemIndex := PozicijaObrata(RecpGlob.TekociObrat);
    end;
end;

procedure TdlgOcenaAlotma.edTipProstoraKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      ActiveControl := cbTipProstora;
      cbTipProstora.DropDown;
      Key := 0;
    end;
end;

end.
