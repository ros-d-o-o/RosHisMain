program BtrDrv;

uses
  Forms,
  Main in 'Main.pas' {Form1},
  Btr in 'Btr.pas',
  BtrAlias in 'Btralias.pas',
  BtrDdf in 'BtrDdf.pas',
  Btrfdesc in 'BtrFDesc.pas',
  DBTables in 'Dbtables.pas',
  BtrAPIW in 'Btrapiw.pas',
  BtrErr in 'BtrErr.pas',
  BtrTypes in 'BtrTypes.pas',
  BtrCursor in 'BtrCursor.pas',
  BtrConst in 'BtrConst.pas',
  Db in 'db.pas',
  BtrProcs in 'BtrProcs.pas',
  BtrTableCursor in 'BtrTableCursor.pas',
  sqlapi32 in 'Sqlapi32.pas',
  BtrSQLCursor in 'BtrSQLCursor.PAS',
  BdeProv in 'bdeprov.pas',
  DBCtrls in 'DBCtrls.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
