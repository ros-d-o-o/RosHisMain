unit DialogDolocila1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DIALOGOSNOVA, StdCtrls, DBCtrls, wwdblook, ExtCtrls, Grids, DBGrids,
  Buttons, Mask, ComCtrls;

type
  TdlgDolocila1 = class(TdlgOsnova)
    gbPOP: TGroupBox;
    Label13: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    edVrstaPop: TDBEdit;
    edProcentPop: TDBEdit;
    edZnesekPop: TDBEdit;
    cbNazivVrstePop: TDBLookupComboBox;
    cbValutaPop: TDBLookupComboBox;
    gbSobe: TGroupBox;
    btnNovaSoba: TSpeedButton;
    btnBrisanjeSobe: TSpeedButton;
    btnSpreminjanje: TSpeedButton;
    DBGrid1: TDBGrid;
    gbOP: TGroupBox;
    Obdobje: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    btnGost: TSpeedButton;
    Label3: TLabel;
    Label14: TLabel;
    edObdobjeOd: TDBEdit;
    edObdobjeDo: TDBEdit;
    edPartner: TDBEdit;
    edGost: TDBEdit;
    edNazivGosta: TDBEdit;
    edTipProstora: TDBEdit;
    edSteviloSob: TDBEdit;
    edOseb: TDBEdit;
    edTipGosta: TDBEdit;
    cbPrvaStoritev: TComboBox;
    cbZadnjaStoritev: TComboBox;
    cbNazivTipaGosta: TDBLookupComboBox;
    cbNazivTipaProstora: TDBLookupComboBox;
    DBRadioGroup1: TDBRadioGroup;
    cbNazivPartnerja: TwwDBLookupCombo;
    rgSpol: TDBRadioGroup;
    gbStoritve: TGroupBox;
    btnNovaStoritev: TSpeedButton;
    btnBrisanjeStoritve: TSpeedButton;
    DBGrid2: TDBGrid;
    gbOpombe: TGroupBox;
    DBMemo1: TDBMemo;
    procedure cbPrvaStoritevChange(Sender: TObject);
    procedure cbZadnjaStoritevChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edTipGostaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edTipProstoraKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPartnerKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edNazivGostaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edVrstaPopKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure btnNovaSobaClick(Sender: TObject);
    procedure btnBrisanjeSobeClick(Sender: TObject);
    procedure btnNovaStoritevClick(Sender: TObject);
    procedure btnBrisanjeStoritveClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1ColEnter(Sender: TObject);
    procedure btnGostClick(Sender: TObject);
    procedure edGostChange(Sender: TObject);
    procedure edObdobjeDoExit(Sender: TObject);
    procedure edSteviloSobExit(Sender: TObject);
    procedure edNazivGostaExit(Sender: TObject);
    procedure edTipGostaExit(Sender: TObject);
    procedure edTipProstoraExit(Sender: TObject);
    procedure edOsebExit(Sender: TObject);
  private
    { Private declarations }
    PrvotnoDolocilo : Integer;
    FIzvajamoDropDown : Boolean;
    FPreskociPreverjanjeGosta : Boolean;
    procedure PoazurirajGumbeSob;
    procedure PoazurirajGumbeStoritev;
    procedure ObdelajPopust;
    procedure PoazurirajGrid;
    procedure PoazurirajCancel;
    procedure PoazurirajEnableNazivaGosta;
  public
    { Public declarations }
    procedure ZascitiPanelo(Zasciti:Boolean);override;
    { zasciti vnos v vsa polja dialoga }
  end;

var
  dlgDolocila1: TdlgDolocila1;

implementation

uses DataDolocila, DataPopusti, DataSobeRezervacije, FormIzbiraProstora,
  DialogSobeRezervacije, DataStoritveRezervacije, FormStoritveZaIzbiro,
  FormGosti, DataGosti, FrmPartnerOracle, DataProstori, AppGlob,
  DataStoritveOsnova;

{$R *.DFM}

