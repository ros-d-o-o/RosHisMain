unit DialogTecaji;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DialogOsnova, wwdblook, StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, ComCtrls, 
  Db;

type
  TdlgTecaji = class(TdlgOsnova)
    Label1: TLabel;
    edTecajnica: TDBEdit;
    Label2: TLabel;
    edValuta: TDBEdit;
    cbValuta_id: TwwDBLookupCombo;
    Label3: TLabel;
    edEM: TDBEdit;
    Label4: TLabel;
    edNak: TDBEdit;
    Label7: TLabel;
    edProd: TDBEdit;
    Label6: TLabel;
    edBS: TDBEdit;
    Label5: TLabel;
    edNakc: TDBEdit;
    edprodc: TDBEdit;
    Label8: TLabel;
    procedure FormShow(Sender: TObject);
    procedure edValutaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edValutaExit(Sender: TObject);
    procedure edNakExit(Sender: TObject);
    procedure edProdExit(Sender: TObject);
    procedure cbValuta_idExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgTecaji: TdlgTecaji;

implementation

uses
  DataTecaji, DataValuteOsnova;

{$R *.DFM}

var
ins : Boolean=False;

procedure TdlgTecaji.FormShow(Sender: TObject);
begin
  inherited;
  if dmTecaji.tblTecaji.state = dsInsert then Begin {dovolimo ...}
    edValuta.ReadOnly:=False;
    cbValuta_id.ReadOnly:=False;
    edEM.ReadOnly:=False;
    ActiveControl:=edValuta;
    Ins:=True;
    end
  else Begin
       edValuta.ReadOnly:=True;
       cbValuta_id.ReadOnly:=True;
       edEM.ReadOnly:=True;
       ActiveControl:=edNak;
       Ins:=False;
    end;

end;

procedure TdlgTecaji.edValutaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = vk_f2 then cbValuta_id.DropDown;

end;

procedure TdlgTecaji.edValutaExit(Sender: TObject);
begin
  inherited;
  if ins then
  if dmValuteOsnova.tblValute.Locate('VALUTA_ID',dmTecaji.tblTecajiValuta_id.AsInteger,[]) then
     dmTecaji.tblTecajiEM.AsInteger:=dmValuteOsnova.tblValuteEM.AsInteger;
end;

procedure TdlgTecaji.edNakExit(Sender: TObject);
begin
  inherited;
  IF  dmTecaji.tblTecajiNAK_TEC_CEK.AsFloat = 0 THEN
     dmTecaji.tblTecajiNAK_TEC_CEK.AsFloat:=dmTecaji.tblTecajiNAK_TEC_EFE.AsFloat;
end;

procedure TdlgTecaji.edProdExit(Sender: TObject);
begin
  inherited;
  IF dmTecaji.tblTecajiPRO_TEC_CEK.AsFloat = 0 THEN
     dmTecaji.tblTecajiPRO_TEC_CEK.AsFloat:=dmTecaji.tblTecajiPRO_TEC_EFE.AsFloat;
end;

procedure TdlgTecaji.cbValuta_idExit(Sender: TObject);
begin
  inherited;
  if dmTecaji.tblTecaji.state in [dsInsert, dsEdit] then
     dmTecaji.tblTecajiEM.AsInteger:=dmValuteOsnova.tblValuteEM.AsInteger;

end;

initialization
  RegisterClass(TdlgTecaji);

end.
