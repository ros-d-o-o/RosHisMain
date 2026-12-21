unit FormRezervacije;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, ExtCtrls, ComCtrls, StdCtrls, Buttons, DB, Mask, Menus,
  wwidlg;

type
  TfrmRezervacije = class(TForm)
    StatusBar1: TStatusBar;
    grid: TDBGrid;
    popWord: TPopupMenu;
    miObvestilo: TMenuItem;
    miOpozorilo: TMenuItem;
    Panel2: TPanel;
    fldSearch: TEdit;
    Label1: TLabel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Label13: TLabel;
    btnIzbiraKljuca: TSpeedButton;
    cbObrat: TComboBox;
    cbStatus: TComboBox;
    btnStevilka: TSpeedButton;
    Label10: TLabel;
    btnF9: TSpeedButton;
    Label11: TLabel;
    btnNaziv: TSpeedButton;
    Label9: TLabel;
    btnF10: TSpeedButton;
    Label12: TLabel;
    btnF11: TSpeedButton;
    Label4: TLabel;
    Label5: TLabel;
    cbUpostevajOpcijo: TCheckBox;
    Label6: TLabel;
    edDatumOd: TMaskEdit;
    Label7: TLabel;
    edDatumDo: TMaskEdit;
    Label8: TLabel;
    cbVsi: TCheckBox;
    Label2: TLabel;
    Label3: TLabel;
    btnNovi: TSpeedButton;
    btnNovoDolocilo: TSpeedButton;
    btnSpreminjanje: TSpeedButton;
    btnSpreminjanjeDolocila: TSpeedButton;
    btnBrisanje: TSpeedButton;
    btnWordSeznam: TSpeedButton;
    btnWord: TBitBtn;
    btnTiskaj: TBitBtn;
    BitBtn1: TBitBtn;
    Potrdilo1: TMenuItem;
    N1: TMenuItem;
    Polonica1: TMenuItem;
    Obvestilorezervacija1: TMenuItem;
    Obvestilodoloilo1: TMenuItem;
    Ponudba1: TMenuItem;
    SpeedButton1: TSpeedButton;
    btnF12: TSpeedButton;
    Label14: TLabel;
    btnMail: TBitBtn;
    Obvestilovsadoloila1: TMenuItem;
    BitBtn2: TBitBtn;
    SpeedButton5: TSpeedButton;
    Polonicaakajoi1: TMenuItem;
    btnStorno: TSpeedButton;
    Storno1: TMenuItem;
    Obvestilooplailu1: TMenuItem;
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure PoazurirajGumbe;
    procedure btnBrisanjeClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure gridDblClick(Sender: TObject);
    procedure btnNovoDolociloClick(Sender: TObject);
    procedure btnSpreminjanjeDolocilaClick(Sender: TObject);
    procedure btnStornoClick(Sender: TObject);
    procedure btnWordClick(Sender: TObject);
    procedure btnIzbiraKljucaClick(Sender: TObject);
    procedure cbUpostevajOpcijoClick(Sender: TObject);
    procedure cbStatusChange(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure miObvestiloClick(Sender: TObject);
    procedure miOpozoriloClick(Sender: TObject);
    procedure cbVsiClick(Sender: TObject);
    procedure btnStevilkaClick(Sender: TObject);
    procedure btnNazivClick(Sender: TObject);
    procedure btnF9Click(Sender: TObject);
    procedure btnF10Click(Sender: TObject);
    procedure btnWordSeznamClick(Sender: TObject);
    procedure btnF11Click(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure Potrdilo1Click(Sender: TObject);
    procedure Polonica1Click(Sender: TObject);
    procedure Obvestilorezervacija1Click(Sender: TObject);
    procedure Obvestilodoloilo1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Ponudba1Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure btnF12Click(Sender: TObject);
    procedure btnMailClick(Sender: TObject);
    procedure Obvestilovsadoloila1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure gridDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure Polonicaakajoi1Click(Sender: TObject);
    procedure Storno1Click(Sender: TObject);
    procedure Obvestilooplailu1Click(Sender: TObject);
  private
    { Private declarations }
    FSort : Integer;
    SpremembaStatusa, Seznam, E_mail : boolean;
    procedure dsDataChange(Sender: TObject; Field: TField);
    procedure PoazurirajOpcijePrikaza;
    procedure ZascitiDatume;
  public
    { Public declarations }
    function Povprasaj(Vrsta:Integer):Boolean;
    { Vrsta: 0 - po nazivu, 1 - po stevilki, 2 - po datumu }
    procedure VnosRezervacij(Obrat:Integer;LahkoSpreminjaObrat,LahkoSpreminjaStatus:Boolean;Vrsta:Integer);
    { Obrat:   Defolt obrat
      LahkoSpreminjaObrat: False=> obrat je zafiksiran }
  end;

var
  frmRezervacije: TfrmRezervacije;

implementation

uses DataRezervacije, DialogRezervacije, AppGlob, RecpGlob, Global_params,
  DataDolocila, DialogDolocila,
  DialogKriterijRezervacije, UnitKonvertSQL,
  FormIzpisRezervacij, DataSQL, 
  FormRoomingRez, UnitPrevod, AsciiStandard, FormOpombeCrmGost;

{$R *.DFM}

procedure TfrmRezervacije.cbObratChange(Sender: TObject);
begin
  try
    Exit;
    dmGlaveRezervacij.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    fldSearch.Clear;
  //  PoazurirajGumbe;
  except
  end;
end;

procedure TfrmRezervacije.FormCreate(Sender: TObject);
begin
  with cbObrat,dmGlaveRezervacij do
    begin
      Items.Assign(SeznamObratov);
      ItemIndex := PozicijaObrata(RecpGlob.TekociObrat);
      {TekociObrat := RecpGlob.TekociObrat;}
    end;

  Potrdilo1.Visible := ObdelajPrejemek_prm OR PotrdiloVzorec_prm;
  Ponudba1.Visible := PonudbaVzorec_prm;

  Obvestilooplailu1.Visible := Recepcija_prm = 'UNIOR';
// Igor 20.09.2013 >>
  Storno1.Visible := StornoVzorec_prm;
// Igor 20.09.2013 <<
  N1.Visible := Poloznica_prm;
  Polonica1.Visible := Poloznica_prm;
  Polonicaakajoi1.Visible := Poloznica_prm;

  miObvestilo.Visible  := not PotrdiDolocilo_prm;

  Obvestilorezervacija1.Visible := PotrdiDolocilo_prm;
  Obvestilodoloilo1.Visible := PotrdiDolocilo_prm;
  Obvestilovsadoloila1.Visible := PotrdiDolocilo_prm;

  SpeedButton5.Visible := SAVA_Tocka_prm;

  if (Recepcija_prm = 'DELFIN') AND AvansJeRacun_prm then begin
    frmRezervacije.WindowState := wsMaximized;

    grid.Columns.Items[0].Alignment := taLeftJustify;
    grid.Columns.Items[0].FieldName := 'REZERVACIJA_ID';
    grid.Columns.Items[0].Title.Caption := 'Rez';
    grid.Columns.Items[0].Width := 40;

    grid.Columns.Items[1].Alignment := taLeftJustify;
    grid.Columns.Items[1].FieldName := 'DOLOCILO_ID';
    grid.Columns.Items[1].Title.Caption := 'Dol';
    grid.Columns.Items[1].Width := 22;

    grid.Columns.Items[2].FieldName := 'Stat_Rez';
    grid.Columns.Items[2].Title.Caption := 'Status';
    grid.Columns.Items[2].Width := 40;

    grid.Columns.Items[3].FieldName := 'STATUS';
    grid.Columns.Items[3].Title.Caption := 'S';
    grid.Columns.Items[3].Width := 12;

    grid.Columns.Items[4].FieldName := 'NAZIV_OSEBA';
    grid.Columns.Items[4].Title.Caption := 'Oseba';
    grid.Columns.Items[4].Width := 180;

    grid.Columns.Items[5].FieldName := 'NAZIVTIPA';
    grid.Columns.Items[5].Title.Caption := 'Tip prostora';
    grid.Columns.Items[5].Width := 111;

    grid.Columns.Items[6].FieldName := 'KOLIKO_SOB';
    grid.Columns.Items[6].Title.Caption := 'Št. sob';
    grid.Columns.Items[6].Width := 45;

    grid.Columns.Items[7].FieldName := 'KOLIKO_OSEB';
    grid.Columns.Items[7].Title.Caption := 'Št. oseb';
    grid.Columns.Items[7].Width := 45;

    grid.Columns.Items[8].FieldName := 'DATUM_ZAC';
    grid.Columns.Items[8].Title.Caption := 'Prihod';
    grid.Columns.Items[8].Width := 59;

    grid.Columns.Items[9].FieldName := 'DATUM_KON';
    grid.Columns.Items[9].Title.Caption := 'Odhod';
    grid.Columns.Items[9].Width := 59;

    grid.Columns.Items[10].FieldName := 'OPOMBA';
    grid.Columns.Items[10].Title.Caption := 'Opomba';
    grid.Columns.Items[10].Width := 150;

    grid.Columns.Items[11].FieldName := 'DAT_OPCIJA';
    grid.Columns.Items[11].Title.Caption := 'Datum opcije';
    grid.Columns.Items[11].Width := 59;

//
    grid.Columns.Items[12].FieldName := 'ZnesekAk';
    grid.Columns.Items[12].Title.Caption := 'Znesek';
    grid.Columns.Items[12].Width := 70;

    grid.Columns.Items[13].Alignment := taLeftJustify;
    grid.Columns.Items[13].FieldName := 'RacunAk';
    grid.Columns.Items[13].Title.Caption := 'Raèun';
    grid.Columns.Items[13].Width := 50;

    grid.Columns.Items[14].FieldName := 'DatumAk';
    grid.Columns.Items[14].Title.Caption := 'Datum raè.';
    grid.Columns.Items[14].Width := 59;

//
    grid.Columns.Items[15].FieldName := 'DAT_REZERVACIJA';
    grid.Columns.Items[15].Title.Caption := 'Datum rezerv.';
    grid.Columns.Items[15].Width := 59;

    grid.Columns.Items[16].FieldName := 'NAZIV';
    grid.Columns.Items[16].Title.Caption := 'Partner';
    grid.Columns.Items[16].Width := 167;

    grid.Columns.Items[17].FieldName := 'POGODBA_ID';
    grid.Columns.Items[17].Title.Caption := 'Pogodba';
    grid.Columns.Items[17].Width := 50;

    grid.Columns.Items[18].FieldName := 'NAZIV_TG';
    grid.Columns.Items[18].Title.Caption := 'Tip gosta';

    grid.Columns.Items[19].FieldName := 'Obrat';
    grid.Columns.Items[19].Title.Caption := 'Obrat';

    grid.Columns.Items[20].Alignment := taLeftJustify;
    grid.Columns.Items[20].FieldName := 'FizicnaSoba';
    grid.Columns.Items[20].Title.Caption := 'Soba';
    grid.Columns.Items[20].Width := 45;

    grid.Columns.Items[21].FieldName := 'KORISTI_OSEB';
    grid.Columns.Items[21].Title.Caption := 'Korišèeno';
    grid.Columns.Items[21].Width := 50;

    grid.Columns.Add;
    grid.Columns.Items[22].FieldName := 'Zadnja sprememba';
    grid.Columns.Items[22].Width := 130;

    grid.Columns.Items[23].FieldName := 'DATUM_UPDATE';
    grid.Columns.Items[23].Title.Caption := 'Datum';
    grid.Columns.Items[23].Width := 59;

    grid.Columns.Add;
    grid.Columns.Items[24].FieldName := 'PrviVpis';
    grid.Columns.Items[24].Title.Caption := 'Prvi vpis';
    grid.Columns.Items[24].Width := 130;

    grid.Columns.Add;
    grid.Columns.Items[25].FieldName := 'NosilecPogodbe';
    grid.Columns.Items[25].Title.Caption := 'Nosilec';
    grid.Columns.Items[25].Width := 130;

    grid.Columns.Items[26].FieldName := 'TIP_OBROK_P';
    grid.Columns.Items[26].Title.Caption := 'Obrok p.';
    grid.Columns.Items[26].Width := 50;

    grid.Columns.Items[27].FieldName := 'TIP_OBROK_O';
    grid.Columns.Items[27].Title.Caption := 'Obrok o.';
    grid.Columns.Items[27].Width := 50;

    grid.Columns.Items[28].FieldName := 'Postrezba';
    grid.Columns.Items[28].Title.Caption := 'Postrežba';
    grid.Columns.Items[28].Width := 52;

  end
  else if (Recepcija_prm='PALACE') AND Prevedi_prm {Auto_Agenc_prm  {OR (Recepcija_prm='BLED_GHT')} then begin
     { for I:=20 downto 7 do begin
        grdRezervac.Columns.Items[I].FieldName := grdRezervac.Columns.Items[I-1].FieldName;
        grdRezervac.Columns.Items[I].Title.Caption := grdRezervac.Columns.Items[I-1].Title.Caption;
        grdRezervac.Columns.Items[I].Width := grdRezervac.Columns.Items[I-1].Width;
      end; }

    grid.Columns.Items[8].FieldName := 'Placnik';
    grid.Columns.Items[8].Title.Caption := 'Plaènik';
    grid.Columns.Items[8].Width := 124;

    grid.Columns.Items[22].FieldName := 'Obrat';
    grid.Columns.Items[22].Title.Caption := 'Obrat';
    grid.Columns.Items[22].Width := 124;
  end;

  if (Recepcija_prm <> 'DELFIN') then begin
    if (RezOtrok_prm OR RezOtrokPopust_prm) then
      grid.Columns.Items[11].Title.Caption := PrevedenTekst('Oseb(otrok)')
    else
      grid.Columns.Items[11].Title.Caption := PrevedenTekst('Št. oseb');
  end;

end;

function TfrmRezervacije.Povprasaj(Vrsta:Integer):Boolean;
{ Vrsta: 0 - po nazivu, 1 - po stevilki, 2 - po datumu }
var
  Stavek, Pogoj,Sort : string;
begin
  Result := dlgKriterijRezervacije.Izbira(Vrsta,SpremembaStatusa);
  if not Result then Exit;
  dlgKriterijRezervacije.NapraviSQL(Pogoj,Sort);
  with dmGlaveRezervacij do
    begin
      Stavek :=
      'SELECT REZERV_DOLOCILA.REZERVACIJA_ID ,'#13+
      'REZERV_DOLOCILA.DOLOCILO_ID ,'#13+
      'REZERV_DOLOCILA.DATUM_ZAC ,'#13+
      'REZERV_DOLOCILA.DATUM_KON ,REZERVACIJA.DAT_OPCIJA, REZERVACIJA.NAS_ZNAK,'#13+
      'REZERVACIJA.STATUS as STATUS_R, REZERVACIJA.DAT_REZERVACIJA, REZERVACIJA.POGODBA_ID, '#13+
      'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.KOLIKO_SOB,'#13+
      'REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB, '#13+
      'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as KOLIKO_OTROK,'#13+
      'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) as KOLIKO_OTROK_1, POPUST_PROC as POPUST_PROC_1, '#13+
      'nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) as KOLIKO_OTROK_2, POPUST_PROC_1 as POPUST_PROC_2, '#13+
      'nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as KOLIKO_OTROK_3, POPUST_PROC_2 as POPUST_PROC_3 , '#13+
      'REZERV_DOLOCILA.TIP_OBROK_P, REZERV_DOLOCILA.TIP_OBROK_O, REZERV_DOLOCILA.OBROKI,'#13+
      'REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as Naziv_TG, REZERV_DOLOCILA.TIP_PROGRAM_ID,'#13+
      'REZERV_DOLOCILA.STATUS, REZERVACIJA.PARTNER_ID, REZERVACIJA.NAR_PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA,'#13+
      'REZERV_DOLOCILA.OSEBA_ID, REZERV_DOLOCILA.DATUM_UPDATE, REZERVACIJA."OSEBA_ID" as OSEBA_ID_R,REZERVACIJA.NOSILEC_ID,'+
      'REZERV_DOLOCILA.OPOMBA, ';

      if (dlgKriterijRezervacije.rgCenik.ItemIndex=1) OR (Recepcija_prm='BLED_GHT') then
        Stavek := Stavek +
              'NVL(REZERV_STOR.POGODBA_ID,REZERV_DOLOCILA.POGODBA_ID) as POGODBA_CEN, REZERV_DOLOCILA.GOST_ID,REZERV_DOLOCILA.AKONTACIJA, '#13+
              'REZERVACIJA.NAZIV_OSEBA as IME_GOSTA, REZERVACIJA.NAS_ULICA as NASLOV, REZERVACIJA.POSTA_ID||'' ''||REZERVACIJA.NAS_POSTA as KRAJ, '#13+
              'REZERVACIJA.EMAIL, REZERVACIJA.VABILO,DRZAVA.OZNAKA as DRZAVA, JEZIKOVNA_SKUPINA.NAZIV as JEZIKOVNA_SKUPINA, REZERVACIJA.TUJA_SIFRA '#13+
          'FROM REZERV_DOLOCILA left outer join (SELECT REZERVACIJA_ID, DOLOCILO_ID, MIN(POGODBA_ID) POGODBA_ID '+
                                                  'FROM REZERV_STORITVE WHERE VRSTA_STORITVE=3 GROUP BY REZERVACIJA_ID, DOLOCILO_ID) REZERV_STOR '+
                                                 ' on REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STOR.REZERVACIJA_ID '#13+
                                                 'AND REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STOR.DOLOCILO_ID '#13+
              ',REZERVACIJA left outer join DRZAVA on REZERVACIJA.DRZAVA_ID = DRZAVA.DRZAVA_ID '#13+
                          ' left outer join JEZIKOVNA_SKUPINA on REZERVACIJA.JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '#13+
              ',TIP_GOST '#13+
         'WHERE ( REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID )'#13+
           'AND ( REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID )'#13+
           'AND'#13
      else
        Stavek := Stavek +
              'REZERV_DOLOCILA.POGODBA_ID as POGODBA_CEN, REZERV_DOLOCILA.GOST_ID,REZERV_DOLOCILA.AKONTACIJA, '#13+
              'REZERVACIJA.NAZIV_OSEBA as IME_GOSTA, REZERVACIJA.NAS_ULICA as NASLOV, REZERVACIJA.POSTA_ID||'' ''||REZERVACIJA.NAS_POSTA as KRAJ, '#13+
              'REZERVACIJA.EMAIL, REZERVACIJA.VABILO,DRZAVA.OZNAKA as DRZAVA, JEZIKOVNA_SKUPINA.NAZIV as JEZIKOVNA_SKUPINA, REZERVACIJA.TUJA_SIFRA '#13+
          'FROM REZERV_DOLOCILA, '#13+
               'REZERVACIJA left outer join DRZAVA on REZERVACIJA.DRZAVA_ID = DRZAVA.DRZAVA_ID '#13+
                          ' left outer join JEZIKOVNA_SKUPINA on REZERVACIJA.JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '#13+
              ',TIP_GOST '#13+
         'WHERE ( REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID )'#13+
           'AND ( REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID )'#13+
           'AND'#13;


      sqlGlaveRezervacij.SQL.Text := KonvertSQL.Prevedi_SQL( Stavek + Pogoj+Sort);
      sqlGlaveRezervacij.Open;
    end;
  PoazurirajOpcijePrikaza;

  dmDolocila.tblDolocila.Filtered := not dlgKriterijRezervacije.Storno;

end;

procedure TfrmRezervacije.VnosRezervacij(Obrat:Integer;LahkoSpreminjaObrat,LahkoSpreminjaStatus:Boolean;Vrsta:Integer);
{ Obrat:   Defolt obrat
  LahkoSpreminjaObrat: False=> obrat je zafiksiran }
begin
   SpremembaStatusa := LahkoSpreminjaStatus;
   dmGlaveRezervacij.IzPogodbe := false;
   {dmGlaveRezervacij.IzNapotnice := False;}
   dlgKriterijRezervacije.Obrat := Obrat;
   if not Povprasaj(Vrsta) then Exit;
   ShowModal;
(*
  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      TekociObrat := Obrat;
    end;
  cbObrat.ItemIndex := Obrat-1;
  if LahkoSpreminjaObrat then
    begin
      cbObrat.Enabled := True;
      cbObrat.Style := csDropDownList;
    end
  else
    begin
      cbObrat.Enabled := False;
      cbObrat.Style := csSimple;
    end;
  PoazurirajGumbe;
  ShowModal;
*)
end;

procedure TfrmRezervacije.btnNoviClick(Sender: TObject);
begin
  if not btnNovi.Enabled then Exit;

  with dmGlaveRezervacij do begin
    if TekociStatus <> 'Z' then
      TekociStatus := '';
  end;

  Hide;
  if dlgRezervacije.Dodajanje then
    if not UporabiSQL then
      dmGlaveRezervacij.tblGlaveRezervacij.Refresh
    else
      dmGlaveRezervacij.RefreshSQL;
  Show;
//  PoazurirajGumbe;
end;

procedure TfrmRezervacije.btnNovoDolociloClick(Sender: TObject);
var
  ok : boolean;
begin
  if not btnNovoDolocilo.Enabled then Exit;

  Hide;
  if BlokadaHitraRez_prm then
    ok := dlgRezervacije.Dodajanje
  else
    ok := dlgDolocila.HitraRezervacija;

  if ok then
    if not UporabiSQL then
      dmGlaveRezervacij.tblGlaveRezervacij.Refresh
    else
      dmGlaveRezervacij.RefreshSQLDol;
  Show;
//  PoazurirajGumbe;
end;

procedure TfrmRezervacije.btnSpreminjanjeClick(Sender: TObject);
begin
  dmDolocila.OpombaJePolna := false;
  if not btnSpreminjanje.Enabled then Exit;

  if UporabiSQL and not dmGlaveRezervacij.SinhronizirajTabelo then Exit;

  Hide;
  if dlgRezervacije.Spreminjanje then
    if not UporabiSQL then
      dmGlaveRezervacij.tblGlaveRezervacij.Refresh
    else
      dmGlaveRezervacij.RefreshSQL;
  Show;
end;

procedure TfrmRezervacije.btnSpreminjanjeDolocilaClick(Sender: TObject);
begin
  dmDolocila.OpombaJePolna := false;
  if not btnSpreminjanjeDolocila.Enabled then Exit;
  if UporabiSQL and not dmDolocila.SinhronizirajTabelo then Exit;
  if dmDolocila.DolociloJeStornirano OR (not AppGlob.PrivilegijGlob_S_OK) OR (not dmGlaveRezervacij.Privilegij_LastnikRez) then
    dlgDolocila.Vpogled
  else begin
    Hide;
    dlgDolocila.Spreminjanje;
    Show;
  end;
  if not UporabiSQL then
    dmGlaveRezervacij.tblGlaveRezervacij.Refresh
  else
    dmGlaveRezervacij.RefreshSQLDol;
//  PoazurirajGumbe;
end;

procedure TfrmRezervacije.btnWordClick(Sender: TObject);
begin
  if not btnWord.Enabled then Exit;
  if UporabiSQL and not dmDolocila.SinhronizirajTabelo then Exit;
  Seznam := false;
  E_mail := false;

// Igor 02.10.2013 >>
  if Trim(dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString) = '' then begin
    if Prevedi_prm then
      SplosnaNapaka('Naziv gosta u rezervaciji nije upisan !')
    else
      SplosnaNapaka('Naziv gosta v rezervaciji ni podan !');
    Exit;
  end;

  if dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger = 0 then begin
    if Prevedi_prm then
      SplosnaNapaka('Država u rezervaciji nije upisana !')
    else
      SplosnaNapaka('Država v rezervaciji ni podana !');
    Exit;
  end;
// Igor 02.10.2013 <<

  with Sender as TBitBtn do
    popWord.Popup(frmRezervacije.Left+Panel4.Width+Left+3,frmRezervacije.Top+Top+Height+28);
end;

procedure TfrmRezervacije.btnMailClick(Sender: TObject);
begin
  if not btnMail.Enabled then Exit;
  if UporabiSQL and not dmDolocila.SinhronizirajTabelo then Exit;
  Seznam := false;
  E_mail := true;

// Igor 02.10.2013 >>
  if Trim(dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString) = '' then begin
    if Prevedi_prm then
      SplosnaNapaka('Naziv gosta u rezervaciji nije upisan !')
    else
      SplosnaNapaka('Naziv gosta v rezervaciji ni podan !');
    Exit;
  end;

  if dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger = 0 then begin
    if Prevedi_prm then
      SplosnaNapaka('Država u rezervaciji nije upisana !')
    else
      SplosnaNapaka('Država v rezervaciji ni podana !');
    Exit;
  end;
// Igor 02.10.2013 <<

  with Sender as TBitBtn do
    popWord.Popup(frmRezervacije.Left+Panel4.Width+Left+3,frmRezervacije.Top+Top+Height+28);
end;

procedure TfrmRezervacije.SpeedButton1Click(Sender: TObject);
begin
  if UporabiSQL and not dmDolocila.SinhronizirajTabelo then Exit;

  try
    if frmRoomingRez = nil then begin
      frmRoomingRez:=TfrmRoomingRez.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmRoomingRez');
      Prevedi_formo(14, frmRoomingRez);
    end;

    if dlgKriterijRezervacije.Vrsta=2 then
      frmRoomingRez.PostaviRooming(dmDolocila.tblDolocilaOBRAT_ID.AsInteger, dlgKriterijRezervacije.DatumOd, dlgKriterijRezervacije.DatumDo)
    else
      frmRoomingRez.PostaviRooming(dmDolocila.tblDolocilaOBRAT_ID.AsInteger, Date, Date+4);

  finally
    frmRoomingRez.Free;
    frmRoomingRez:=Nil;
  end;
end;

procedure TfrmRezervacije.btnBrisanjeClick(Sender: TObject);
var
  Tekst : string;

  function AkontacijaRezervacije(Rez : LongInt) : boolean;
  begin
    Result := false;
    try
      dmSQL.Query('select SUM(DEVIZNI_ZNESEK) ZN from RACUNI_PLACILA where REZERVACIJA_ID='+IntToStr(Rez), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ZN').AsFloat<>0) then
        Result := true;
    except
    end;
  end;


begin
  if not btnBrisanje.Enabled then Exit;
  if UporabiSQL and not dmGlaveRezervacij.SinhronizirajTabelo then Exit;

  if AkontacijaRezervacije(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger) then begin
    if Prevedi_prm then
      SplosnaNapaka('Rezervacija je potvrðena sa avansom. Storniranje nije dozvoljeno!')
    else
      SplosnaNapaka('Rezervacija je potrjena z avansom. Storniranje ni dovoljeno!');
    Exit;
  end;

  if Prevedi_prm then
    Tekst := 'Potvrdi brisanje èitave rezervacije'
  else
    Tekst := 'Brisanje celotne rezervacije ?';
  if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

    with dmGlaveRezervacij do begin
      if Prevedi_prm then
        Tekst := 'Potvrdi brisanje èitave rezervacije'
      else
        Tekst := 'Ali resnièno brišem celotno rezervacijo ?';
      SplosnoBrisanje(tblGlaveRezervacij,Tekst);
    end;
    if not UporabiSQL then
      dmGlaveRezervacij.tblGlaveRezervacij.Refresh
    else
      dmGlaveRezervacij.RefreshSQL;
  end;
//  PoazurirajGumbe;
end;

procedure TfrmRezervacije.btnStornoClick(Sender: TObject);
var
  Tekst : string;
  R_id_prehod : integer;
begin
  if not btnStorno.Enabled then Exit;
  if Prevedi_prm then
    Tekst := 'Storno odredbe rezervacije ?'
  else
    Tekst := 'Storniram izbrano doloèilo ?';
  if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) <> mrYes then Exit;
  if UporabiSQL and not dmDolocila.SinhronizirajTabelo then Exit;
  dmDolocila.StorniranjeDolocila(R_id_prehod);
  if not UporabiSQL then
    dmGlaveRezervacij.tblGlaveRezervacij.Refresh
  else
    dmGlaveRezervacij.RefreshSQLDol;
//  PoazurirajGumbe;

  if R_id_prehod<>0 then begin
    with dmGlaveRezervacij,dmDolocila do begin

      AktivnaRezerv := R_id_prehod;
      tblGlaveRezervacij.Close;
      tblGlaveRezervacij.Open;

      if tblGlaveRezervacijREZERVACIJA_ID.AsInteger=R_id_prehod then begin
        Hide;
        if dlgRezervacije.Spreminjanje then
          if not UporabiSQL then
            dmGlaveRezervacij.tblGlaveRezervacij.Refresh
          else
            dmGlaveRezervacij.RefreshSQL;
        Show;
      end;
    end;
  end;
end;

procedure TfrmRezervacije.PoazurirajGumbe;

  function PrivilegijOK : boolean;
  begin
    Result := not Prioriteta_prm;

    if (not Result) AND (AppGlob.Privilegiji <> '') then
      Result := (AppGlob.Privilegiji[1] = 'X');{ OR
                (AppGlob.Privilegiji[1] = 'L');}
  end;

  function Privilegij_S_OK : boolean;
  begin
    Result := not Prioriteta_prm;

    if (not Result) AND (AppGlob.Privilegiji <> '') then
      Result := (AppGlob.Privilegiji[1] <> 'S');
  end;

  function Privilegij_XX_OK : boolean;
  begin
    Result := not Prioriteta_prm;

    Result := false;

    if (not Result) AND (AppGlob.Privilegiji <> '') then
      Result := copy(AppGlob.Privilegiji,1,2) = 'XX';
  end;

begin
  if (dmGlaveRezervacij.JeNapotnica) AND (Recepcija_prm='DOBRANA') then begin
    btnNovi.Enabled := PrivilegijOK;
    btnNovoDolocilo.Enabled := PrivilegijOK;
    btnSpreminjanje.Enabled := PrivilegijOK;
    btnSpreminjanjeDolocila.Enabled := PrivilegijOK;
    btnBrisanje.Enabled := PrivilegijOK;
    btnStorno.Enabled := PrivilegijOK;
  end
  else begin
    btnNovi.Enabled := Privilegij_S_OK and AppGlob.PrivilegijGlob_S_krka_OK;
    btnNovoDolocilo.Enabled := Privilegij_S_OK and AppGlob.PrivilegijGlob_S_krka_OK;
    btnSpreminjanje.Enabled := Privilegij_S_OK;// and (AppGlob.PrivilegijGlob_S_OK OR (Recepcija_prm='KRKA_ZDR'));
    btnSpreminjanjeDolocila.Enabled := Privilegij_S_OK and AppGlob.PrivilegijGlob_S_OK;
    btnBrisanje.Enabled := Privilegij_XX_OK;
    btnStorno.Enabled := PrivilegijOK and AppGlob.PrivilegijGlob_S_OK;
    SpeedButton1.Enabled := AppGlob.PrivilegijGlob_S_OK {AND dmGlaveRezervacij.Privilegij_LastnikRez};

    if btnSpreminjanje.Enabled then begin
      with dmGlaveRezervacij do
        btnSpreminjanje.Enabled := not (sqlGlaveRezervacij.EOF and sqlGlaveRezervacij.BOF);//  (tblGlaveRezervacij.EOF or tblGlaveRezervacij.EOF);
      btnBrisanje.Enabled := btnSpreminjanje.Enabled AND Privilegij_XX_OK;
      btnWord.Enabled := btnSpreminjanje.Enabled;
      btnMail.Enabled := btnSpreminjanje.Enabled;
      btnSpreminjanjeDolocila.Enabled := btnSpreminjanje.Enabled;
      btnStorno.Enabled := btnSpreminjanje.Enabled and
                           (not dmGlaveRezervacij.DolociloJeStorniranoSQL) and PrivilegijOK and AppGlob.PrivilegijGlob_S_OK AND dmGlaveRezervacij.Privilegij_LastnikRezSQL;
    end;
  end;
  SpeedButton5.Enabled := dmGlaveRezervacij.sqlGlaveRezervacijJeCRM.AsInteger=1;
end;

procedure TfrmRezervacije.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
//  if (ActiveControl<>fldSearch) and (ActiveControl<>grdStoritve) then Exit;
  case Key of
  VK_ESCAPE:
    begin
      Close;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnNoviClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjeClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      if btnSpreminjanje.Enabled then
        btnSpreminjanjeClick(Sender)
      else
        btnNoviClick(Sender);
      Key := 0;
    end;
  VK_F7 : btnStevilkaClick(Sender);
  VK_F8 : btnNazivClick(Sender);
  VK_F9 : btnF9Click(Sender);
  VK_F10 : btnF10Click(Sender);
  VK_F11 : btnF11Click(Sender);

  83 {S} : if ssAlt in Shift then
             btnWordSeznamClick(Sender);
  87 {W} : if ssAlt in Shift then begin
             ActiveControl:=btnWord;
             btnWordClick(btnWord);
           end;
  end;
end;

procedure TfrmRezervacije.FormKeyPress(Sender: TObject; var Key: Char);
begin
  {Exit;}
  if ActiveControl<>grid then Exit;
  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then
    begin
      fldSearch.Text := fldSearch.Text+Key;
      fldSearch.SelStart := Length(fldSearch.Text)+1;
      if not dmGlaveRezervacij.SearchSQL(fldSearch.Text,FSort) then
        fldSearch.Text := '';
      Key := #0;
    end
  else if Key = #8 then { del }
    begin
      if fldSearch.Text<>'' then
        begin
          {fldSearch.Text := Copy(fldSearch.Text,1,Length(fldSearch.Text)-1);
          if not dmGlaveRezervacij.SearchSQL(fldSearch.Text,FSort) then}
            fldSearch.Text := '';
          Key := #0;
        end;
    end;
end;

procedure TfrmRezervacije.FormShow(Sender: TObject);
begin
  fldSearch.Text := '';
  ActiveControl := grid;
  dmGlaveRezervacij.dsGlaveRezervacijSQL.OnDataChange := dsDataChange;
  PoazurirajOpcijePrikaza;
  PoazurirajGumbe;
  FSort := -1;
  btnIzbiraKljucaClick(Self);
end;

procedure TfrmRezervacije.PoazurirajOpcijePrikaza;
var
  I : Integer;

  procedure PostaviVidnostObrata;
  var
    I,K,L,M : integer;
  begin
    K := 3;
    L := 0;
    for I:=0 to grid.Columns.Count-1 do
      if grid.Columns.Items[I].FieldName = 'Obrat' then
        K := I
      else if grid.Columns.Items[I].FieldName = 'CRMstatus' then
        L := I
      else if grid.Columns.Items[I].FieldName = 'TUJA_SIFRA' then
        M := I;


    grid.Columns.Items[K].Visible := dlgKriterijRezervacije.VsiObrati;

    if (not SAVA_Tocka_prm) AND (Recepcija_prm <> 'DELFIN') then
      grid.Columns.Items[L].Visible := false;

    if (not ShowTujaSifraRez_prm) AND (Recepcija_prm <> 'DELFIN') then
      grid.Columns.Items[M].Visible := false;

  end;


begin
  with dmGlaveRezervacij do
    begin
      cbUpostevajOpcijo.Checked := UpostevajOpcijo;
      cbVsi.Checked := Vsi;
      edDatumOd.Text := FormatDateTime('dd.mm.yyyy',DatumOd);
      edDatumDo.Text := FormatDateTime('dd.mm.yyyy',DatumDo);
      ZascitiDatume;

      PostaviVidnostObrata;

      with cbStatus do
        begin
          if TekociStatus='' then
            I := Items.Count
          else
            I := Pos(TekociStatus,CrkeStatusa);
          if I=0 then I := 1;
          ItemIndex := I-1;
        end;

      if dmGlaveRezervacij.JeNapotnica then begin
        Label13.Caption := PrevedenTekst('Kriterij pregleda napotnic');
        Label12.Caption := PrevedenTekst('- Po datumu prejema');
        Label4.Caption :=  PrevedenTekst('- Po datumu izdaje');
        btnWordSeznam.Visible := true;
        {grid.Columns[2].Width := 0;}
        grid.Columns[3].Width := 40;
        grid.Columns[3].FieldName := 'NAS_ZNAK';
        grid.Columns[3].Title.Caption := 'Št.nap.';
        {grid.Columns[2].FieldName := 'Stat_Rez';}
      end
      else begin
        Label13.Caption := PrevedenTekst('Kriterij pregleda rezervacij');
        Label12.Caption := PrevedenTekst('- Po datumu opcije');
        Label4.Caption :=  PrevedenTekst('- Po datumu vpisa');
        btnWordSeznam.Visible := Recepcija_prm='DELFIN';
        grid.Columns[3].Width := 40;
        grid.Columns[3].FieldName := 'Stat_Rez';
        grid.Columns[3].Title.Caption := PrevedenTekst('Status');
      end;
    end;
end;

procedure TfrmRezervacije.ZascitiDatume;
begin
  with dmGlaveRezervacij do
    begin
      edDatumOd.Enabled := UpostevajOpcijo;
      edDatumDo.Enabled := UpostevajOpcijo;
      if not UpostevajOpcijo then
        begin
          if ActiveControl = edDatumOd then
            ActiveControl := grid
          else if ActiveControl = edDatumDo then
            ActiveControl := grid;
        end;
    end;
end;

procedure TfrmRezervacije.gridDblClick(Sender: TObject);
begin

  with dmGlaveRezervacij do
    if sqlGlaveRezervacij.EOF and sqlGlaveRezervacij.BOF then
      btnNoviClick(Sender)
    else
      btnSpreminjanjeClick(Sender);
end;

procedure TfrmRezervacije.dsDataChange(Sender: TObject; Field: TField);
begin
  PoazurirajGumbe;
end;

procedure TfrmRezervacije.btnIzbiraKljucaClick(Sender: TObject);
begin
  Inc(FSort);
  if FSort=3 then
    FSort := 0;
  dmGlaveRezervacij.TekociSort := FSort;
  fldSearch.Clear;
 { case FSort of
  0 : lblSort.Caption := 'Rezervacija';
  1 : lblSort.Caption := 'Gost';
  2 : lblSort.Caption := 'Datum';
  end; }
end;

procedure TfrmRezervacije.cbUpostevajOpcijoClick(Sender: TObject);
begin
  Exit;
  with dmGlaveRezervacij,cbUpostevajOpcijo do
    UpostevajOpcijo := Checked;
  ZascitiDatume;
  fldSearch.Clear;
end;

procedure TfrmRezervacije.cbStatusChange(Sender: TObject);
begin
  Exit;
  with dmGlaveRezervacij,cbStatus do
    if ItemIndex=Items.Count-1 then { vsi }
      TekociStatus := ''
    else
      TekociStatus := CrkeStatusa[ItemIndex+1];
  fldSearch.Clear;
end;

function VDatum(const Niz:string):TDateTime;
begin
  if Trim(Niz)='' then
    Result := 0
  else
  try
    Result := StrToDate(Niz);
  except
    Result := 0;
  end;
end;

procedure TfrmRezervacije.edDatumOdExit(Sender: TObject);
begin
  with dmGlaveRezervacij do
    DatumOd := VDatum(edDatumOd.Text);
  fldSearch.Clear;
end;

procedure TfrmRezervacije.edDatumDoExit(Sender: TObject);
begin
  with dmGlaveRezervacij do
    DatumOd := VDatum(edDatumOd.Text);
  fldSearch.Clear;
end;

procedure TfrmRezervacije.miObvestiloClick(Sender: TObject);
var
  Tekst : string;
begin
  if Seznam then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi prenos svih podataka iz liste u Word!'
    else
      Tekst := 'Potrdi izpis vseh podatkov iz seznama v Word!';
    if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmDolocila.IzpisVWord(1,0, true,E_mail);
  end
  else
    dmDolocila.IzpisVWord(1,0, false,E_mail);
end;

procedure TfrmRezervacije.Obvestilorezervacija1Click(Sender: TObject);
var
  Tekst : string;
begin
  if Seznam then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi prenos svih podataka iz liste u Word!'
    else
      Tekst := 'Potrdi izpis vseh podatkov iz seznama v Word!';
    if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmDolocila.IzpisVWord(1,0, true,E_mail);
  end
  else
    dmDolocila.IzpisVWord(1,0, false,E_mail);
end;

procedure TfrmRezervacije.Obvestilodoloilo1Click(Sender: TObject);
var
  Tekst : string;
begin
  if Seznam then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi prenos svih podataka iz liste u Word!'
    else
      Tekst := 'Potrdi izpis vseh podatkov iz seznama v Word!';
    if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmDolocila.IzpisVWord(1,1, true,E_mail);
  end
  else
    if dmDolocila.tblDolocilaSTATUS.AsString <> 'S' then
      dmDolocila.IzpisVWord(1,1, false,E_mail);
end;

procedure TfrmRezervacije.Obvestilooplailu1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(6,0, false,true);
end;

procedure TfrmRezervacije.Obvestilovsadoloila1Click(Sender: TObject);
var
  Tekst : string;
begin
  if Seznam then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi prenos svih podataka iz liste u Word!'
    else
      Tekst := 'Potrdi izpis vseh podatkov iz seznama v Word!';
    if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmDolocila.IzpisVWord(1,2, true,E_mail);
  end
  else
    dmDolocila.IzpisVWord(1,2, false,E_mail);
end;

procedure TfrmRezervacije.Ponudba1Click(Sender: TObject);
var
  Tekst : string;
begin
  if Seznam then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi prenos svih podataka iz liste u Word!'
    else
      Tekst := 'Potrdi izpis vseh podatkov iz seznama v Word!';
    if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmDolocila.IzpisVWord(4,0, true,E_mail);
  end
  else
    dmDolocila.IzpisVWord(4,0, false,E_mail);
end;

// Igor 20.09.2013 >>
procedure TfrmRezervacije.Storno1Click(Sender: TObject);
var
  Tekst : string;
begin
  if Seznam then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi prenos svih podataka iz liste u Word!'
    else
      Tekst := 'Potrdi izpis vseh podatkov iz seznama v Word!';
    if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmDolocila.IzpisVWord(5,0, true,E_mail);
  end
  else
    dmDolocila.IzpisVWord(5,0, false,E_mail);
end;
// Igor 20.09.2013 <<

procedure TfrmRezervacije.miOpozoriloClick(Sender: TObject);
var
  Tekst : string;
begin
  if Seznam then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi prenos svih podataka iz liste u Word!'
    else
      Tekst := 'Potrdi izpis vseh podatkov iz seznama v Word!';
    if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmDolocila.IzpisVWord(2,0, true,E_mail);
  end
  else
    dmDolocila.IzpisVWord(2,0, false,E_mail);
end;

procedure TfrmRezervacije.Potrdilo1Click(Sender: TObject);
var
  Tekst : string;
begin
  if Seznam then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi prenos svih podataka iz liste u Word!'
    else
      Tekst := 'Potrdi izpis vseh podatkov iz seznama v Word!';
    if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmDolocila.IzpisVWord(3,0, true,E_mail);
  end
  else
    dmDolocila.IzpisVWord(3,0, false,E_mail);
end;

procedure TfrmRezervacije.btnWordSeznamClick(Sender: TObject);
var
  Tekst : string;
begin
  if btnWordSeznam.Visible then begin

    if (Recepcija_prm='DELFIN') then begin
      Seznam := true;
      with Sender as TSpeedButton do
        popWord.Popup(frmRezervacije.Left+Panel4.Width+Left+3,frmRezervacije.Top+Top+Height+28);
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Potvrdi prenos svih podataka iz liste u Word!'
      else
        Tekst := 'Potrdi izpis vseh podatkov iz seznama v Word!';
      if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        dmDolocila.IzpisVWord(1,0, true,E_mail);
    end;
  end;
end;

procedure TfrmRezervacije.Polonica1Click(Sender: TObject);
var
  Tekst : string;
begin
  if Seznam then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi prenos svih podataka iz liste!'
    else
      Tekst := 'Potrdi izpis vseh podatkov iz seznama!';
    if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmDolocila.IzpisPoloznice(1, true);
  end
  else
    dmDolocila.IzpisPoloznice(1, false);
end;

procedure TfrmRezervacije.Polonicaakajoi1Click(Sender: TObject);
var
  Tekst : string;
begin
  if Seznam then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi prenos svih podataka iz liste!'
    else
      Tekst := 'Potrdi izpis vseh podatkov iz seznama!';
    if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmDolocila.IzpisPoloznice(2, true);
  end
  else
    dmDolocila.IzpisPoloznice(2, false);
end;

procedure TfrmRezervacije.cbVsiClick(Sender: TObject);
begin
  Exit;
  with dmGlaveRezervacij,cbVsi do
    Vsi := Checked;
  fldSearch.Clear;
end;

procedure TfrmRezervacije.btnStevilkaClick(Sender: TObject);
begin
  Povprasaj(1);
end;

procedure TfrmRezervacije.btnNazivClick(Sender: TObject);
begin
  Povprasaj(0);
end;

procedure TfrmRezervacije.btnF9Click(Sender: TObject);
begin
  Povprasaj(2);
end;

procedure TfrmRezervacije.btnF10Click(Sender: TObject);
begin
  Povprasaj(3);
end;

procedure TfrmRezervacije.btnF11Click(Sender: TObject);
begin
  Povprasaj(4);
end;

procedure TfrmRezervacije.btnF12Click(Sender: TObject);
begin
  Povprasaj(5);
end;

procedure TfrmRezervacije.btnTiskajClick(Sender: TObject);
begin
  try
    if frmIzpisRezervacij = nil then begin
      frmIzpisRezervacij:=TfrmIzpisRezervacij.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIzpisRezervacij');
      Prevedi_formo(14, frmIzpisRezervacij);
    end;

    TiskajRezervacije(0);
  finally
    frmIzpisRezervacij.Free;
    frmIzpisRezervacij:=Nil;
  end;
end;

procedure TfrmRezervacije.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  dmGlaveRezervacij.sqlGlaveRezervacij.Close;
end;


procedure TfrmRezervacije.BitBtn2Click(Sender: TObject);
var
  ImeDat, Tekst : string;
begin
  dmGlaveRezervacij.RacunajPromet := true;
  try
    if Prevedi_prm then
      Tekst := 'Radnja je završena!'
    else
      Tekst := 'Postopek je zakljuèen!';

    if IzbiraPoti_prm then begin
      if dmGlaveRezervacij.PodajImeExcel(PotGosti_prm, 'SEZNAM_REZERVACIJ', ImeDat) then begin
        SaveToAscii(dmGlaveRezervacij.sqlGlaveRezervacij,ImeDat,true,true);
        MessageDlg(PrevedenTekst(Tekst),mtWarning,[mbOk],0);
      end;
    end
    else begin
      SaveToAscii(dmGlaveRezervacij.sqlGlaveRezervacij,PotGosti_prm+'SEZNAM_REZERVACIJ.CSV',true,true);
      MessageDlg(PrevedenTekst(Tekst),mtWarning,[mbOk],0);
    end;

  except
  end;
  dmGlaveRezervacij.RacunajPromet := false;
end;

procedure TfrmRezervacije.SpeedButton5Click(Sender: TObject);
begin
  if SAVA_Tocka_prm AND (dmGlaveRezervacij.sqlGlaveRezervacijJeCRM.AsInteger=1) then
    try
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(dmGlaveRezervacij.sqlGlaveRezervacijGOST_ID.AsFloat, 1);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;
end;

procedure TfrmRezervacije.gridDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if SAVA_Tocka_prm AND (dmGlaveRezervacij.sqlGlaveRezervacijJeCRM.AsInteger=1) then begin
    with Sender as TDBGrid do begin
   //   Canvas.Brush.Color:= clRed;
      Canvas.Font.Color:= clGreen;
  //    Canvas.Font.Color:= clBlue;
      Canvas.Font.Style := [fsBold];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;
  end
  else if (Recepcija_prm='HIT') and (dmGlaveRezervacij.sqlGlaveRezervacijOSEBA_ID_R.AsInteger = 9998) and
          (dmGlaveRezervacij.sqlGlaveRezervacijOPOMBA.AsString<>'') and (dmGlaveRezervacij.sqlGlaveRezervacijAKONTACIJA.AsInteger<>1) then begin
    with Sender as TDBGrid do begin
   //   Canvas.Brush.Color:= clRed;
      Canvas.Font.Color:= clGreen;
  //    Canvas.Font.Color:= clBlue;
      Canvas.Font.Style := [fsBold];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;
  end
  else if dmGlaveRezervacij.sqlGlaveRezervacijSTATUS.AsString='S' then begin
    with Sender as TDBGrid do begin
      Canvas.Font.Color:= clSilver;
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;
  end
  else if (dmGlaveRezervacij.sqlGlaveRezervacijSTATUS_R.AsString='W') OR
          (dmGlaveRezervacij.sqlGlaveRezervacijSTATUS_R.AsString='X') then begin
    with Sender as TDBGrid do begin
      Canvas.Font.Color:= clSilver;
      Canvas.Font.Style := [fsBold];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;
  end;
end;

end.
