unit DialogTecajnicaSql;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogPrazen, StdCtrls, Buttons, ExtCtrls, ComCtrls, DateEd97, DateDb97,
  Mask, DBCtrls, MyCustomEdit;

type
  TdlgTecajnicaSQL = class(TdlgPrazen)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Date1: TDateEdit;
    Date2: TDateEdit;
    Time1: TTimeEdit;
    Time2: TTimeEdit;
    procedure btnOkClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgTecajnicaSQL: TdlgTecajnicaSQL;

implementation

uses DataTecajiSQL;

{$R *.DFM}

procedure TdlgTecajnicaSQL.btnOkClick(Sender: TObject);
begin
  inherited;
  dmTecajiSql.sqlTecajnicaDAT_VELJ_OD.AsDateTime:=StrToDateTime(Date1.Text+Time1.Text);
  dmTecajiSql.sqlTecajnicaDAT_VELJ_DO.AsDateTime:=StrToDateTime(Date2.Text+Time2.Text);
  dmTecajiSql.Data(dmTecajiSql.sqlTecajnica,4);
end;

procedure TdlgTecajnicaSQL.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmTecajiSql.Data(dmTecajiSql.sqlTecajnica,5);
end;

procedure TdlgTecajnicaSQL.FormShow(Sender: TObject);
begin
  inherited;
  Date1.Date:=dmTecajiSql.sqlTecajnicaDAT_VELJ_OD.AsDateTime;
  Date2.Date:=dmTecajiSql.sqlTecajnicaDAT_VELJ_DO.AsDateTime;
  Time1.Time:=dmTecajiSql.sqlTecajnicaDAT_VELJ_OD.AsDateTime;
  Time2.Time:=dmTecajiSql.sqlTecajnicaDAT_VELJ_DO.AsDateTime;

end;

end.
