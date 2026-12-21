unit DialogTecajnica;

interface

uses
  Windows, SysUtils, Dialogs, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls, Mask, DBCtrls, ComCtrls, Db, Grids, DBGrids, Messages;

type
  TdlgTecajnica = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
    Bevel1: TBevel;
    VeljaOD: TDateTimePicker;
    Label3: TLabel;
    VeljaDO: TDateTimePicker;
    Label4: TLabel;
    edBanka: TDBEdit;
    Label2: TLabel;
    edOpomba: TDBEdit;
    Label5: TLabel;
    edTecajnica: TDBEdit;
    Label1: TLabel;
    procedure OKBtnClick(Sender: TObject);
    procedure CancelBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgTecajnica: TdlgTecajnica;

implementation

uses
  DataTecajnica;

{$R *.DFM}


procedure TdlgTecajnica.OKBtnClick(Sender: TObject);
begin
  if dmTecajnica.tblTecajnica.state in ([dsInsert, dsEdit]) then Begin
     dmTecajnica.tblTecajnicaDAT_VELJ_OD.AsDateTime:=VeljaOd.Date;
     dmTecajnica.tblTecajnicaDAT_VELJ_DO.AsDateTime:=VeljaDo.Date;
     try
       dmTecajnica.tblTecajnica.post;
     except
       ShowMessage('Napaka pri zapisu');
     end;
  end;
  close;
end;

procedure TdlgTecajnica.CancelBtnClick(Sender: TObject);
begin
  if dmTecajnica.tblTecajnica.state in ([dsInsert, dsEdit]) then
     dmTecajnica.tblTecajnica.cancel;
  close;
end;

procedure TdlgTecajnica.FormShow(Sender: TObject);
begin
  ActiveControl:=edBanka;
  VeljaOd.Date:=dmTecajnica.tblTecajnicaDAT_VELJ_OD.AsDateTime;
  VeljaDo.Date:=dmTecajnica.tblTecajnicaDAT_VELJ_DO.AsDateTime;
end;

procedure TdlgTecajnica.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key <> #13 then Exit;                           { if isnt's an enter key }
  with Sender as TForm do
      begin
        Key := #0;                                 { eat enter key }
        Perform(WM_NEXTDLGCTL, 0, 0);              { move to next control }
      end;
end;

procedure TdlgTecajnica.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (ssCtrl in Shift) and (Key=VK_RETURN) then
     begin
       OkbtnClick(Self);
       Key := 0;
     end;
end;

end.
