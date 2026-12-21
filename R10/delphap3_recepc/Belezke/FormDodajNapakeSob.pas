unit FormDodajNapakeSob;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Buttons, ExtCtrls, ComCtrls, wwdbdatetimepicker;

type
  TfrmDodajNapakeSob = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlGlava: TPanel;
    ScrollBox1: TScrollBox;
    Panel1: TPanel;
    Label1: TLabel;
    dbeSoba: TDBEdit;
    Label4: TLabel;
    EditDatum: TMaskEdit;
    EditUra: TMaskEdit;
    Label3: TLabel;
    dbeImeVpisal: TDBEdit;
    Label7: TLabel;
    DBEdit6: TDBEdit;
    DBEdit1: TDBEdit;
    Panel2: TPanel;
    Label8: TLabel;
    DBEdit7: TDBEdit;
    Panel3: TPanel;
    wwDBDateTimePicker1: TwwDBDateTimePicker;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Label9: TLabel;
    Label10: TLabel;
    Panel4: TPanel;
    wwDBDateTimePicker2: TwwDBDateTimePicker;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Panel5: TPanel;
    Label5: TLabel;
    DBMemo1: TDBMemo;
    procedure FormShow(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbeSobaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit4KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DBEdit6KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit2Exit(Sender: TObject);
    procedure DBEdit4Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Operacija : byte;
  end;

var
  frmDodajNapakeSob: TfrmDodajNapakeSob;

implementation

uses DataBelezke, UnitListeREC, UnitPrevod, Global_params, FormStylesRcp;

{$R *.DFM}

procedure TfrmDodajNapakeSob.FormShow(Sender: TObject);
begin
  with dmBelezke do begin
    ScrollBox1.Enabled := true;
    BitBtn1.Enabled := true;

    if Operacija = 0 then begin
      Panel1.Enabled := true;
      Panel2.Enabled := false;
      EditDatum.Text := DateToStr(Int(sqlNapakeSobDATUM_VPISA.AsDateTime));
      EditUra.Text := TimeToStr(Frac(sqlNapakeSobDATUM_VPISA.AsDateTime));
      ActiveControl := dbeSoba;
      pnlGlava.Caption := PrevedenTekst('Dodajanje napake v hotelski sobi');
    end
    else if Operacija = 1 then begin
      Panel1.Enabled := false;
      Panel2.Enabled := false;
      EditDatum.Text := DateToStr(Int(sqlNapakeSobDATUM_VPISA.AsDateTime));
      EditUra.Text := TimeToStr(Frac(sqlNapakeSobDATUM_VPISA.AsDateTime));
      ActiveControl := wwDBDateTimePicker1;
      pnlGlava.Caption := PrevedenTekst('Spreminjanje podatkov o napaki');
    end;

  end;
end;

procedure TfrmDodajNapakeSob.EditDatumExit(Sender: TObject);
begin
  with dmBelezke do
    sqlNapakeSobDATUM_VPISA.AsDateTime := Int(StrToDate(EditDatum.Text)) +
                                        Frac(StrToTime(EditUra.Text));
end;

procedure TfrmDodajNapakeSob.FormKeyPress(Sender: TObject; var Key: Char);
begin
 if ActiveControl = DBMemo1 then Exit;

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajNapakeSob.dbeSobaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Soba,Tip,Status : integer;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaVsehSob(dmBelezke.TekociObrat, 0, Soba,Tip,Status) then begin
                dmBelezke.sqlNapakeSobPROSTOR_ID.AsInteger := Soba;

              end;
            end;
  end;
end;

procedure TfrmDodajNapakeSob.DBEdit6KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaNapakSob(Sif,Naz) then begin
                dmBelezke.sqlNapakeSobNAPAKA_ID.AsInteger := Sif;

              end;
            end;
  end;
end;

procedure TfrmDodajNapakeSob.DBEdit2Exit(Sender: TObject);
var
  Naziv : string;
begin
  if (ActiveControl = BitBtn2) OR (ActiveControl = nil) then exit;

  Naziv := NazivOsebjaFunkcija(ID_Servis_prm, dmBelezke.sqlNapakeSobOSEBA_ID_ZAC.AsInteger);
  if Naziv='' then
    if DBEdit2.CanFocus then begin
      DBEdit2.setfocus;
      MessageDlg(PrevedenTekst('Izbira ni pravilna!'),mtWarning,[mbOk],0);
    end;
end;

procedure TfrmDodajNapakeSob.DBEdit2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaOsebja(ID_Servis_prm, Sif,Naz) then begin
                dmBelezke.sqlNapakeSobOSEBA_ID_ZAC.AsInteger := Sif;

              end;
            end;
    VK_BACK,VK_DELETE : begin
              Key:=0;
              dmBelezke.sqlNapakeSob['OSEBA_ID_ZAC'] := null;
            end;
  end;
end;

procedure TfrmDodajNapakeSob.DBEdit4Exit(Sender: TObject);
var
  Naziv : string;
begin
  if (ActiveControl = BitBtn2) OR (ActiveControl = nil) then exit;

  Naziv := NazivOsebjaFunkcija(ID_Servis_prm, dmBelezke.sqlNapakeSobOSEBA_ID_KON.AsInteger);
  if Naziv='' then
    if DBEdit4.CanFocus then begin
      DBEdit4.setfocus;
      MessageDlg(PrevedenTekst('Izbira ni pravilna!'),mtWarning,[mbOk],0);
    end;
end;

procedure TfrmDodajNapakeSob.DBEdit4KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaOsebja(ID_Servis_prm, Sif,Naz) then begin
                dmBelezke.sqlNapakeSobOSEBA_ID_KON.AsInteger := Sif;

              end;
            end;
    VK_BACK,VK_DELETE : begin
              Key:=0;
              dmBelezke.sqlNapakeSob['OSEBA_ID_KON'] := null;
            end;
  end;
end;

procedure TfrmDodajNapakeSob.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if ModalResult = mrOK then begin
    if dmBelezke.sqlNapakeSobPROSTOR_ID.AsInteger=0 then begin
      ActiveControl := dbeSoba;
      CanClose := false;
      Exit;
    end;

    if dmBelezke.sqlNapakeSobNAPAKA_ID.AsInteger=0 then begin
      ActiveControl := DBEdit6;
      CanClose := false;
      Exit;
    end;

    if (dmBelezke.sqlNapakeSob['DATUM_ZAC'] <> null) AND (dmBelezke.sqlNapakeSobOSEBA_ID_ZAC.AsInteger = 0) then begin
      ActiveControl := DBEdit2;
      CanClose := false;
      Exit;
    end;

    if (dmBelezke.sqlNapakeSob['DATUM_ZAC'] = null) AND (dmBelezke.sqlNapakeSobOSEBA_ID_ZAC.AsInteger <> 0) then begin
      ActiveControl := wwDBDateTimePicker1;
      CanClose := false;
      Exit;
    end;

    if (dmBelezke.sqlNapakeSob['DATUM_KON'] <> null) AND (dmBelezke.sqlNapakeSobOSEBA_ID_KON.AsInteger = 0) then begin
      ActiveControl := DBEdit4;
      CanClose := false;
      Exit;
    end;

    if (dmBelezke.sqlNapakeSob['DATUM_KON'] = null) AND (dmBelezke.sqlNapakeSobOSEBA_ID_KON.AsInteger <> 0) then begin
      ActiveControl := wwDBDateTimePicker2;
      CanClose := false;
      Exit;
    end;
  end;
end;

end.
