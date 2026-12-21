unit VCVmain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, VingCard, StdCtrls;

type


  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    btnRegister: TButton;
    btnCreateInterface: TButton;
    btnCheckIn: TButton;
    btnLoadIni: TButton;
    btnGroups: TButton;
    btnAddr: TButton;
    btnCheckOut: TButton;
    btnReplace: TButton;
    btnWriteCard: TButton;
    btnUnregister: TButton;
    memoSkupine: TMemo;
    memoKartice: TMemo;
    btnGetCID: TButton;
    Label2: TLabel;
    lblCID: TLabel;
    
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btnRegisterClick(Sender: TObject);
    procedure btnCreateInterfaceClick(Sender: TObject);
    procedure btnCheckInClick(Sender: TObject);
    procedure btnLoadIniClick(Sender: TObject);
    procedure btnGroupsClick(Sender: TObject);
    procedure btnAddrClick(Sender: TObject);
    procedure btnCheckOutClick(Sender: TObject);
    procedure btnReplaceClick(Sender: TObject);
    procedure btnWriteCardClick(Sender: TObject);
    procedure btnUnregisterClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnGetCIDClick(Sender: TObject);
  

    
  private

    { Private declarations }
  public
    { Public decl arations }
    

  end;

var
  Form1: TForm1;
  VC: TVingCard;

implementation

{$R *.DFM}





procedure TForm1.Button1Click(Sender: TObject);
begin
  if not VC.BringVisionToFront then ShowMessage('Napaka. Vision ni zagnan.');
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  if not VC.MinimizeVision then ShowMessage('Napaka. Vision ni zagnan.');
end;

procedure TForm1.btnRegisterClick(Sender: TObject);
begin
  VC.RegisterToVision;

end;

procedure TForm1.btnCreateInterfaceClick(Sender: TObject);
begin
  if VC.CreateInterface then
  begin
    VC.user.Id:= '1';
    VC.user.Name:= 'Janko';
    VC.user.LastName:= 'ROS';
  end;
end;


procedure TForm1.btnCheckInClick(Sender: TObject);
begin
  VC.data.generic:='generic';
  VC.data.track1:= 'TRACK1';
  VC.data.track2:= '1234567';
  //VC.kopije:= '3';
  VC.skupina:= 'Regular Guest';
  VC.tipKarte:= 'Single Room';
  VC.CheckIn('101',  Now + 5,  'Janez', 'Novak', '12345');
end;

procedure TForm1.btnLoadIniClick(Sender: TObject);
begin
  if not VC.InitParams('Vision.ini') then ShowMessage('Napaka.');
end;

procedure TForm1.btnGroupsClick(Sender: TObject);
begin
  VC.GetGroups;
  memoSkupine.Lines:= VC.skupine;
  memoKartice.Lines:= VC.tipiKartic;
end;

procedure TForm1.btnAddrClick(Sender: TObject);
begin
  ShowMessage(VC.GetAddresForWorkstation('DS34-JANKO'));

end;

procedure TForm1.btnCheckOutClick(Sender: TObject);
begin
   VC.CheckOut('101', '12345');
end;

procedure TForm1.btnReplaceClick(Sender: TObject);
begin
  VC.ReplaceCard('12345');
end;

procedure TForm1.btnWriteCardClick(Sender: TObject);
begin

    VC.data.track1:= 'track1';
    VC.data.track2:= 'track2';
    VC.data.generic:= 'generic';
    VC.WriteCard;
  
end;

procedure TForm1.btnUnregisterClick(Sender: TObject);
begin
  VC.UnregisterFormVision;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  VC:= TVingCard.AutoCreate;
  memoSkupine.Lines:= VC.skupine;
  memoKartice.Lines:= VC.tipiKartic;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  VC.AutoDestroy;
end;

procedure TForm1.btnGetCIDClick(Sender: TObject);
begin
  lblCID.Caption:= VC.CardId;
end;

end.