procedure TdlgDolocila1.cbPrvaStoritevChange(Sender: TObject);
begin
  with dmDolocila,cbPrvaStoritev do
    tblDolocila['TIP_OBROK_P'] := Items[ItemIndex];
end;

procedure TdlgDolocila1.cbZadnjaStoritevChange(Sender: TObject);
begin
  with dmDolocila,cbZadnjaStoritev do
    tblDolocila['TIP_OBROK_O'] := Items[ItemIndex];
end;

procedure TdlgDolocila1.FormShow(Sender: TObject);
var
  I : Integer;
begin
  btnCancel.Enabled := True;
  PoazurirajEnableNazivaGosta;
  with dmDolocila,cbPrvaStoritev do
    begin
      Caption := 'Doloèilo '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger);
      I := Pos(tblDolocila['TIP_OBROK_P'],CrkeStoritve);
      if I=0 then I := 1;
      ItemIndex := I-1;
    end;
  with dmDolocila,cbZadnjaStoritev do
    begin
      I := Pos(tblDolocila['TIP_OBROK_O'],CrkeStoritve);
      if I=0 then I := 1;
      ItemIndex := I-1;
    end;
end;

procedure TdlgDolocila1.ObdelajPopust;
begin
  with dmDolocila,dmPopusti do
    begin
      if tblDolocila['POPUST_ID']<>0 then
        begin
          if tblDolocila.State<>dsBrowse then
            begin
              tblPopustiLookup.Locate('POPUST_ID',tblDolocilaPOPUST_ID.AsInteger,[]);
              tblDolocila['POPUST_PROC'] := tblPopustiLookupODSTOTEK.AsFloat;
            end;
          edProcentPop.Enabled := False;
          edZnesekPop.Enabled := False;
          cbValutaPop.Enabled := False;
        end
      else
        begin
          edProcentPop.Enabled := True;
          edZnesekPop.Enabled := True;
          cbValutaPop.Enabled := True;
        end;
    end;
end;

procedure TdlgDolocila1.btnNovaSobaClick(Sender: TObject);
var
  Prostor:Integer;
  Napaka, Prosto_L : LongInt;
begin
  if not btnNovaSoba.Enabled then Exit;
  with dmSobeRezervacije,dmDolocila,frmIzbiraProstora do
    if IzbiraProstora(tblDolocilaOBRAT_ID.AsInteger,tblDolocilaVRSTA_PROSTORA.AsInteger,
                      tblDolocilaTIP_PROSTORA.AsInteger,Prostor) then
      begin
        if not Invert_Prosto(tblDolocilaOBRAT_ID.AsInteger,
                             tblDolocilaVRSTA_PROSTORA.AsInteger,
                             tblDolocilaTIP_PROSTORA.AsInteger,
                             Prostor, { stevilka sobe }
                             tblDolocilaDATUM_ZAC.AsDateTime,
                             tblDolocilaDATUM_KON.AsDateTime,
                             1, { operacija zasedanja }
                             1, { koliko oseb - probamo samo za eno }
                             DolociM_Z,
                             Napaka, Prosto_L) then
          SplosnaNapaka('Sobe '+IntToStr(Prostor)+' ni možno rezervirati !')
        else
          begin
            PoazurirajCancel;
            tblSobeRezervacije.Append;
            tblSobeRezervacije['PROSTOR_ID']   := Prostor; { ostalo z M-S }
            tblSobeRezervacije['KOLIKO_OSEB']  := 1;
            tblSobeRezervacije['KORISTI_OSEB'] := 0;
            dlgSobeRezervacije.Dodajanje;
            PoazurirajGumbeSob;
          end;
      end;
end;

procedure TdlgDolocila1.btnBrisanjeSobeClick(Sender: TObject);
begin
  if not btnBrisanjeSobe.Enabled then Exit;
  with dmSobeRezervacije do
    begin
      PoazurirajCancel;
      SplosnoBrisanje(tblSobeRezervacije,'Brišem tekoèo sobo ?');
      PoazurirajGumbeSob;
    end;
end;

