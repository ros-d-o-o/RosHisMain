unit FormMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, FormTest;

type
  TfrmMain = class(TForm)
    TestOpombe: TButton;
    Button3: TButton;
    procedure btnOpombeClick(Sender: TObject);
    procedure btnTestOpombe2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TestOpombeClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btnPristopnicaClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

uses DataROpomba, formROpombe; //unittestopombe2,   FormPcrmPartnerji,
  //FormtestFdq, FormPristopnica; //, UnitTestOpombe2;

procedure TfrmMain.btnOpombeClick(Sender: TObject);
//var
//  Izvor : TQueryParams;
begin
////  if frmRopombe=nil then
////    Application.CreateForm(TfrmRopombe, frmRopombe);
//
//  with Izvor do begin
//    Cenik :=  0;//sqlStoritveRezervPOGODBA_ID.AsInteger;
//    Pogodba := 0;//dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger;
//    Rezervac := 366443; //dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
//    Dolocilo := 0;//dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;
//    Prijava := 0;
//    Gost := 0;//dmDolocila.tblDolocilaGOST_ID.AsInteger;
//    Racun := 0;
//  end;
//
//  //dmOpombe.OpombaInit := true;
//  dmTOpombe.SetQueryParameters(Izvor);
//
//  dmTOpombe.SetIzvor(3);  //doloèilo
//  dmTOpombe.SetTip(7);    //rezervacija
//  dmTOpombe.SetID(366443,1);//(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger);
//  //dmROpomba.OpombaInit := false;
//
////  if dlgOpombe.Visible then
////    dlgOpombe.RefreshOpombe();
//  frmRopombe.ShowModal;
end;

procedure TfrmMain.btnPristopnicaClick(Sender: TObject);
begin
//try
//  Application.CreateForm(TfrmPristopnica, frmPristopnica);
//  frmPristopnica.showmodal;
//finally
//  frmPristopnica.free;
//end;

end;

procedure TfrmMain.btnTestOpombe2Click(Sender: TObject);
begin
//  Application.CreateForm(tFrmUnitTestOpombe2, FrmUnitTestOpombe2);
//  FrmUnitTestOpombe2.showmodal;

end;

procedure TfrmMain.Button1Click(Sender: TObject);
begin
// if frmPcrmPartnerji=nil then
//   Application.CreateForm(TfrmPcrmPartnerji, frmPcrmPartnerji);
// frmPcrmPartnerji.ShowModal;
// frmPcrmPartnerji.WindowState := wsMaximized;
end;

procedure TfrmMain.Button3Click(Sender: TObject);
begin
  frmTestSplitter.ShowModal;
end;

procedure TfrmMain.FormShow(Sender: TObject);
begin
  //Application.CreateForm(TfrmPcrmPartnerji, frmPcrmPartnerji);
  //frmPcrmPartnerji.ShowModal;


  //Application.CreateForm(tfrmUnitTestOpombe1,frmUnitTestOpombe1)
//  Application.CreateForm(TfrmRopombe, frmRopombe);
  //frmRopombe.showModal;
end;

procedure TfrmMain.TestOpombeClick(Sender: TObject);
begin
  Application.CreateForm( TfrmROpombe, frmROpombe);
  frmROpombe.showModal;
end;

end.
