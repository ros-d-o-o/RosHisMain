unit FormKartPrij;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, ComCtrls, ExtCtrls, Buttons;

type
  TfrmKartPrij_soba = class(TForm)
    pnlIzbira: TPanel;
    StatusBar1: TStatusBar;
    grdKartPrij: TDBGrid;
    Label1: TLabel;
    edIzbiraSobe: TEdit;
    pnlGumbi: TPanel;
    btnOK: TBitBtn;
    btnCancel: TBitBtn;
    procedure edIzbiraSobeExit(Sender: TObject);
  private
    { Private declarations }
    Tip_K : string;
  public
    { Public declarations }
  end;

var
  frmKartPrij_soba: TfrmKartPrij_soba;

  function IzbiraPrijavePrekoSobe(var Prijava_id,Obrat_id : LongInt) : boolean;
  function IzbiraPredpripravePrekoSobe(var K_ai,Gost_id : LongInt;
                                       var ImeGosta : string;
                                       var Skupina_id,Prostor_id : LongInt;
                                       var Dat_pri,Dat_odh : TDateTime) : boolean;

implementation

uses DataKartPrij;

{$R *.DFM}

function IzbiraPrijavePrekoSobe(var Prijava_id,Obrat_id : LongInt) : boolean;
begin
  Result := false;
  Prijava_id := 0;
  Obrat_id := 0;

  with frmKartPrij_soba,dmKartPrij do begin
    btnOK.Enabled := false;
    ActiveControl := edIzbiraSobe;
    edIzbiraSobe.Text := '';
    Tip_K := 'R';
    sqlKartPrij.Close;

    if (ShowModal = mrOK) AND (sqlKartPrijPRIJAVA_ID.AsInteger<>0) then begin
      Result := true;
      Prijava_id := sqlKartPrijPRIJAVA_ID.AsInteger;
      Obrat_id := sqlKartPrijOBRAT_ID.AsInteger;
    end;
  end;
end;

function IzbiraPredpripravePrekoSobe(var K_ai,Gost_id : LongInt;
                                     var ImeGosta : string;
                                     var Skupina_id,Prostor_id : LongInt;
                                     var Dat_pri,Dat_odh : TDateTime) : boolean;
begin
  Result := false;
  K_ai := 0;
  Gost_id := 0;
  ImeGosta := '';
  Skupina_id := 0;
  Prostor_id := 0;
  Dat_pri := 0;
  Dat_odh := 0;

  with frmKartPrij_soba,dmKartPrij do begin
    btnOK.Enabled := false;
    ActiveControl := edIzbiraSobe;
    edIzbiraSobe.Text := '';
    Tip_K := 'P';
    sqlKartPrij.Close;

    if (ShowModal = mrOK) AND (sqlKartPrijKART_AI.AsInteger<>0) then begin
      Result := true;
      K_ai := sqlKartPrijKART_AI.AsInteger;
      Gost_id := sqlKartPrijPRIJAVA_ID.AsInteger;
      ImeGosta := sqlKartPrijIMEGOSTA.AsString;
      Skupina_id := sqlKartPrijPLACNIK_ID.AsInteger;
      Prostor_id := sqlKartPrijPROSTOR_ID.AsInteger;
      Dat_pri := sqlKartPrijDAT_PRI.AsDateTime;
      Dat_odh := sqlKartPrijDAT_ODH.AsDateTime;
    end;
  end;
end;

procedure TfrmKartPrij_soba.edIzbiraSobeExit(Sender: TObject);
var
  Soba : LongInt;
begin
  with dmKartPrij do begin
    try
      Soba := StrToInt(edIzbiraSobe.Text);
      sqlKartPrij.Close;
      sqlKartPrij.paramByName('Soba').AsInteger:=Soba;
      sqlKartPrij.paramByName('TipK').AsString:=Tip_K{'R'};
      sqlKartPrij.Open;

      if sqlKartPrij.Eof AND sqlKartPrij.Bof then begin
        ActiveControl := edIzbiraSobe;
        btnOK.Enabled := false;
      end
      else
        btnOK.Enabled := true;

    except
      ActiveControl := edIzbiraSobe;
    end; {try}
  end;
end;

end.
