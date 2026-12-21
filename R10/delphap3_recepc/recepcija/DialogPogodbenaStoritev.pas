unit DialogPogodbenaStoritev;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls;

type
  TdlgPogodbenaStoritev = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cbObrat: TComboBox;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    edVrsta: TEdit;
    edStoritev: TEdit;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    procedure FormCreate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    ObratStoritve : Integer;
    DatVeljOd,DatVeljDo : TDateTime;
    function PripraviPodatke : Boolean;
    function Dodajanje(Vrsta,Sifra,VklTT:Integer;var NSifraAI:Integer):Boolean;
    function Spreminjanje:Boolean;
  end;

var
  dlgPogodbenaStoritev: TdlgPogodbenaStoritev;

implementation

uses DataCenik, DataPogodbe, DataStoritveOsnova, FormIzbiraCenika, FinGlob,
  DialogOsnova, DB, RecpGlob, Global_params, DataSQL, AppGlob, UnitPrevod,
  DataStor_Cenik;

{$R *.DFM}

function TdlgPogodbenaStoritev.Dodajanje(Vrsta,Sifra,VklTT:Integer;var NSifraAI:Integer):Boolean;
var
  OK : boolean;
begin
  with dmCenik,dmPogodbe do begin
    tblCenik.Insert;
    NSifraAI := tblCenik['CENIK_AI'];
    tblCenik['POGODBA_ID'] := tblPogodbe['POGODBA_ID'];
    tblCenik['VRSTA_STORITVE'] := Vrsta;
    tblCenik['STORITEV_ID'] := Sifra;
    tblCenik['NAZIV'] := dmStoritveOsnova.ImeStoritve(Vrsta,Sifra);

    tblCenik['DAT_VELJ_OD'] := DatVeljOd;
    tblCenik['DAT_VELJ_DO'] := DatVeljDo;
    tblCenik['OBRAT_ID'] := ObratStoritve;
    if tblCenikVRSTA_STORITVE.AsInteger=3 then
      tblCenik['TT_VKLJUCENA'] := VklTT;
    if tblCenikVRSTA_STORITVE.AsInteger<>4 then
      tblCenik['WEB'] := CenikJeWEB(tblPogodbe['POGODBA_ID'])
    else
      tblCenik['WEB'] := 0;
    Result := False;

    dmsql.query('select distinct DAT_VELJ_OD, DAT_VELJ_DO '+
                  'from CENIK '+
                ' where POGODBA_ID = '+IntToStr(tblPogodbe['POGODBA_ID'])+
                  ' and OBRAT_ID = '+IntToStr(ObratStoritve)+
                  ' and VRSTA_STORITVE = '+IntToStr(Vrsta)+
                  ' and STORITEV_ID = '+IntToStr(Sifra)+
                  ' and DAT_VELJ_OD <> '+FormatSQLDate(DatVeljOd)+
                  ' and DAT_VELJ_OD <= '+FormatSQLDate(DatVeljDo)+
                  ' and DAT_VELJ_DO >= '+FormatSQLDate(DatVeljOd), 'dbRecepc');
    if (not dmsql.Prazno) then
      OK := MessageDlg(PrevedenTekst('Storitev se prekriva z že obstojeèo ! NADALJUJEM ? '), mtConfirmation, [mbYes, mbNo], 0) = mrYes
    else
      OK := true;

    if OK then begin
      try
        tblCenik.Post;
        Result := True;
      except
        tblCenik.Cancel;
        SplosnaNapaka('Takšna storitev že obstaja !');
      end;
    end
    else
      tblCenik.Cancel;
  end;
end;


function TdlgPogodbenaStoritev.PripraviPodatke : Boolean;
begin
  Caption := 'Dodajanje';
  with dmCenik,dmPogodbe do
    begin
      cbObrat.ItemIndex := PozicijaObrata(ObratStoritve);
      DatVeljOd := tblPogodbe['DAT_VELJ_OD'];
      DatVeljDo := tblPogodbe['DAT_VELJ_DO'];
      EditDatumOd.Text := DateToStr(DatVeljOd);
      EditDatumDo.Text := DateToStr(DatVeljDo);

      Result := ShowModal=mrOk;
    end;
end;

function TdlgPogodbenaStoritev.Spreminjanje : boolean;
begin
  Caption := 'Spreminjanje';
  with dmCenik,dmPogodbe do
    begin
      if cbObrat.Enabled then begin
        ObratStoritve := tblCenik['OBRAT_ID'];
        cbObrat.ItemIndex := PozicijaObrata(ObratStoritve);
      end;
      if EditDatumOd.Enabled then begin
        DatVeljOd := tblCenik['DAT_VELJ_OD'];
        DatVeljDo := tblCenik['DAT_VELJ_DO'];
        EditDatumOd.Text := DateToStr(DatVeljOd);
        EditDatumDo.Text := DateToStr(DatVeljDo);
      end;
//      edVrsta.Text := tblCenik['Naziv vrste'];
//      edStoritev.Text := tblCenik['NAZIV'];

      Result := ShowModal=mrOk;

    end;
end;

procedure TdlgPogodbenaStoritev.FormCreate(Sender: TObject);
begin
  cbObrat.Items.Assign(frmIzbiraCenika.cbObrat.Items);
  cbObrat.ItemIndex := 0;
  ObratStoritve := TekociObrat;
  OnKeyPress := dlgOsnova.FormKeyPress;
end;

procedure TdlgPogodbenaStoritev.cbObratChange(Sender: TObject);
begin
  ObratStoritve := SifraObrataIzPozicije(cbObrat.ItemIndex);
  {dmCenik.tblCenik['OBRAT_ID'] := ObratStoritve;}
end;

procedure TdlgPogodbenaStoritev.EditDatumOdExit(Sender: TObject);
begin
  DatVeljOd := Int(StrToDate(EditDatumOd.Text));
end;

procedure TdlgPogodbenaStoritev.EditDatumDoExit(Sender: TObject);
begin
  DatVeljDo := Int(StrToDate(EditDatumDo.Text));
end;

end.
