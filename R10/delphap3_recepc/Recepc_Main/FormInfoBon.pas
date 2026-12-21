unit FormInfoBon;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus, cxControls,
  cxContainer, cxEdit, cxTextEdit, StdCtrls, cxButtons, ExtCtrls;

type
  TfrmInfoBon = class(TForm)
    Panel1: TPanel;
    pnlStevilka: TPanel;
    Label3: TLabel;
    edStBona: TcxTextEdit;
    cxButton7: TcxButton;
    procedure edStBonaExit(Sender: TObject);
    procedure cxButton7Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
    Vrh : integer;
    procedure RazbijNiz(Niz : string);
  public
    { Public declarations }
    procedure PrikaziInfoBON(T : integer);
  end;

var
  frmInfoBon: TfrmInfoBon;

implementation

uses DataSQL, Appglob, Global_params, BazeROS, UnitListeREC;

{$R *.dfm}


procedure TfrmInfoBon.PrikaziInfoBON(T : Integer);
begin
  Vrh := T;
  frmInfoBon.ShowModal;
end;


procedure TfrmInfoBon.cxButton7Click(Sender: TObject);
begin
  Close;
end;

procedure TfrmInfoBon.RazbijNiz(Niz : string);
begin
  edStBona.Text := Copy(Niz, 1, Length(Niz)-DBon_VrK_dolzina_prm);
//  ed_VK.Text := UpperCase(Copy(Niz, Length(Niz)-DBon_VrK_dolzina_prm+1, DBon_VrK_dolzina_prm));
end;

procedure TfrmInfoBon.edStBonaExit(Sender: TObject);
{type
  Tinit = procedure(SERVER_NAME, USERNAME, PASSWORD: ShortString);
  Tgetinfo = procedure(bonid:Integer);
  Tdeinit = procedure;

var
  nit: Thandle;
  finit: Tinit;
  fdeinit: Tdeinit;
  Fgetinfo:Tgetinfo;}
begin
{  dmSQL.Query('select ZNESEK, ZNESEK_KORISCEN, STATUS from BONI where BONI.BON_ID = '+edStBona.Text, 'dbRecepc');

  if not dmSQL.Prazno then begin
    cxTextEdit2.Text := FormatFloat('##,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat);
    cxTextEdit3.Text := FormatFloat('##,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK_KORISCEN').AsFloat);
    cxTextEdit4.Text := FormatFloat('##,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat -dmSQL.SQL.FieldByName('ZNESEK_KORISCEN').AsFloat);

    if dmSQL.SQL.FieldByName('STATUS').AsString = 'I' then
      cxTextEdit5.Text := 'Izpisan'
    else if dmSQL.SQL.FieldByName('STATUS').AsString = 'C' then
      cxTextEdit5.Text := 'Kreiran'
    else if dmSQL.SQL.FieldByName('STATUS').AsString = 'S' then
      cxTextEdit5.Text := 'Storniran'
    else
      cxTextEdit5.Text := dmSQL.SQL.FieldByName('STATUS').AsString;
  end
  else begin
    SplosnaNapaka('Napaèna številka bona !');
    cxTextEdit2.Text := '';
    cxTextEdit3.Text := '';
    cxTextEdit4.Text := '';
    cxTextEdit5.Text := '';
    edStBona.SetFocus;
  end;}


  if DarilniBonDLL_prm AND DBonVarnostnaKoda_prm AND (DBon_Min_dolzina_prm<>0) AND (Length(edStBona.Text) >= DBon_Min_dolzina_prm) then
      RazbijNiz(edStBona.Text);


  if (Trim(edStBona.Text) <> '') AND IsNumeric(edStBona.Text) then begin
    if not DarilniBonBrezDLL_prm then begin
      if not BonDLL_aktiv then
        BonDLL_aktiv := InitBonDLL;

      fgetinfo(StrToInt(edStBona.Text));
    end
    else begin

    end;

    {
    nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'BONI.dll'));
    if nit > 0 then begin
      @finit := GetprocAddress(nit, 'init');
      @fdeinit := GetprocAddress(nit, 'deinit');
      @fgetinfo := GetprocAddress(nit, 'getinfo');
      if Assigned(finit) then begin
        if Encrypt_prm AND (not (DBonPassw_prm[1] in ['G'..'Z','g'..'z'])) then
          finit(DBonServer_prm, DBonUser_prm, dmBazeROS.KodiranoGeslo(DBonPassw_prm))
        else
          finit(DBonServer_prm, DBonUser_prm, DBonPassw_prm);

        fgetinfo(StrToInt(edStBona.Text));

        fdeinit;
      end;
    end;
    freelibrary(nit);  }

    cxButton7Click(Self);
  end
  else begin
    SplosnaNapaka('Podaj številko bona !');
    edStBona.SetFocus;
  end;
end;

procedure TfrmInfoBon.FormActivate(Sender: TObject);
begin
  frmInfoBon.Top := Vrh + 75;
end;

procedure TfrmInfoBon.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmInfoBon.FormShow(Sender: TObject);
begin
  edStBona.Text := '';
  edStBona.SetFocus;
end;

end.
