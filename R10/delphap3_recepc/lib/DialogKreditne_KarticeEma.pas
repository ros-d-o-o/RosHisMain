unit DialogKreditne_KarticeEma;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, wwdbedit, Wwdotdot, Wwdbcomb, Mask, wwdblook;

type
  TDlgKreditne_KarticeEma = class(TForm)
    MESt_Kartice: TMaskEdit;
    MEVeljavnost: TMaskEdit;
    Label1: TLabel;
    Label3: TLabel;
    CBTip_Kartice: TComboBox;
    Label4: TLabel;
    MEPodTip: TMaskEdit;
    LblPodTip: TLabel;
    EditDummy: TEdit;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure MEPodTipEnter(Sender: TObject);
    procedure CBTip_KarticeExit(Sender: TObject);
    procedure MEPodTipExit(Sender: TObject);
    procedure EditDummyEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DlgKreditne_KarticeEma: TDlgKreditne_KarticeEma;

implementation

uses DataEma, DataSQL;

{$R *.DFM}

procedure TDlgKreditne_KarticeEma.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
 If Key = #13 Then
  If MEVeljavnost.Focused Then
   Begin
    Key := #0;
    ModalResult := mrOk;
   End;

  if (Key <> #13)Or(CBTip_Kartice.DroppedDown)  then Exit;                           { if isnt's an enter key }
  with Sender as TForm do
      begin
        Key := #0;                                 { eat enter key }
        Perform(WM_NEXTDLGCTL, 0, 0);              { move to next control }
      end;

end;

procedure TDlgKreditne_KarticeEma.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

 If Key = vk_Escape Then
  Begin
   Key := 0;
   Modalresult :=MrCancel;
  End;
end;

procedure TDlgKreditne_KarticeEma.FormCreate(Sender: TObject);
begin
Try
 CBTip_Kartice.Items.Clear;
 dmSQL.Query('SELECT NAZIV FROM TIP_KARTICE','GASTRO');
 While Not dmSQL.SQL.EOF Do
  Begin
   CBTip_Kartice.Items.Add(dmSQL.SQL.FieldByName('NAZIV').AsString);
   dmSQL.SQL.Next;
  End;
Except
End;
  Try
   CBTip_Kartice.ItemIndex := 0;
  Except
  End;
end;

procedure TDlgKreditne_KarticeEma.FormShow(Sender: TObject);
begin
  CBTip_Kartice.SetFocus;
  CBTip_KarticeExit(Sender);
//  CBTip_Kartice
end;

procedure TDlgKreditne_KarticeEma.MEPodTipEnter(Sender: TObject);
begin
 MePodTip.SelectAll;
end;

procedure TDlgKreditne_KarticeEma.CBTip_KarticeExit(Sender: TObject);
begin

 If (Trim(MESt_Kartice.Text)<>'') And (DMEma.Tip_Kartice(MESt_Kartice.Text)='PET') Then
  Begin
   MEPodtip.Visible := True;
   MEPodtip.Enabled := True;
   LblPodtip.Visible := True;
  End Else
  Begin
   MEPodtip.Visible := False;
   MEPodtip.Enabled := False;
   LblPodtip.Visible := False;
  End;
end;

procedure TDlgKreditne_KarticeEma.MEPodTipExit(Sender: TObject);
begin
 MePodtip.Text := Trim(MePodtip.Text); 
end;

procedure TDlgKreditne_KarticeEma.EditDummyEnter(Sender: TObject);
begin
 Perform(WM_NEXTDLGCTL, 0, 0); 
end;

end.
