unit FormStoritveZaIzbiro;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormStoritveOsnova, StdCtrls, Buttons, Grids, DBGrids, ExtCtrls, ComCtrls,
  DB, DBCtrls;

type
  TfrmStoritveZaIzbiro = class(TfrmStoritveOsnova)
    Panel2: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure tblStoritveFilterRecord(DataSet: TDataSet;var Accept: Boolean);
  public
    { Public declarations }
  end;

var
  frmStoritveZaIzbiro: TfrmStoritveZaIzbiro;

implementation

uses Global_params;

{$R *.DFM}

procedure TfrmStoritveZaIzbiro.FormCreate(Sender: TObject);
begin
  inherited;
  FdmStoritve.tblStoritve.OnFilterRecord := tblStoritveFilterRecord;
  FdmStoritve.tblStoritve.Filtered := True;
  FdmStoritve.tblStoritve.Refresh;
end;

procedure TfrmStoritveZaIzbiro.tblStoritveFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  {Accept := FdmStoritve.tblStoritveVRSTA_STORITVE.AsInteger in DovoljeneVrsteStoritev;}

  Accept := (FdmStoritve.tblStoritveNEAKTIVNO.AsString<>'1') AND
            (FdmStoritve.tblStoritveVRSTA_STORITVE.AsInteger in DovoljeneVrsteStoritev) AND
            ((Recepc_Zdrav_prm='X') OR
             ((Recepc_Zdrav_prm='R') AND (FdmStoritve.tblStoritveVRSTA_STORITVE.AsInteger in [1..6])) OR
             ((Recepc_Zdrav_prm='RZ') AND (FdmStoritve.tblStoritveVRSTA_STORITVE.AsInteger in [1..7])) OR
             ((Recepc_Zdrav_prm='Z2') AND (FdmStoritve.tblStoritveVRSTA_STORITVE.AsInteger in [6,7])) OR
             ((Recepc_Zdrav_prm='W2') AND (FdmStoritve.tblStoritveVRSTA_STORITVE.AsInteger in [11,12])) OR
             ((Recepc_Zdrav_prm='ZW') AND (FdmStoritve.tblStoritveVRSTA_STORITVE.AsInteger in [6,7,11,12])) OR
             ((Recepc_Zdrav_prm='Z') AND (FdmStoritve.tblStoritveVRSTA_STORITVE.AsInteger = 7)));
end;

procedure TfrmStoritveZaIzbiro.btnOkClick(Sender: TObject);
begin
  Close;
  ModalResult := mrOk;
end;

procedure TfrmStoritveZaIzbiro.btnCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmStoritveZaIzbiro.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_ESCAPE then
    begin
      btnCancelClick(Sender);
      Key := 0;
    end
  else if Key=VK_RETURN then
    begin
      btnOkClick(Sender);
      Key := 0;
    end
  else
    inherited;
end;

procedure TfrmStoritveZaIzbiro.FormShow(Sender: TObject);
begin
  inherited;
  ActiveControl := grdStoritve;
end;

end.