procedure TdlgDolocila1.PoazurirajGumbeSob;
begin
  with dmSobeRezervacije do
    begin
      btnBrisanjeSobe.Enabled := not (tblSobeRezervacije.EOF and tblSobeRezervacije.BOF);
      btnSpreminjanje.Enabled := btnBrisanjeSobe.Enabled;
    end;
  edTipProstora.Enabled := not btnBrisanjeSobe.Enabled;
  cbNazivTipaProstora.Enabled := not btnBrisanjeSobe.Enabled;
end;

procedure TdlgDolocila1.btnNovaStoritevClick(Sender: TObject);
var
  DovoljeneVrsteStoritev : TMnozicaVrstStoritev;
  TekocaVrsta,Vrsta,Sifra : Integer;
begin
  DovoljeneVrsteStoritev := [3..4];
  with dmStoritveRezervacije,dmDolocila do
    if BivanjeZeIzbrano(tblDolocila['REZERVACIJA_ID'],
                        tblDolocila['DOLOCILO_ID']) then
      begin
        Exclude(DovoljeneVrsteStoritev,3); { izlocimo bivanje }
        TekocaVrsta := 4;
      end
    else
      TekocaVrsta := 3; { po defoltu bivanje }
  if frmStoritveZaIzbiro.IzbiraStoritve(DovoljeneVrsteStoritev,
                                        TekocaVrsta,
                                        Vrsta,Sifra) then
    with dmStoritveRezervacije do
      begin
        PoazurirajCancel;
        tblStoritveRezervacije.Append;
        tblStoritveRezervacije['VRSTA_STORITVE'] := Vrsta; { ostalo M-S }
        tblStoritveRezervacije['STORITEV_ID'] := Sifra;
        tblStoritveRezervacije.Post;
        PoazurirajGumbeStoritev;
      end;
end;

procedure TdlgDolocila1.btnBrisanjeStoritveClick(Sender: TObject);
begin
  if not btnBrisanjeStoritve.Enabled then Exit;
  with dmStoritveRezervacije do
    begin
      PoazurirajCancel;
      SplosnoBrisanje(tblStoritveRezervacije,'Brišem tekoèo storitev ?');
      PoazurirajGumbeStoritev;
    end;
end;

procedure TdlgDolocila1.PoazurirajGumbeStoritev;
begin
  with dmStoritveRezervacije do
    btnBrisanjeStoritve.Enabled := not (tblStoritveRezervacije.EOF and
                                        tblStoritveRezervacije.BOF);
end;

procedure TdlgDolocila1.PoazurirajGrid;
begin
  PoazurirajGumbeSob;
  PoazurirajGumbeStoritev;
end;

procedure TdlgDolocila1.btnGostClick(Sender: TObject);
var
  Gost : Integer;
begin
  FPreskociPreverjanjeGosta := True;
  ActiveControl := edGost;
  with frmGosti,dmDolocila,dmGosti do
    begin
      if IzbiraGosta(Gost) then
        begin
          tblDolocila['GOST_ID'] := Gost;
          tblDolocila['NAZIV_OSEBA'] := tblGostiNAZIV.AsString;
        end;
    end;
  FPreskociPreverjanjeGosta := False;
end;

procedure TdlgDolocila1.edGostChange(Sender: TObject);
begin
  PoazurirajEnableNazivaGosta;
end;

procedure TdlgDolocila1.PoazurirajEnableNazivaGosta;
begin
  edNazivGosta.Enabled := dmDolocila.tblDolocila['GOST_ID']=Null;
end;

procedure TdlgDolocila1.edObdobjeDoExit(Sender: TObject);
begin
  dmDolocila.PreveriDatumOdDo;
end;

procedure TdlgDolocila1.edSteviloSobExit(Sender: TObject);
begin
  with dmDolocila do
    begin
      if tblDolocila.State=dsBrowse then Exit;
      if not PreveriSteviloSob then Exit;
      if tblDolocilaKOLIKO_OSEB.AsInteger = 0 then
        tblDolocila['KOLIKO_OSEB'] := SteviloOseb;
    end;
