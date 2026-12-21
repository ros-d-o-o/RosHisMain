unit VCVmain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, inhova, StdCtrls;

type


  TForm1 = class(TForm)
    Label1: TLabel;
    btnCreateInterface: TButton;
    btnCheckIn: TButton;
    btnLoadIni: TButton;
    btnCheckOut: TButton;
    btnReplace: TButton;
    btnWriteCard: TButton;
    memoSkupine: TMemo;
    memoKartice: TMemo;
    btnGetCID: TButton;
    Label2: TLabel;
    lblCID: TLabel;
    Button1: TButton;
    procedure btnCheckInClick(Sender: TObject);
    procedure btnLoadIniClick(Sender: TObject);
    procedure btnCheckOutClick(Sender: TObject);
    procedure btnReplaceClick(Sender: TObject);
    procedure btnWriteCardClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnGetCIDClick(Sender: TObject);
    procedure btnCreateInterfaceClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  

    
  private

    { Private declarations }
  public
    { Public decl arations }
    

  end;

var
  Form1: TForm1;
  INH: TInhova;

implementation

{$R *.DFM}





procedure TForm1.btnCheckInClick(Sender: TObject);
begin


  INH.CheckIn('103',  Now + 5,  1);
end;

procedure TForm1.btnLoadIniClick(Sender: TObject);
begin
  if not INH.InitParams('Vision.ini') then ShowMessage('Napaka.');
end;

procedure TForm1.btnCheckOutClick(Sender: TObject);
begin
   INH.CheckOut('103');
end;

procedure TForm1.btnReplaceClick(Sender: TObject);
begin
  INH.CopyCard('103',  Now + 5,  1);
end;

procedure TForm1.btnWriteCardClick(Sender: TObject);
begin
  INH.WriteCard;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  INH.AutoDestroy;
end;

procedure TForm1.btnGetCIDClick(Sender: TObject);
begin
  lblCID.Caption:= INH.CardId;
end;

procedure TForm1.btnCreateInterfaceClick(Sender: TObject);
begin

  INH:= TInhova.AutoCreate;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  INH.DisconnectFromServer;
end;

end.
