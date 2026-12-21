unit DialogPrazen;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Wwdbigrd, Wwdbgrid, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, ComCtrls,
  DBCtrls;

type
  TdlgPrazen = class(TForm)
    StatusBar: TStatusBar;
    pnlButtons: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnOkClick(Sender: TObject);
  private
    { Private declarations }
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
  public
    { Public declarations }
  end;

var
  dlgPrazen: TdlgPrazen;

implementation

{$R *.DFM}

procedure TdlgPrazen.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    begin
      Key := #0;
      exit;
    end;
  if Key = #10 then
    begin
      Key := #0;
      exit;
    end
  else if Key <> #13 then
    Exit;                           { if isnt's an enter key }
  with Sender as TForm do
    if (ActiveControl is TDBLookupComboBox) and TDBLookupComboBox(ActiveControl).ListVisible then
      { nic }
//    else if (ActiveControl is TComboBox) and TComboBox(ActiveControl).ListVisible then
//      { nic }
    else if (ActiveControl is TDBMemo) then
      { nic }
    else if (ActiveControl is TDBGrid) or (ActiveControl is TwwDBGrid)then      { if it is a TDBGrid }
      begin
        with TDBGrid(ActiveControl) do
          if selectedindex < (fieldcount -1) then  { increment the field }
            selectedindex := selectedindex +1
          else
            selectedindex := 0;
      end
    else { if not on a TDBGrid or TDBMemo }
      begin
        Key := #0;                                 { eat enter key }
        Perform(WM_NEXTDLGCTL, 0, 0);              { move to next control }
      end;
end;

procedure TdlgPrazen.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := True;
//  if ModalResult=mrOk then

end;
procedure TdlgPrazen.KeyDown(var Key: Word; Shift: TShiftState);
begin
   if (ssCtrl in Shift) and (Key=VK_RETURN) then
     begin
       btnOkClick(Self);
       Key := 0;
     end
   else
     inherited;
end;


procedure TdlgPrazen.btnOkClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

end.
