unit DialogPrazenTool1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Wwdbigrd, Wwdbgrid, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, ComCtrls,
  DBCtrls, ToolWin;

type
  TdlgPrazenTool1 = class(TForm)
    StatusBar: TStatusBar;
    ToolBar1: TToolBar;
    btnNew: TToolButton;
    ToolButton22: TToolButton;
    ToolButton3: TToolButton;
    ToolButton23: TToolButton;
    ToolButton12: TToolButton;
    ToolButton13: TToolButton;
    ToolButton14: TToolButton;
    ToolButton17: TToolButton;
    ToolButton15: TToolButton;
    ToolButton20: TToolButton;
    ToolButton16: TToolButton;
    ToolButton21: TToolButton;
    btnOK: TToolButton;
    ToolButton24: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    ImageDbHot: TImageList;
    ImageDb: TImageList;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgPrazenTool1: TdlgPrazenTool1;

implementation

{$R *.DFM}

procedure TdlgPrazenTool1.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TdlgPrazenTool1.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := True;
//  if ModalResult=mrOk then

end;

end.
