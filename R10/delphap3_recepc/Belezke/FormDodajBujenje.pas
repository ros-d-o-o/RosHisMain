unit FormDodajBujenje;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, ComCtrls;

type
  TfrmDodajBujenje = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlGlava: TPanel;
    ScrollBox1: TScrollBox;
    dbeSoba: TDBEdit;
    Label1: TLabel;
    dbeImeGosta: TDBEdit;
    Label3: TLabel;
    Label4: TLabel;
    EditDatum: TMaskEdit;
    EditUra: TMaskEdit;
    dbePrenos: TDBEdit;
    Label2: TLabel;
    procedure dbeSobaExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure dbePrenosEnter(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbePrenosExit(Sender: TObject);
    procedure dbeSobaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    Operacija : byte;
    procedure KontrolaPrenosa(var Prenos : string);
  end;

var
  frmDodajBujenje: TfrmDodajBujenje;

implementation

uses DataBelezke, FormGostjeVSobi, DataSQL, OdjavaGlob, AppGlob,
  UnitListeREC, UnitPrevod, Global_params, FormStylesRcp;

{$R *.DFM}

procedure TfrmDodajBujenje.KontrolaPrenosa(var Prenos : string);
begin
  with dmBelezke do begin
    dmSQL.Query('select BUJENJE_AI from BUJENJE'+
                ' where OBRAT_ID='+IntToStr(TekociObrat)+
                  ' and DATUM_URA>='+FormatSQLDateTime(Now)+
                  ' and PROSTOR_ID='+IntToStr(sqlBujenjePROSTOR_ID.AsInteger)+
                  ' and STATUS<>'+#39+'S'+#39+
                  ' and PRENOS='+#39+'D'+#39, 'dbRecepc');

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('BUJENJE_AI').AsInteger <> 0) AND
       (dmSQL.SQL.FieldByName('BUJENJE_AI').AsInteger <> sqlBujenjeBUJENJE_AI.AsInteger) then begin
      Prenos := 'N';
    end
    else begin
      Prenos := 'D';
    end;
  end;
end;

procedure TfrmDodajBujenje.dbeSobaExit(Sender: TObject);
var
  Prijava : Integer;
  Esc : Boolean;
begin
  with dmBelezke do
    if Operacija=0 then begin
      if sqlBujenjePROSTOR_ID.AsInteger<>0 then begin
        IzberiGostaIzListaPrijavVSobi(sqlBujenjeOBRAT_ID.AsInteger,
                                      sqlBujenjePROSTOR_ID.AsInteger,
                                      Prijava, Esc);
        if (not Esc) AND (Prijava<>0) then begin
          sqlBujenjePRIJAVA_ID.AsInteger := Prijava;
          if EditDatum.Enabled then
            ActiveControl := EditDatum
          else
            ActiveControl := EditUra;
        end
        else
          ActiveControl := dbeSoba;
      end
      else
        ActiveControl := dbeSoba;
    end;
end;

procedure TfrmDodajBujenje.FormShow(Sender: TObject);
begin
  with dmBelezke do
    if Operacija = 0 then begin
      dbeSoba.Enabled := true;
      EditDatum.Text := DateToStr(Int(sqlBujenjeDATUM_URA.AsDateTime));
      EditUra.Text := TimeToStr(EncodeTime(7,0,0,0));
      ActiveControl := dbeSoba;
      pnlGlava.Caption := PrevedenTekst('Dodajanje podatkov o bujenju');
    end
    else begin
      dbeSoba.Enabled := false;
      EditDatum.Text := DateToStr(Int(sqlBujenjeDATUM_URA.AsDateTime));
      EditUra.Text := TimeToStr(Frac(sqlBujenjeDATUM_URA.AsDateTime));
      if EditDatum.Enabled then
        ActiveControl := EditDatum
      else
        ActiveControl := EditUra;
      pnlGlava.Caption := PrevedenTekst('Spreminjanje podatkov o bujenju');
    end;

    EditDatum.Enabled := Recepcija_prm<>'BLED_GHT';
    //EditDatum.ReadOnly := Recepcija_prm='BLED_GHT';
end;

procedure TfrmDodajBujenje.EditDatumExit(Sender: TObject);
var
  Datum : TDateTime;
begin
  with dmBelezke do begin
    sqlBujenjeDATUM_URA.AsDateTime := Int(StrToDate(EditDatum.Text)) +
                                      Frac(StrToTime(EditUra.Text));

    if Recepcija_prm='BLED_GHT' then begin

      Datum := Date + Frac(StrToTime(EditUra.Text));
      //if (Operacija = 0) then begin
        if Datum < Now then
          sqlBujenjeDATUM_URA.AsDateTime := Date + 1 + Frac(StrToTime(EditUra.Text))
        else
          sqlBujenjeDATUM_URA.AsDateTime := Date  + Frac(StrToTime(EditUra.Text));

        EditDatum.Text := DateToStr(Int(sqlBujenjeDATUM_URA.AsDateTime));
      //end;

    end
    else begin

      if (Operacija = 0) AND (sqlBujenjeDATUM_URA.AsDateTime < Now) then begin
        if Int(sqlBujenjeDATUM_URA.AsDateTime) < Date then begin
          ActiveControl := EditDatum;
        //  EditDatum.SelectAll;
        end
        else begin
          ActiveControl := EditUra;
        //  EditUra.SelectAll;
        end;
      end;

    end;
  end;
end;

procedure TfrmDodajBujenje.dbePrenosEnter(Sender: TObject);
var
  Prenos : string;
begin
  KontrolaPrenosa(Prenos);
  dmBelezke.sqlBujenje['PRENOS'] := Prenos;
  dbePrenos.SelectAll;
end;

procedure TfrmDodajBujenje.dbePrenosExit(Sender: TObject);
var
  Prenos : string;
begin
  with dmBelezke do begin
    KontrolaPrenosa(Prenos);
    if not ((sqlBujenjePRENOS.AsString = 'N') OR (sqlBujenjePRENOS.AsString = 'D')) then begin
      sqlBujenje['PRENOS'] := Prenos;
      ActiveControl := dbePrenos;
      dbePrenos.SelectAll;
    end
    else if (sqlBujenjePRENOS.AsString = 'D') AND (Prenos='N') then begin
      {if SporociloPotrdi('Obstaja drugi aktivni zapis bujenja! Postavitev zapisa na neaktivno vrednost?') then begin}
      SplosnaNapaka('Obstaja drugi aktivni zapis bujenja! Postavitev zapisa na neaktivno vrednost!');
      sqlBujenje['PRENOS'] := Prenos;
      ActiveControl := dbePrenos;
      dbePrenos.SelectAll;
    end;
  end;
end;

procedure TfrmDodajBujenje.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajBujenje.dbeSobaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Soba,Tip : integer;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaZasedenihSob(dmBelezke.TekociObrat, 0,Soba,Tip) then
                dmBelezke.sqlBujenjePROSTOR_ID.AsInteger := Soba;
            end;
  end;
end;

end.
