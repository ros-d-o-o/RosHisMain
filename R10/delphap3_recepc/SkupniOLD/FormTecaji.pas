unit FormTecaji;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls, wwdblook, Wwkeycb, Mask, wwidlg;

type
  TfrmTecaji = class(TfrmOsnova)
    Label1: TLabel;
    Label2: TLabel;
    edBanka: TDBEdit;
    Label3: TLabel;
    edOD: TDBEdit;
    Label4: TLabel;
    edDO: TDBEdit;
    Label5: TLabel;
    edOpomba: TDBEdit;
    Label8: TLabel;
    btnKopiT: TSpeedButton;
    IsciTecajnica: TwwLookupDialog;
    EditTecajnica: TEdit;
    Panel1: TPanel;
    btnTecajnica: TSpeedButton;
    Label6: TLabel;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edValutaExit(Sender: TObject);
    procedure btnNewTecajnicaClick(Sender: TObject);
    procedure btnKopiTClick(Sender: TObject);
    procedure EditTecajnicaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EditTecajnicaExit(Sender: TObject);
    procedure btnTecajnicaClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);override;
    procedure btnHelpClick(Sender: TObject);
    procedure IsciTecajnicaInitDialog(Dialog: TwwLookupDlg);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTecaji: TfrmTecaji;

implementation

uses DataTecaji, DataTecajnica, DataTecajnicaOsnova,
  DialogTecaji, DialogtecajnicaKopiranje, DialogTecajnica, Globals;

{$R *.DFM}

procedure TfrmTecaji.FormShow(Sender: TObject);
begin
  inherited;
  dmTecajnica.TekociPrikaz:=TekocaTecajnica;
  dmTecaji.TekociPrikaz:=TekocaTecajnica;
  editTecajnica.Text:=IntToStr(dmTecajnica.tblTecajnicaTecajnica_id.AsInteger);
//  if Uppercase(frmTecaji.DataModule.BaznoIme) <> Uppercase('Tecaji') then
//     frmTecaji.PoveziZDMinDlg;
//  ActiveControl:=cbTecajnica_id;
//  cbTecajnica_id.DropDown;
end;

procedure TfrmTecaji.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F3 then Begin
     ActiveControl:=grd;
  end;
  if key = VK_F5 then Begin
     btnTecajnica.Click;
  end;
  if key = VK_F9 then Begin
     btnPrint.Click;
  end;
  if key = VK_F10 then Begin
     btnKopiT.Click;
     ActiveControl:=grd;
  end;
  if (key = VK_F2) and (ActiveControl <> grd) then Begin
     key:= 0;
     if IsciTecajnica.Execute then
        EditTecajnica.Text:=IntToStr(dmTecajnicaOsnova.tblTecajnicaTecajnica_id.AsInteger);
  end;
  if key = VK_RETURN then Begin
     ActiveControl:=grd;
  end;
end;

(*procedure TfrmTecaji.IsciValutaExit(Sender: TObject);
begin
  inherited;
  dmTecaji.tblTecaji.Locate('TECAJNICA_ID;VALUTA_ID',VarArrayOf([dmTecajnica.tblTecajnicaTecajnica_id.AsInteger,dmValute.tblValuteValuta_id.AsInteger]),[]);
end;
*)

procedure TfrmTecaji.edValutaExit(Sender: TObject);
begin
  inherited;
//  dmTecaji.tblTecaji.wwFindKey([dmTecajnica.tblTecajnicaTecajnica_id.AsInteger,StrToInt(edValuta.Text)]);
end;


procedure TfrmTecaji.btnNewTecajnicaClick(Sender: TObject);
begin
  inherited;
  dmTecajnica.tblTecajnica.Insert;
//  dlgTecaji.Show;
end;


procedure TfrmTecaji.btnKopiTClick(Sender: TObject);
begin
  inherited;
  try
    dlgKopiranjeT:=TdlgKopiranjeT.Create(Self);
    dlgKopiranjeT.ShowModal;
    dlgKopiranjeT.Free;
    dlgKopiranjeT:=Nil;
  except
  end;
  dmTecajnica.tblTecajnica.Last;
  Datamodule.TekociPrikaz:=TekocaTecajnica;
  editTecajnica.Text:=IntToStr(dmTecajnica.tblTecajnicaTecajnica_id.AsInteger);
  frmTecaji.Refresh;
//  if Uppercase(frmTecaji.DataModule.BaznoIme) <> Uppercase('dmTecaji') then
//     frmTecaji.PoveziZDMinDlg;
  ActiveControl:=edBanka;
end;

procedure TfrmTecaji.EditTecajnicaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F3 then Begin
     key:=0;
     ActiveControl:=grd;
  end;
  if key = VK_F10 then Begin
     key:=0;
     btnKopiT.Click;
     ActiveControl:=grd;
  end;
  if key = VK_F2 then Begin
     key:= 0;
     if IsciTecajnica.Execute then Begin
        EditTecajnica.Text:=IntToStr(dmTecajnicaOsnova.tblTecajnicaTecajnica_id.AsInteger);
     end;
  end;
  if key = VK_RETURN then Begin
     ActiveControl:=grd;
     key:=0;
  end;
end;

procedure TfrmTecaji.EditTecajnicaExit(Sender: TObject);
begin
  inherited;
  dmTecaji.TekociPrikaz:=StrToInt(EditTecajnica.text);
  dmTecajnica.tblTecajnica.Locate('TECAJNICA_ID',dmTecaji.TekociPrikaz,[])
end;


procedure TfrmTecaji.btnTecajnicaClick(Sender: TObject);
begin
 try
   dlgTecajnica:=TdlgTecajnica.Create(Self);
   dlgTecajnica.ShowModal;
   dlgTecajnica.Free;
   dlgTecajnica:=Nil;
  except
  end;
end;

procedure TfrmTecaji.btnPrintClick(Sender: TObject);
begin
{  try
    QRtecajnica.Preview;
  except
    ShowMessage('Napaka pri izpisu');
    QRtecajnica.Free;
    QRtecajnica:=nil;
  end;
 }

end;

procedure TfrmTecaji.btnHelpClick(Sender: TObject);
begin
  inherited;
  Application.HelpCommand(HELP_CONTENTS, 0);

end;

procedure TfrmTecaji.IsciTecajnicaInitDialog(Dialog: TwwLookupDlg);
begin
  inherited;
  dmTecajnicaOsnova.tblTecajnica.Last;
end;

procedure TfrmTecaji.FormCreate(Sender: TObject);
begin
  if dmTecajnica = Nil then Begin
     dmTecajnica:=TdmTecajnica.Create(Self);
     dmTecaji:=TdmTecaji.Create(Self);
  end;
  inherited;
end;

initialization
  RegisterClass(TfrmTecaji);

end.
