unit FormTest;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.DBCtrls,
  Vcl.DBCGrids, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ComCtrls;

type
  TfrmTestSplitter = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Splitter1: TSplitter;
    sqlHISOpomba: TFDQuery;
    DBNavigator1: TDBNavigator;
    DBMemo1: TDBMemo;
    DataSource1: TDataSource;
    sqlHISOpombaZA_BRANJE: TFloatField;
    sqlHISOpombaV_UPORABI: TFloatField;
    sqlHISOpombaKOLICINA: TFloatField;
    sqlHISOpombaDATUM_SPREMEMBE: TDateTimeField;
    sqlHISOpombaCENA: TFloatField;
    sqlHISOpombaALARM_PREJEMNIK: TStringField;
    sqlHISOpombaALARM_STATUS: TFloatField;
    sqlHISOpombaALARM_STATUS_OPIS: TStringField;
    sqlHISOpombaALARM_DATUM: TDateTimeField;
    sqlHISOpombaZA_STRM_ID: TFloatField;
    sqlHISOpombaSTR_MESTO_NAZIV: TStringField;
    sqlHISOpombaAI: TFloatField;
    sqlHISOpombaIZVOR_ID: TFloatField;
    sqlHISOpombaNAZIV_IZVOR: TStringField;
    sqlHISOpombaIZVOR_BARVA: TFloatField;
    sqlHISOpombaID: TFloatField;
    sqlHISOpombaID_D: TFloatField;
    sqlHISOpombaOPOMBA: TMemoField;
    sqlHISOpombaDATUM_VPISA: TDateTimeField;
    sqlHISOpombaDATUM_VELJ_OD: TDateTimeField;
    sqlHISOpombaDATUM_VELJ_DO: TDateTimeField;
    sqlHISOpombaOSEBA_ID: TFloatField;
    sqlHISOpombaNAZIV_OSEBA: TStringField;
    sqlHISOpombaTIP_ID: TFloatField;
    Button1: TButton;
    Edit1: TEdit;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Panel3: TPanel;
    PanelOpomba1: TPanel;
    Button2: TButton;
    Panel5: TPanel;
    Button3: TButton;
    PanelOpomba2: TPanel;
    Button4: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Edit1Exit(Sender: TObject);
    procedure Button1Enter(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
//    procedure Edit1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTestSplitter: TfrmTestSplitter;

implementation

{$R *.dfm}

uses DataROpomba, FormROpombe;

var buttonEnteredFocus: Boolean;

procedure TfrmTestSplitter.Button1Click(Sender: TObject);
begin
  ShowMessage('Klik na gumb');
end;

//procedure TfrmTestSplitter.Edit1Change(Sender: TObject);
//begin
//  ShowMessage('OnChange iz edita');
//end;

procedure TfrmTestSplitter.Button1Enter(Sender: TObject);
begin
  buttonEnteredFocus := True;
end;

procedure TfrmTestSplitter.Button2Click(Sender: TObject);
var
  OpombeParams: TOpombeParameters;
  dataOpombe :TdmROpombe;
  frmOpombeCenik: TfrmROpombe;
begin
  // Naložimo opombe

    with OpombeParams do
    begin
      Dovoljenje_Urejanje := True;
      Dovoljenje_UrejanjeVseh := False;
      Dovoljenje_TekocaOseba := 9999;
      Pogled_FilterPoTipu := True;
      Pogled_FilterPoIzvoru := False;
      Pogled_OmogociZgoscenPogled := True;
      Pogled_ZgoscenPogledPrivzeto := False;
      STRM_SamoDoloceneDestinacije := '';
      STRM_RecepZdravParameter := '';
      STRM_TekociObrat := 0;
    end;
    // Naredimo novo instanco forme
    frmOpombeCenik := TfrmROpombe.Create(PanelOpomba1);
//    dataOpombe := TdmTOpombe.Create(Self);
//    frmOpombeCenik := TfrmTOpombe.Create(dataOpombe);
    frmOpombeCenik.NaloziOpombe(1, // Izvor opombe - Cenik
                                1661, // ID - v tem primeru ID cenika
                                0, // To je drugi id (za doloèilo kjer rabimo rezervacijo(prvi id) in doèilo)
                                OpombeParams, // Parametri opomb
                                PanelOpomba1); // Panela v katero se bo naložila opomba
end;

procedure TfrmTestSplitter.Button3Click(Sender: TObject);
var
  OpombeParams: TOpombeParameters;
  frmOpombePogodbe: TfrmROpombe;
begin

    with OpombeParams do
    begin
      Dovoljenje_Urejanje := True;
      Dovoljenje_UrejanjeVseh := False;
      Dovoljenje_TekocaOseba := 9999;
      Pogled_FilterPoTipu := True;
      Pogled_FilterPoIzvoru := False;
      Pogled_OmogociZgoscenPogled := True;
      Pogled_ZgoscenPogledPrivzeto := False;
      STRM_SamoDoloceneDestinacije := '';
      STRM_RecepZdravParameter := '';
      STRM_TekociObrat := 0;
    end;
    // Naredimo novo instanco forme
    frmOpombePogodbe := TfrmROpombe.Create(PanelOpomba2);
//    dataOpombe := TdmTOpombe.Create(Self);
//    frmOpombePogodbe := TfrmTOpombe.Create(dataOpombe);
    frmOpombePogodbe.TOpombeInputIDsListAdd(2, 722, 0);
    frmOpombePogodbe.TOpombeInputIDsListAdd(1, 1678, 0);
    frmOpombePogodbe.NaloziOpombe(OpombeParams, // Parametri opomb
                                  PanelOpomba2); // Panela v katero se bo naložila opomba
end;

procedure TfrmTestSplitter.Button4Click(Sender: TObject);
var
  OpombeParams: TOpombeParameters;
  frmOpombePogodbe: TfrmROpombe;
begin

    with OpombeParams do
    begin
      Dovoljenje_Urejanje := True;
      Dovoljenje_UrejanjeVseh := False;
      Dovoljenje_TekocaOseba := 9999;
      Pogled_FilterPoTipu := True;
      Pogled_FilterPoIzvoru := True;
      Pogled_OmogociZgoscenPogled := True;
      Pogled_ZgoscenPogledPrivzeto := False;
      STRM_SamoDoloceneDestinacije := '';
      STRM_RecepZdravParameter := '';
      STRM_TekociObrat := 0;
    end;
    // Naredimo novo instanco forme
    frmOpombePogodbe := TfrmROpombe.Create(nil);
//    dataOpombe := TdmTOpombe.Create(Self);
//    frmOpombePogodbe := TfrmTOpombe.Create(dataOpombe);
    frmOpombePogodbe.TOpombeInputIDsListAdd(2, 722, 0);
    frmOpombePogodbe.TOpombeInputIDsListAdd(1, 1678, 0);
    frmOpombePogodbe.NaloziOpombe(OpombeParams, // Parametri opomb
                                  nil); // Panela v katero se bo naložila opomba
end;

procedure TfrmTestSplitter.Edit1Exit(Sender: TObject);
begin
  ShowMessage('Exit iz edita');
  if buttonEnteredFocus then Button1.Click;

end;

end.
