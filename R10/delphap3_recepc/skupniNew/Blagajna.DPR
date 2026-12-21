program Blagajna;

uses
  Forms,
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  TMDataM in '..\NewLib\TMDataM.pas' {MDataModule: TDataModule},
  DataOsnova in '..\NewLib\DataOsnova.pas' {dmOsnova: TDataModule},
  FormEmpty in '..\NewLib\FormEmpty.pas' {frmEmpty},
  FormOsnova in '..\NewLib\FormOsnova.pas' {frmOsnova},
  DialogOsnova in '..\NewLib\DialogOsnova.pas' {dlgOsnova},
  AppGlob in '..\NewLib\Appglob.pas',
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  Globals in 'Globals.pas',
  BazeROS in 'BazeROS.pas' {dmBazeROS: TDataModule},
  DataKronologija in '..\Skupni\DataKronologija.pas' {dmKronologija: TDataModule},
  FormKronolog in '..\Skupni\FormKronolog.pas' {frmKronologija},
  DataPrijavaOsnova in '..\Skupni\DataPrijavaOsnova.pas' {dmPrijavaOsnova: TDataModule},
  DataPrijava in '..\Skupni\DataPrijava.pas' {dmPrijava: TDataModule},
  FormPrijava in '..\Skupni\FormPrijava.pas' {frmPrijava},
  FormSpremembaGesla in '..\Skupni\FormSpremembaGesla.pas' {frmSpremembaGesla},
  DataVrstePrometa in 'DataVrstePrometa.pas' {dmVrstePrometa: TDataModule},
  DataStrm in 'DataStrm.pas' {dmStrm: TDataModule},
  DialogSTRM in 'DialogSTRM.pas' {dlgSTRM},
  FormStrm in 'FormStrm.pas' {frmStrm},
  RecError in '..\lib\recerror.pas' {ReconcileErrorForm},
  FormVrstePrometa in 'FormVrstePrometa.pas' {frmVrstePrometa},
  DialogVrstePrometa in 'DialogVrstePrometa.pas' {dlgVrstePrometa},
  ReportOsnova in 'ReportOsnova.pas' {QRosnova: TQuickRep},
  dataOsebje in 'dataOsebje.pas' {dmOsebje: TDataModule},
  FormOsebje in 'FormOsebje.pas' {frmOsebje},
  DialogOsebje in 'DialogOsebje.pas' {dlgOsebje},
  FormPrazna in '..\NewLib\FormPrazna.pas' {frmPrazna},
  FormSQL in '..\lib\FormSQL.pas' {frmSQL},
  DataAIOsnova in '..\Skupni\DataAIOsnova.pas' {dmAIOsnova: TDataModule},
  FormPogojiOsnova in '..\lib\FormPogojiOsnova.pas' {frmPogojiOsnova},
  DataNivo1 in 'DataNivo1.pas' {dmNivo1: TDataModule},
  DataNivo2 in 'DataNivo2.pas' {dmNivo2: TDataModule},
  DataNivo3 in 'DataNivo3.pas' {dmNivo3: TDataModule},
  DataEM in 'DataEM.pas' {dmEM: TDataModule},
  DataNivo4 in 'DataNivo4.pas' {dmNivo4: TDataModule},
  FormNivo1 in 'FormNivo1.pas' {frmNivo1},
  FormNivo2 in 'FormNivo2.pas' {frmNivo2},
  FormNivo3 in 'FormNivo3.pas' {frmNivo3},
  FormNivo4 in 'FormNivo4.pas' {frmNivo4},
  FormEM in 'FormEM.pas' {frmEM},
  DialogNivo1 in 'DialogNivo1.pas' {dlgNivo1},
  DialogNivo2 in 'DialogNivo2.pas' {dlgNivo2},
  DialogNivo3 in 'DialogNivo3.pas' {dlgNivo3},
  DialogEM in 'DialogEM.pas' {dlgEM},
  DataValute in 'DataValute.pas' {dmValute: TDataModule},
  FormValute in 'FormValute.pas' {frmValute},
  DialogValute in 'DialogValute.pas' {dlgValute},
  MainSifranti in 'MainSifranti.pas' {MainFormSifranti};

{$R *.RES}

begin
//  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TBlagForm, BlagForm);
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmKronologija, dmKronologija);
  Application.CreateForm(TdmPrijava, dmPrijava);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmStrm, dmStrm);
  Application.CreateForm(TdmOsebje, dmOsebje);
  Application.CreateForm(TdmVrstePrometa, dmVrstePrometa);
  Application.CreateForm(TdlgSTRM, dlgSTRM);
  Application.CreateForm(TfrmStrm, frmStrm);
  Application.CreateForm(TfrmVrstePrometa, frmVrstePrometa);
  Application.CreateForm(TdlgVrstePrometa, dlgVrstePrometa);
  Application.CreateForm(TfrmOsebje, frmOsebje);
  Application.CreateForm(TdlgOsebje, dlgOsebje);
  Application.CreateForm(TfrmSQL, frmSQL);
  Application.CreateForm(TdmNivo1, dmNivo1);
  Application.CreateForm(TdmNivo2, dmNivo2);
  Application.CreateForm(TdmNivo3, dmNivo3);
  Application.CreateForm(TdmEM, dmEM);
  Application.CreateForm(TdmNivo4, dmNivo4);
  Application.CreateForm(TfrmNivo1, frmNivo1);
  Application.CreateForm(TfrmNivo2, frmNivo2);
  Application.CreateForm(TfrmNivo3, frmNivo3);
  Application.CreateForm(TfrmNivo4, frmNivo4);
  Application.CreateForm(TfrmEM, frmEM);
  Application.CreateForm(TdlgNivo1, dlgNivo1);
  Application.CreateForm(TdlgNivo2, dlgNivo2);
  Application.CreateForm(TdlgNivo3, dlgNivo3);
  Application.CreateForm(TdlgEM, dlgEM);
  Application.CreateForm(TdmValute, dmValute);
  Application.CreateForm(TfrmValute, frmValute);
  Application.CreateForm(TdlgValute, dlgValute);
  if not dmPrijava.Prijava then
     Application.Terminate
  else
       Application.Run;
end.
