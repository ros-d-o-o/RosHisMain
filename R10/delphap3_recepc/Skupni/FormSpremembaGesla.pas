unit FormSpremembaGesla;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, DataPrijavaOsnova;

type
  TfrmSpremembaGesla = class(TForm)
    Panel1: TPanel;
    btnOk: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    StatusBar1: TStatusBar;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edStaroGeslo: TEdit;
    edNovoGeslo: TEdit;
    edKontrola: TEdit;
    procedure btnOkClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    FLahkoEnako : Boolean;
    FLahkoPrazno : Boolean;
    FDataModule : TdmPrijavaOsnova;
  public
    { Public declarations }
    function SpremembaGesla(dm:TdmPrijavaOsnova;LahkoEnako,LahkoPrazno:Boolean):Boolean;
  end;

implementation

uses AppGlob, UnitPrevod, Global_params;

{$R *.DFM}

function TfrmSpremembaGesla.SpremembaGesla(dm:TdmPrijavaOsnova;LahkoEnako,LahkoPrazno:Boolean):Boolean;
begin
  FDataModule := dm;
  edStaroGeslo.Text := '';
  edNovoGeslo.Text := '';
  edKontrola.Text := '';
  FLahkoEnako := LahkoEnako;
  FLahkoPrazno := LahkoPrazno;
  ActiveControl := edStaroGeslo;
  Result := ShowModal = mrOk;
end;

procedure TfrmSpremembaGesla.btnOkClick(Sender: TObject);
var
  Staro,Novo1,Novo2 : string;
begin
  Staro := Trim(edStaroGeslo.Text);
  Novo1 := Trim(edNovoGeslo.Text);
  Novo2 := Trim(edKontrola.Text);
  if not FDataModule.GesliEnaki(Novo1,Novo2,True,True) then
    begin
      MessageBeep(0);
      SplosnaNapaka('Napaka pri ponovnem vnosu gesla !');
      edNovoGeslo.Text := '';
      edKontrola.Text := '';
      ActiveControl := edNovoGeslo;
      ModalResult := mrNone;
      Exit;
    end;
  if FDataModule.GesliEnaki(Staro,Novo1,True,True) and not FLahkoEnako then { vneseno je geslo enako staremu }
    begin
      MessageBeep(0);
      SplosnaNapaka('Novo geslo mora biti razlièno od starega !');
      edNovoGeslo.Text := '';
      edKontrola.Text := '';
      ActiveControl := edNovoGeslo;
      ModalResult := mrNone;
      Exit;
    end;
  if (Novo1='') and not FLahkoPrazno then
    begin
      MessageBeep(0);
      SplosnaNapaka('Novo geslo ne sme biti prazno !');
      edNovoGeslo.Text := '';
      edKontrola.Text := '';
      ActiveControl := edNovoGeslo;
      ModalResult := mrNone;
      Exit;
    end;
  if (Novo1='') and (Staro<>'') then
    begin
      if Application.MessageBox(PChar(PrevedenTekst('Želite delo brez gesla ?')),
                                PChar(PrevedenTekst('Opozorilo')),
                                MB_ICONINFORMATION+MB_YESNO) <> IDYES then
        begin
          ActiveControl := edNovoGeslo;
          ModalResult := mrNone;
          Exit;
        end;
    end;
  if FDataModule.SpremeniGeslo(FDataModule.Uporabnik,Staro,Novo1)<>0 then
    begin
      MessageBeep(0);
      SplosnaNapaka('Geslo je napaèno !');
      edStaroGeslo.Text := '';
      edNovoGeslo.Text := '';
      edKontrola.Text := '';
      ModalResult := mrNone;
      ActiveControl := edStaroGeslo;
    end;
end;

procedure TfrmSpremembaGesla.FormCreate(Sender: TObject);
begin
  Prevedi_formo(14, self);
end;

end.
