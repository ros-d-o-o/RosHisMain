unit DialogSobeRezervacije;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, DB, ExtCtrls, ComCtrls, Mask, DBCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel, cxDBLabel;

type
  TdlgSobeRezervacije = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    btnCancel: TBitBtn;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Label3: TLabel;
    edGost: TDBEdit;
    edNazivGosta: TDBEdit;
    btnGost: TButton;
    cbFix: TCheckBox;
    cxDBLabel1: TcxDBLabel;
    cxDBLabel2: TcxDBLabel;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnGostClick(Sender: TObject);
    procedure edNazivGostaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edGostExit(Sender: TObject);
    procedure edNazivGostaExit(Sender: TObject);
    procedure cbFixClick(Sender: TObject);
    procedure DBEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit1Exit(Sender: TObject);
    procedure DBEdit1Enter(Sender: TObject);
  private
    { Private declarations }
    init : boolean;
    Old_TipProstor,Old_Prostor : integer;
    procedure PoazurirajEnableNazivaGosta;
  public
    { Public declarations }
    procedure Spreminjanje;
    procedure Dodajanje;
  end;

var
  dlgSobeRezervacije: TdlgSobeRezervacije;

implementation

uses DataSobeRezervacije, DialogOsnova, DataGostiIzbira,
  AppGlob, DataGosti, Global_params, UnitListeREC, DataDolocila,
  FormIzbiraProstora, DataRezervacije, DataSQL, UnitPrevod, DataProstori, FormStylesRcp;

{$R *.DFM}

procedure TdlgSobeRezervacije.Dodajanje;
begin
  { Smo ze v insert modu }
  init := true;
  ShowModal;
end;

procedure TdlgSobeRezervacije.Spreminjanje;
begin
  init := true;
  dmSobeRezervacije.sqlSobeRezervacije.Edit;
  ShowModal;
end;

procedure TdlgSobeRezervacije.FormShow(Sender: TObject);
begin
  ActiveControl := DBEdit2;
  PoazurirajEnableNazivaGosta;
  cbFix.Checked := dmSobeRezervacije.sqlSobeRezervacijeFIKSIRANA.AsInteger=1;

  if dmSobeRezervacije.sqlSobeRezervacije.State = dsInsert then begin
    if DBEdit2.CanFocus then
      DBEdit2.SetFocus;
  end
  else if DBEdit1.CanFocus then
    DBEdit1.SetFocus;

  Old_TipProstor := dmSobeRezervacije.sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger;
  Old_Prostor := dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger;

  init := false;
end;

procedure TdlgSobeRezervacije.DBEdit1Enter(Sender: TObject);
begin
  Old_TipProstor := dmSobeRezervacije.sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger;
  Old_Prostor := dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger;
end;

procedure TdlgSobeRezervacije.DBEdit1Exit(Sender: TObject);

  function SobaJeNeuporabne : boolean;
  begin
    Result := false;

    try
      with dmDolocila do
        dmSQL.Query('select PROSTOR_ID from PROSTOR ' +
                     'where PROSTOR_ID = '+IntToStr(dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger) +
                      ' and OBRAT_ID = '+IntToStr(tblDolocilaOBRAT_ID.AsInteger) +
                      ' and STATUS_N = 3 '+
                      ' and DAT_NEUPORAB_OD < '+FormatSQLDate(tblDolocilaDATUM_KON.AsDateTime) +
                      ' and DAT_NEUPORAB_DO > '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime) +
                    ' union '+
                    'select PROSTOR_ID from PROSTOR_STANJE ' +
                     'where PROSTOR_ID = '+IntToStr(dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger) +
                      ' and OBRAT_ID = '+IntToStr(tblDolocilaOBRAT_ID.AsInteger) +
                      ' and STATUS = 3 '+
                      ' and DATUM_OD < '+FormatSQLDate(tblDolocilaDATUM_KON.AsDateTime) +
                      ' and DATUM_DO > '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime), 'dbRecepc');

      Result := (not dmSQL.Prazno) AND
                (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger = dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger);

    except
    end;
  end;

  procedure ZapisiSobo;
  var
    Napaka, Prosto_L : LongInt;
    Tekst : string;
  begin
    with dmSobeRezervacije,dmDolocila do begin

      if SobaJeZeIzbrana(tblDolocilaREZERVACIJA_ID.AsInteger,
                         tblDolocilaDOLOCILO_ID.AsInteger,
                         dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger) then begin
        if Prevedi_prm then
          SplosnaNapaka('Soba je veè odabrana !')
        else
          SplosnaNapaka('Ta soba je že izbrana !');

        dmSobeRezervacije.sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger := Old_TipProstor;
        dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger := Old_Prostor;
        if DBEdit1.CanFocus then
          DBEdit1.SetFocus;
      end
      else if SobaJeNeuporabne then begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('Soba ')+IntToStr(dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger)+PrevedenTekst(' je u odabranom razdoblju neupotrebljiva!')
        else
          Tekst := PrevedenTekst('Soba ')+IntToStr(dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger)+PrevedenTekst(' je v izbranem obdobju neuporabna!');

        Application.MessageBox(PChar(Tekst), PChar(PrevedenTekst('Napaka')),
                                MB_ICONHAND+MB_OK);

        dmSobeRezervacije.sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger := Old_TipProstor;
        dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger := Old_Prostor;
        if DBEdit1.CanFocus then
          DBEdit1.SetFocus;
      end
      else if (tblDolocilaVRSTA_PROSTORA.AsInteger = 0) AND
              (not Invert_Prosto(tblDolocilaOBRAT_ID.AsInteger,
                                tblDolocilaVRSTA_PROSTORA.AsInteger,
                                dmSobeRezervacije.sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger,  { tblDolocilaTIP_PROSTORA.AsInteger, }
                                dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger, { stevilka sobe }
                                tblDolocilaTIP_GOST_ID.AsInteger,
                                tblDolocilaDATUM_ZAC.AsDateTime,
                                tblDolocilaDATUM_KON.AsDateTime,
                                1, { operacija zasedanja }
                                1, { koliko oseb - probamo samo za eno }
                                DolociM_Z,
                                Napaka, Prosto_L)) then begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('Sobe ')+IntToStr(dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger)+PrevedenTekst(' nije moguèe rezervisati !')
        else
          Tekst := PrevedenTekst('Sobe ')+IntToStr(dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger)+PrevedenTekst(' ni možno rezervirati !');

        Application.MessageBox(PChar(Tekst), PChar(PrevedenTekst('Napaka')),
                                MB_ICONHAND+MB_OK);


        dmSobeRezervacije.sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger := Old_TipProstor;
        dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger := Old_Prostor;
        if DBEdit1.CanFocus then
          DBEdit1.SetFocus;
      end
      else begin

