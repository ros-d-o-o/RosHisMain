unit DialogCenikGl;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogMDOsnova, wwDialog, Wwlocate, wwSpeedButton, wwDBNavigator,
  Buttons, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, ExtCtrls, ComCtrls,
  DBCtrls, wwdbdatetimepicker, Mask;

type
  TdlgCenikGl = class(TdlgMDOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label6: TLabel;
    cbStrm: TDBLookupComboBox;
    Label5: TLabel;
    dtDatum: TwwDBDateTimePicker;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBMemo1: TDBMemo;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgCenikGl: TdlgCenikGl;

implementation

uses DataCenikGl, DataCenikVr, Globals;

{$R *.DFM}

procedure TdlgCenikGl.FormShow(Sender: TObject);
begin
  inherited;
  GostCenik:=dmCenikGl.tblCenikGlCENIK_ID.AsInteger;
  dmCenikVr.Tabela.Odpri;
end;

procedure TdlgCenikGl.FormCreate(Sender: TObject);
begin
  inherited;
  FdataModuleSpodaj:=dmCenikVr;
end;

end.
