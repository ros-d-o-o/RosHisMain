unit DialogtecajnicaKopiranje;

interface

uses Windows, SysUtils, Dialogs, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls, wwdblook, Wwdbdlg, ComCtrls;

type
  TdlgKopiranjeT = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
    Label6: TLabel;
    Label7: TLabel;
    VeljaOD: TDateTimePicker;
    VeljaDO: TDateTimePicker;
    cbTecajnica: TwwDBLookupComboDlg;
    edStTecajnice: TEdit;
    Bevel1: TBevel;
    procedure cbTecajnicaExit(Sender: TObject);
    procedure OKBtnClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgKopiranjeT: TdlgKopiranjeT;

implementation

uses DataTecajnica, DataTecajnicaOsnova, DataTecajiOsnova, DataTecaji,
  Globals;

{$R *.DFM}

var StTecajnice : Integer;

procedure TdlgKopiranjeT.cbTecajnicaExit(Sender: TObject);
begin
   StTecajnice:=dmTecajnica.tblTecajnicaTecajnica_id.AsInteger+1;
   VeljaOd.Date:=dmTecajnica.tblTecajnicaDAT_VELJ_OD.AsDateTime;
   VeljaDo.Time:=StrToTime(IniTime);
   VeljaDo.Date:=Date;
   edStTecajnice.text:=IntToStr(StTecajnice);
end;

procedure TdlgKopiranjeT.OKBtnClick(Sender: TObject);
var    buffer : array[0..1000] of Char;
       Pomt : Integer;
begin
  dmTecajnica.tblTecajnica.GetCurrentRecord(Buffer);
  PomT:=dmTecajnica.tblTecajnicaTecajnica_id.AsInteger;
  dmTecajnica.tblTecajnica.Insert;
  sttecajnice:=pomt+1;
  move(Buffer, dmTecajnica.tblTecajnica.ActiveBuffer[0],dmTecajnica.tblTecajnica.RecordSize);
  dmTecajnica.tblTecajnicaTecajnica_id.AsInteger:=StTecajnice;
  dmTecajnica.tblTecajnicaDAT_VELJ_DO.AsDateTime:=VeljaDo.Date+1;
  dmTecajnica.tblTecajnicaDAT_VELJ_OD.AsDateTime:=VeljaDo.Date;
  try
     dmTecajnica.tblTecajnica.post;
  except
     dmTecajnica.tblTecajnica.Cancel;
     ShowMessage('Napaka pri kopiranju');
     Abort;
  end;
  {sedaj pa še pozicije}
  dmTecajiOsnova.tblTecaji.SetRange([PomT],[PomT]);
  While not dmTecajiOsnova.tblTecaji.eof do Begin
        dmTecajiOsnova.tblTecaji.GetCurrentRecord(Buffer);
        dmTecaji.tblTecaji.Insert;
        move(Buffer, dmTecaji.tblTecaji.ActiveBuffer[0],dmTecaji.tblTecaji.RecordSize);
        dmTecaji.tblTecajiTecajnica_id.AsInteger:=StTecajnice;
        try
           dmTecaji.tblTecaji.Post;
        except
           dmTecaji.tblTecaji.Cancel;
           ShowMessage('Napaka pri zapisu');
        end;
        dmTecajiOsnova.tblTecaji.next;
  end;{while}
  Close;
end;

procedure TdlgKopiranjeT.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key=vk_f2 then begin
     Key:=0;
     cbTecajnica.DropDown;
  end;
  if key=vk_return then begin
     Key:=0;
     ModalResult:=mrOK;
  end;
end;


end.