//        SobeIstiTP := true;

        Old_TipProstor := dmSobeRezervacije.sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger;
        Old_Prostor := dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger;

      end;
    end;

  end;

begin
  if init then Exit;

  if Old_Prostor <> dmSobeRezervacije.sqlSobeRezervacijePROSTOR_ID.AsInteger then
    ZapisiSobo;
end;

procedure TdlgSobeRezervacije.DBEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);

  procedure IzberiSobo;
  var
    TipProstor,Prostor, KolS, i : Integer;
    Multi, VecTP, SobeIstiTP : boolean;
  begin
    with dmSobeRezervacije,dmDolocila,frmIzbiraProstora do begin
      Multi := false;
      VecTP := false; //sqlSobeRezervacije.Eof and sqlSobeRezervacije.Bof;
      if IzbiraProstora(Multi, VecTP,
                        tblDolocilaOBRAT_ID.AsInteger, dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger,
                        tblDolocilaVRSTA_PROSTORA.AsInteger, tblDolocilaTIP_PROSTORA.AsInteger,
                        tblDolocilaDATUM_ZAC.AsDateTime,tblDolocilaDATUM_KON.AsDateTime,
                        tblDolocilaALI_ZASEDA_LEZ.AsString,
                        TipProstor,Prostor) then begin


        if Prostor=0 then Exit;

        sqlSobeRezervacije['TIP_PROSTOR_ID']  := TipProstor;  { tblDolocilaTIP_PROSTORA.AsInteger;}
        sqlSobeRezervacije['PROSTOR_ID']      := Prostor;

        DBEdit1Exit(Self);

      end;
    end;

  end;

begin
  if Key = VK_F2 then
    begin
      IzberiSobo;
      Key := 0;
    end;
end;

procedure TdlgSobeRezervacije.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if ModalResult=mrOk then
    begin
      try
        dmSobeRezervacije.sqlSobeRezervacije.Post;
        CanClose := True;
      except
        CanClose := False;
        raise;
      end;
    end
  else
    dmSobeRezervacije.sqlSobeRezervacije.Cancel;
end;

procedure TdlgSobeRezervacije.cbFixClick(Sender: TObject);
begin
 dmSobeRezervacije.sqlSobeRezervacijeFIKSIRANA.AsInteger := Ord(cbFix.Checked);
end;

procedure TdlgSobeRezervacije.FormCreate(Sender: TObject);
begin
  OnKeyPress := dlgOsnova.FormKeyPress;
end;

procedure TdlgSobeRezervacije.btnGostClick(Sender: TObject);
var
  Gost : double;
  jezik,valuta : Integer;
  Naziv,naslov,kraj,rojen,opomba:string;
  drz_id:integer;
  spo:string;
begin
  with dmSobeRezervacije,dmGostiIzbira do
    begin
      if ListaVsehGostov(Gost,Naziv,naslov,kraj,rojen,opomba,drz_id,spo) then begin
        sqlSobeRezervacije['GOST_ID'] := Gost;
        sqlSobeRezervacije['NAZIV_OSEBA'] := Naziv;
      end;
    end;
end;

procedure TdlgSobeRezervacije.edNazivGostaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      ActiveControl := edGost;
      btnGostClick(Self);
      Key := 0;
    end;
end;

procedure TdlgSobeRezervacije.edGostExit(Sender: TObject);

  function StevilkaGostaOK : boolean;
  begin
    with dmSobeRezervacije do begin
      Result := dmGosti.GostObstaja(sqlSobeRezervacijeGOST_ID.Value);
      if not Result then begin
        SplosnaNapaka('Napaèna številka gosta !');
        sqlSobeRezervacijeGOST_ID.FocusControl;
      end;
    end;
  end;

begin
  with dmSobeRezervacije do
    if (sqlSobeRezervacije['GOST_ID']<>Null) and StevilkaGostaOK then begin
      sqlSobeRezervacije['NAZIV_OSEBA'] := dmGosti.tblGostiNAZIV.AsString;
    end;
  PoazurirajEnableNazivaGosta;
end;

procedure TdlgSobeRezervacije.PoazurirajEnableNazivaGosta;
begin
  edNazivGosta.Enabled := dmSobeRezervacije.sqlSobeRezervacije['GOST_ID']=Null;
end;

procedure TdlgSobeRezervacije.edNazivGostaExit(Sender: TObject);
begin
  dmSobeRezervacije.sqlSobeRezervacijeNAZIV_OSEBA.AsString := Trim(dmSobeRezervacije.sqlSobeRezervacijeNAZIV_OSEBA.AsString);
end;

end.


