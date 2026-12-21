unit FormTeleUtil;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, ComCtrls, Menus;

type
  TfrmTeleUtil = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    btnIn_Out: TButton;
    btnImpulzi: TButton;
    Button1: TButton;
    MainMenu1: TMainMenu;
    procedure btnIn_OutClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnImpulziClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTeleUtil: TfrmTeleUtil;

implementation

uses FormCheckInOut, Global_params, Form_Impulzi, FormSintImpulzi,
  AppGlob, UnitPrivilegiji;

{$R *.DFM}

procedure TfrmTeleUtil.btnIn_OutClick(Sender: TObject);
begin
  frmCheckInOut.ShowModal;
end;

procedure TfrmTeleUtil.FormShow(Sender: TObject);

  procedure NastaviGumbe;
  var
    i : integer;
  begin
    for i := 0 to frmTeleUtil.ComponentCount - 1 do begin

      if (frmTeleUtil.Components[i] is TButton) AND
         (frmTeleUtil.Components[i] as TButton).Visible then
        (frmTeleUtil.Components[i] as TButton).Enabled := privilegiji.dovoljeno(false,(frmTeleUtil.Components[i] as TButton).Caption);

    end;
  end;

begin
  if CheckPTT_prm>0 then
    btnIn_Out.Visible := true
  else
    btnIn_Out.Visible := false;

  if PrioriteteDaNe then begin
    try
      privilegiji.Nastavi_Menije(true,MainMenu1,AppGlob.Uporabnik,72);

      NastaviGumbe;
    except
    end;
  end;
end;

procedure TfrmTeleUtil.btnImpulziClick(Sender: TObject);
begin
  frm_Impulzi.ObdelajImpulze;
end;

procedure TfrmTeleUtil.Button1Click(Sender: TObject);
begin
  frmSintImpulzi.ObdelajImpulze;
end;

end.
