unit DialogSTRM;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls,
  wwdbedit, Wwdotdot, Wwdbcomb, Db, Wwdatsrc;

type
  TdlgSTRM = class(TdlgOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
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
    edTipstrm: TDBEdit;
    cbTipstrm: TwwDBComboBox;
    Label12: TLabel;
    DBEdit11: TDBEdit;
    procedure cbTipstrmExit(Sender: TObject);
    procedure cbTipstrmChange(Sender: TObject);
    procedure edTipstrmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit11KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgSTRM: TdlgSTRM;

implementation

uses DataSTRM;

{$R *.DFM}

procedure TdlgSTRM.cbTipstrmExit(Sender: TObject);
begin
  inherited;
  edTipstrm.Refresh;
end;

procedure TdlgSTRM.cbTipstrmChange(Sender: TObject);
begin
  inherited;
  edTipstrm.Refresh;

end;

procedure TdlgSTRM.edTipstrmKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = Vk_F2  then Begin
     Key:=0;
     ActiveControl:=cbTipstrm;
     cbTipStrm.DropDown;
  end;
end;

procedure TdlgSTRM.DBEdit11KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sif, naz : string;
begin
  inherited;
  if Key = Vk_F2  then Begin
     Key:=0;
     if ListaObrat(sif, naz) then
        dmStrm.tblSTRMOCE_STR_MESTO_ID.AsInteger:=StrToInt(Sif);
  end;

end;

initialization
  RegisterClass(TdlgSTRM);
end.
