program FDs_Prenos;

uses
  Forms,
  FormMain in 'FormMain.pas' {FrmMain},
  BazeROS in 'BazeROS.pas' {dmBazeROS: TDataModule},
  Comm_Glob in 'Comm_Glob.pas',
  DataHotel in 'DataHotel.pas' {dmHotel: TDataModule},
  StrFunc in '..\NewLib\StrFunc.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmHotel, dmHotel);
  Application.CreateForm(TFrmMain, FrmMain);
  Application.Run;
end.