end;

procedure TdlgDolocila1.edNazivGostaExit(Sender: TObject);
begin
  if not FPreskociPreverjanjeGosta then
    dmDolocila.PreveriGosta;
end;

procedure TdlgDolocila1.edTipGostaExit(Sender: TObject);
begin
  if ModalResult<>mrCancel then
    if not FIzvajamoDropDown then
      dmDolocila.PreveriTipGosta;
  FIzvajamoDropDown := False;
end;

procedure TdlgDolocila1.edTipProstoraExit(Sender: TObject);
begin
  if ModalResult<>mrCancel then
    if not FIzvajamoDropDown then
      dmDolocila.PreveriTipProstora;
  FIzvajamoDropDown := False;
end;

procedure TdlgDolocila1.edOsebExit(Sender: TObject);
begin
  dmDolocila.PreveriSteviloOseb;
end;

procedure TdlgDolocila1.edTipGostaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      FIzvajamoDropDown := True;
      ActiveControl := cbNazivTipaGosta;
      cbNazivTipaGosta.DropDown;
      Key := 0;
    end;
end;

procedure TdlgDolocila1.edTipProstoraKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      FIzvajamoDropDown := True;
      ActiveControl := cbNazivTipaProstora;
      cbNazivTipaProstora.DropDown;
      Key := 0;
    end;
end;

procedure TdlgDolocila1.edPartnerKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Partner : Integer;
begin
  if Key = VK_F2 then
    begin
      ActiveControl := cbNazivPartnerja;
      cbNazivPartnerja.DropDown;
      Key := 0;
    end
  else if Key = VK_F12 then
    begin
      if FrmPartnerSQL.IzbiraPartnerja(Partner) then
        dmDolocila.tblDolocila['PARTNER_ID'] := Partner;
      Key := 0;
    end;
end;

procedure TdlgDolocila1.edNazivGostaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      ActiveControl := edGost;
      btnGostClick(Self);
      Key := 0;
    end;
end;

procedure TdlgDolocila1.edVrstaPopKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      ActiveControl := cbNazivVrstePop;
      cbNazivVrstePop.DropDown;
      Key := 0;
    end;
end;

procedure TdlgDolocila1.btnSpreminjanjeClick(Sender: TObject);
begin
  if not btnSpreminjanje.Enabled then Exit;
  PoazurirajCancel;
  dlgSobeRezervacije.Spreminjanje;
end;

procedure TdlgDolocila1.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      Close;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnNovaSobaClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjeSobeClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      if btnSpreminjanje.Enabled then
        btnSpreminjanjeClick(Sender)
      else
        btnNovaSobaClick(Sender);
      Key := 0;
    end;
  end;
end;

procedure TdlgDolocila1.DBGrid2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      Close;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnNovaStoritevClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjeStoritveClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      Key := 0;
    end;
  end;
end;

procedure TdlgDolocila1.ZascitiPanelo(Zasciti:Boolean);
begin
  gbOP.Enabled := not Zasciti;
  gbOpombe.Enabled := not Zasciti;
  gbPOP.Enabled := not Zasciti;
  gbSobe.Enabled := not Zasciti;
  gbStoritve.Enabled := not Zasciti;
  btnCancel.Visible := not Zasciti;
end;

procedure TdlgDolocila1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Prostor : Integer;
begin
  inherited;
  if Key = VK_F5 then
    with dmDolocila do
      begin
        frmIzbiraProstora.SeznamProstihSob(tblDolocilaOBRAT_ID.AsInteger,
                                           tblDolocilaVRSTA_PROSTORA.AsInteger,
                                           Prostor);
        Key := 0;
      end;
end;

procedure TdlgDolocila1.DBGrid1ColEnter(Sender: TObject);
begin
  if btnCancel.Enabled then
    PoazurirajCancel;
end;

procedure TdlgDolocila1.PoazurirajCancel;
begin
  with dmDolocila.tblDolocila do
    if State<>dsBrowse then
      Post;
  btnCancel.Enabled := False;
end;

end.
