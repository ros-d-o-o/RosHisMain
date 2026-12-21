unit VCVmain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, VCVision, StdCtrls;

type


  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    btnRegister: TButton;
    btnCreateInterface: TButton;
    btnCheckIn: TButton;
    btnLoadIni: TButton;
    
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btnRegisterClick(Sender: TObject);
    procedure btnCreateInterfaceClick(Sender: TObject);
    procedure btnCheckInClick(Sender: TObject);
    procedure btnLoadIniClick(Sender: TObject);
  

    
  private

    { Private declarations }
  public
    { Public decl arations }
    

  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}





procedure TForm1.Button1Click(Sender: TObject);
begin
  if not VCVision.BringVisionToFront then ShowMessage('Napaka. Vision ni zagnan.');
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  if not VCVision.MinimizeVision then ShowMessage('Napaka. Vision ni zagnan.');
end;

procedure TForm1.btnRegisterClick(Sender: TObject);
begin
  VCVision.RegisterToVision;

end;

procedure TForm1.btnCreateInterfaceClick(Sender: TObject);
begin
  if not VCVision.CreateInterface then ShowMessage('Napaka');
  VCVision.user.Id:= '1';
  VCVision.user.Name:= 'Janko';
  VCVision.user.LastName:= 'ROS';
end;


procedure TForm1.btnCheckInClick(Sender: TObject);
begin
//  VCVision.CheckIn('101', 'Single Room', Now, Now + 1,'Regular Guest',  'Janez', 'Novak');
  VCVision.CheckIn('101', 'Single Room', Now + 1,'Regular Guest',  'Janez', 'Novak','11');
end;

procedure TForm1.btnLoadIniClick(Sender: TObject);
begin
  if not VCVision.InitParams('Vision.ini') then ShowMessage('Napaka.');
end;

end.
