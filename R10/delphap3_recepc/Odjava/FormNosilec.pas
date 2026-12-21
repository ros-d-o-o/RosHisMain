unit FormNosilec;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls, wwdbdatetimepicker,
  wwdblook;

type
  TfrmNosilec = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    edtImeGosta_1: TEdit;
    edtImeGosta_2: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    edtPlacnik_1: TEdit;
    edtPlacnik_2: TEdit;
    edtPlacnik_4: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    edtPlacnik_3: TEdit;
    rgD_P: TRadioGroup;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    DBEdit1: TDBEdit;
    btnVpisi: TSpeedButton;
    Panel1: TPanel;
    Label11: TLabel;
    Label12: TLabel;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    btnCitaj: TSpeedButton;
    pnlNosilec: TPanel;
    Label38: TLabel;
    edProdajnik: TDBEdit;
    edNazivProdajnik: TEdit;
    Label59: TLabel;
    wwDBLookupCombo3: TwwDBLookupCombo;
    pnlLyoness: TPanel;
    Label13: TLabel;
    edLyoness: TDBEdit;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edtImeGosta_1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtImeGosta_1Exit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtPlacnik_4Exit(Sender: TObject);
    procedure edtPlacnik_4Enter(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnVpisiClick(Sender: TObject);
    procedure btnCitajClick(Sender: TObject);
    procedure edProdajnikExit(Sender: TObject);
    procedure edProdajnikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edLyonessExit(Sender: TObject);
    procedure wwDBLookupCombo3Exit(Sender: TObject);
    procedure edtPlacnik_1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    DS_old : string;
    LyonessOld : string;
    procedure ObdelajGosta;
    procedure VpisiGostPodjetje;
    procedure CitajGostPodjetje;
    procedure ObdelajPartnerja;
    procedure Zapisi_davcni_zavezanec;
  public
    { Public declarations }
    procedure DolociNazivNosilca;
    procedure DolociLyoness;
    procedure PodajNazivNosilca;
    procedure PostaviImeGosta_12_Partner(Partner_id : LongInt);
    procedure ObnoviGosta;
    procedure ObnoviPartnerja;
  end;

var
  frmNosilec: TfrmNosilec;

implementation

uses DataOdjava, DataGosti, DialogGosti, Global_params, DataPartner,
  StrFunc, DialogGostiHitro, DataSQL, AppGlob, UnitListeREC, OdjavaGlob,
  DataKronologija, UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmNosilec.Zapisi_davcni_zavezanec;
begin
  with dmOdjava do begin
    if tblRacuni['DAVCNAST'] = '*' then
      Exit;


    try
      dmSql.Query('select * from DAVCNI_ZAVEZANEC '+
                  ' where DAVCNAST = '+#39+tblRacuni['DAVCNAST']+#39,'DBRECEPC');

      if (not dmSQL.Prazno) then begin

        dmSQL.Exec('update DAVCNI_ZAVEZANEC set NAZIV_PARTNER=' +#39+tblRacuni['NAZIV_PARTNER']+#39 +
                                             ', NASLOV_PARTNER=' +#39+tblRacuni['NASLOV_PARTNER']+#39 +
                                             ', KRAJ_PARTNER=' +#39+tblRacuni['KRAJ_PARTNER']+#39 +
                  ' where DAVCNAST = '+#39+tblRacuni['DAVCNAST']+#39,'DBRECEPC');

      end
      else begin

        dmSQL.Exec('INSERT INTO DAVCNI_ZAVEZANEC '+
                   '( DAVCNAST, NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER) '+
                   'VALUES ('+#39+tblRacuni['DAVCNAST']+#39+','+
                              #39+tblRacuni['NAZIV_PARTNER']+#39+','+
                              #39+tblRacuni['NASLOV_PARTNER']+#39+','+
                              #39+tblRacuni['KRAJ_PARTNER']+#39+
                              ')', 'DBRECEPC');

      end;
    except
    end;
  end;
end;

procedure TfrmNosilec.DolociNazivNosilca;
begin
  with dmOdjava do begin
    LyonessOld := dmOdjava.tblRacuniLYONESS_ID.AsString;
    edtImeGosta_1.Text := ImeGosta_1;
    edtImeGosta_2.Text := ImeGosta_2;

    edtImeGosta_1.ReadOnly := dmOdjava.tblRacuniFISKALIZACIJA.AsInteger=1;
    edtImeGosta_2.ReadOnly := dmOdjava.tblRacuniFISKALIZACIJA.AsInteger=1;


    if NosilecKreditor_prm AND (tblRacuniPARTNER_ID.AsInteger<>0) then
      PostaviImeGosta_12_Partner(tblRacuniPARTNER_ID.AsInteger);

    if ReadOnly AND (not StornoPlacila) then begin
      edtPlacnik_1.ReadOnly := true;
      edtPlacnik_2.ReadOnly := true;
      edtPlacnik_3.ReadOnly := true;
      edtPlacnik_4.ReadOnly := true;
    end
    else begin
      edtPlacnik_1.ReadOnly := true;
      edtPlacnik_2.ReadOnly := true;
      edtPlacnik_3.ReadOnly := true;
      edtPlacnik_4.ReadOnly := dmOdjava.tblRacuniFISKALIZACIJA.AsInteger=1;
    end;

    if (Recepcija_prm <> 'TERME_MB') AND (not DobavnicaJeFakt_prm) then
      ActiveControl := edtImeGosta_1
    else
      ActiveControl := edtPlacnik_4;


    if ShowModal = mrOK then begin
      ImeGosta_1 := edtImeGosta_1.Text;
      ImeGosta_2 := edtImeGosta_2.Text;
    end
    else begin
      if Lyoness_prm AND (dmOdjava.tblRacuniLYONESS_ID.AsString <> LyonessOld) then
        dmOdjava.tblRacuniLYONESS_ID.AsString := LyonessOld;
    end;
  end;
end;

// Igor 27.09.2013 >>
procedure TfrmNosilec.DolociLyoness;
begin
  with dmOdjava do begin
    LyonessOld := dmOdjava.tblRacuniLYONESS_ID.AsString;
    edtImeGosta_1.Text := ImeGosta_1;
    edtImeGosta_2.Text := ImeGosta_2;

    if NosilecKreditor_prm AND (tblRacuniPARTNER_ID.AsInteger<>0) then
      PostaviImeGosta_12_Partner(tblRacuniPARTNER_ID.AsInteger);

    if ReadOnly AND (not StornoPlacila) then begin
      edtPlacnik_1.ReadOnly := true;
      edtPlacnik_2.ReadOnly := true;
      edtPlacnik_3.ReadOnly := true;
      edtPlacnik_4.ReadOnly := true;
    end
    else begin
      edtPlacnik_1.ReadOnly := true;
      edtPlacnik_2.ReadOnly := true;
      edtPlacnik_3.ReadOnly := true;
      edtPlacnik_4.ReadOnly := dmOdjava.tblRacuniFISKALIZACIJA.AsInteger=1;
    end;

    ActiveControl := edLyoness;

    if ShowModal = mrOK then begin
      ImeGosta_1 := edtImeGosta_1.Text;
      ImeGosta_2 := edtImeGosta_2.Text;
    end
    else begin
      if Lyoness_prm then
        dmOdjava.tblRacuniLYONESS_ID.AsString := LyonessOld;
    end;
  end;
end;
// Igor 27.09.2013 <<

procedure TfrmNosilec.PodajNazivNosilca;
begin
  with dmOdjava do begin
    edtImeGosta_1.Text := ImeGosta_1;
    edtImeGosta_2.Text := ImeGosta_2;

    if NosilecKreditor_prm AND (tblRacuniPARTNER_ID.AsInteger<>0) then begin
      PostaviImeGosta_12_Partner(tblRacuniPARTNER_ID.AsInteger);

      tblRacuni['NAZIV_PARTNER'] := edtPlacnik_1.Text;
      tblRacuni['NASLOV_PARTNER'] := edtPlacnik_2.Text;
      tblRacuni['KRAJ_PARTNER'] := edtPlacnik_3.Text;
      if Trim(edtPlacnik_4.Text) <> '' then
        tblRacuni['DAVCNAST'] := edtPlacnik_4.Text
      else
        tblRacuni['DAVCNAST'] := Null;
    end;

    tblRacuni['NAZIV_GOST'] := edtImeGosta_1.Text;
  end;
end;

procedure TfrmNosilec.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmNosilec.ObdelajGosta;
var
  st_gosta : double;
  drzava:integer;
  naziv,naslov,kraj,rojen,opomba,spol, Tekst:string;
  jezik,valuta:integer;
begin
  with dmOdjava do begin
    if {(Hotelski_prosti = 2) AND} (not ReadOnly) then begin

      if true {(Recepcija_prm = 'HIT') OR (Recepcija_prm = 'CATEZ') OR (Recepcija_prm='LARIX') OR (Recepcija_prm='PALACE') OR (Recepcija_prm = 'BLED_GHT') OR (Recepcija_prm = 'TERME_MB')} then begin
        if ListaVsehGostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin
          if Hotelski_prosti = 2 then begin
            tblRacuni['GOST_ID'] := st_gosta;
            ImeGosta_1 := tblRacuniImeGosta.Value;
          end
          else
            ImeGosta_1 := naziv;
          edtImeGosta_1.Text := ImeGosta_1;

          dmKronologija.gdpr_gost(TekocaOseba, st_gosta, 1, 'HIS', c_gdrp_gost_vpogled);
        end;
      end

      else begin
      {  IAN_FD_FIX
        wstblGosti.Refresh;
        ListaGostov.LookupTable := wstblGosti;
        ListaGostov.UserButton1Caption := '&Novi gost';
        ListaGostov.UserButton2Caption := '&Podatki o gostu';

        if ListaGostov.Execute AND (wstblGostiGOST_ID.Value <> 0) then begin
          if Hotelski_prosti = 2 then begin
            tblRacuni['GOST_ID'] := wstblGostiGOST_ID.Value;
            ImeGosta_1 := tblRacuniImeGosta.Value;
          end
          else
            ImeGosta_1 := wstblGostiNAZIV.AsString;

          edtImeGosta_1.Text := ImeGosta_1;
          if Recepcija_prm='GOLF' then begin
            ImeGosta_2 := NazivDrzave(wstblGostiDRZAVA_ID.AsInteger,jezik,valuta);
            edtImeGosta_2.Text := ImeGosta_2;
          end;
        end;

        ListaGostov.UserButton1Caption := '';
        ListaGostov.UserButton2Caption := '';
        }
      end;

    end;

    CitajGostPodjetje;

  end;
end;

procedure TfrmNosilec.VpisiGostPodjetje;
var
  Tekst : string;
begin
  if (btnVpisi.Visible) AND (dmOdjava.tblRacuniGOST_ID.Value <> 0) AND ((not ReadOnly) OR StornoPlacila) then begin
    if Prevedi_prm then
      Tekst := 'Potvrdite prijenos podataka poduzeæa izmeðu podatke o gostima!'
    else
      Tekst := 'Potrdi prenos podatkov o podjetju med gostove podatke!';

    if SporociloPotrdi(Tekst) then begin
      try
        dmSQL.Exec('update GOST set PODJETJE = '+#39+ edtPlacnik_1.Text +#39+
                                 ', NASLOV_PODJETJE = '+#39+ edtPlacnik_2.Text +#39+
                                 ', KRAJ_PODJETJE = '+#39+ edtPlacnik_3.Text +#39+
                                 ', DAVCNAST_PODJETJE = '+#39+ edtPlacnik_4.Text +#39+
                   ' where GOST_ID='+FloatToStr(dmOdjava.tblRacuniGOST_ID.Value), 'dbRecepc');
      except
      end;
      btnCitaj.Visible := true;
    end;
  end;
end;

procedure TfrmNosilec.CitajGostPodjetje;
var
  Tekst : string;
begin
  with dmOdjava do begin
    if (tblRacuniGOST_ID.Value <> 0) AND ((not ReadOnly) OR StornoPlacila) AND (Recepcija_prm<>'GOLF') then begin
      dmSQL.Query('select PODJETJE, NASLOV_PODJETJE, KRAJ_PODJETJE, DAVCNAST_PODJETJE from GOST '+
                  'where GOST_ID='+FloatToStr(tblRacuniGOST_ID.Value), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PODJETJE').AsString <> '') AND
                                (dmSQL.SQL.FieldByName('DAVCNAST_PODJETJE').AsString <> '') then begin

        if Prevedi_prm then
          Tekst := 'Potvrdite prijenos informacije o poduzeèu!'
        else
          Tekst := 'Potrdi prenos podatkov o podjetju!';

        if SporociloPotrdi(Tekst) then begin


          edtPlacnik_1.Text := dmSQL.SQL.FieldByName('PODJETJE').AsString;

          edtPlacnik_2.Text := Trim(dmSQL.SQL.FieldByName('NASLOV_PODJETJE').AsString);

          edtPlacnik_3.Text := Trim(dmSQL.SQL.FieldByName('KRAJ_PODJETJE').AsString);
          edtPlacnik_4.Text := {'Davèna številka: ' + }dmSQL.SQL.FieldByName('DAVCNAST_PODJETJE').AsString;
        end;
      end;
    end;
  end;
end;

procedure TfrmNosilec.PostaviImeGosta_12_Partner(Partner_id : LongInt);
var
  Memo : string;
  MemoList : TStringList;
begin
  with dmOdjava,dmPartner do begin

    dmSQL.Query('select * from PARTNER where PARTNER_ID='+IntToStr(Partner_id), 'dbRecepc');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger<>0) then begin
      MemoList := TStringList.Create;
      MemoList.Text := dmSQL.SQL.FieldByName('NAZIVMEMO').AsString;
      Memo := Trim(copy(ListToStr(MemoList,' '),1,80));
      MemoList.Free;

      if (Recepcija_prm <> 'TERME_MB') AND (not RacunDZ_prm) AND (not DobavnicaJeFakt_prm) then begin
        if Memo<>'' then
          ImeGosta_1 := Memo
        else
          ImeGosta_1 := dmSQL.SQL.FieldByName('NAZIV').AsString;
        edtImeGosta_1.Text := ImeGosta_1;

        ImeGosta_2 := Trim(dmSQL.SQL.FieldByName('NAS_ULICA').AsString) + ', ' +
                      Trim(dmSQL.SQL.FieldByName('NAZIVPOSTA').AsString) + ', ' +
//                      'IDŠT ' + IntToStr(dmSQL.SQL.FieldByName('DAVCNASTEVILKA').AsInteger);
                      IdSt_str + dmSQL.SQL.FieldByName('DAVCNAST').AsString;
        edtImeGosta_2.Text := ImeGosta_2;

        if (not ReadOnly) {OR StornoPlacila} then
          tblRacuni['PARTNER_ID'] := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        {ImeGosta_2 := wstblPartner['NAZIV'] + ', ' +
                      wstblPartner['NAS_ULICA'] + ', ' +
                      'dš: ' + IntToStr(wstblPartner['DAVCNASTEVILKA']);
        edtImeGosta_2.Text := ImeGosta_2;}
      end
      else begin
        if Memo<>'' then
          edtPlacnik_1.Text := Memo
        else
          edtPlacnik_1.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;

        edtPlacnik_2.Text := Trim(dmSQL.SQL.FieldByName('NAS_ULICA').AsString);

        edtPlacnik_3.Text := Trim(dmSQL.SQL.FieldByName('POSTA_ID').AsString)+'  '+
                             Trim(dmSQL.SQL.FieldByName('NAZIVPOSTA').AsString);
//        edtPlacnik_4.Text := {'Davèna številka: ' + }IntToStr(dmSQL.SQL.FieldByName('DAVCNASTEVILKA').AsInteger);
        if dmSQL.SQL.FieldByName('DAVCNAST').AsString <> '' then
          edtPlacnik_4.Text := {'Davèna številka: ' + }dmSQL.SQL.FieldByName('DAVCNAST').AsString
        else
          edtPlacnik_4.Text := '*';

        DS_old := edtPlacnik_4.Text;

        edtPlacnik_1.ReadOnly := true;
        edtPlacnik_2.ReadOnly := true;
        edtPlacnik_3.ReadOnly := true;

        if (not ReadOnly) {OR StornoPlacila} then
          tblRacuni['PARTNER_ID'] := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
      end;
    end
    else begin
      if (not ReadOnly) OR StornoPlacila then begin
        if tblRacuniPARTNER_ID.AsInteger <> 0 then begin
          edtPlacnik_1.Text := '';
          edtPlacnik_2.Text := '';
          edtPlacnik_3.Text := '';
        end;

        tblRacuni['PARTNER_ID'] := 0;
        edtPlacnik_1.ReadOnly := Trim(edtPlacnik_4.Text) = '';
        edtPlacnik_2.ReadOnly := Trim(edtPlacnik_4.Text) = '';
        edtPlacnik_3.ReadOnly := Trim(edtPlacnik_4.Text) = '';
        edtPlacnik_4.ReadOnly := dmOdjava.tblRacuniFISKALIZACIJA.AsInteger=1;

//        btnVpisi.Visible := false;
        btnVpisi.Visible := Trim(edtPlacnik_4.Text) <> '';
      end
      else begin
        edtPlacnik_1.Text := tblRacuniNAZIV_PARTNER.AsString;
        edtPlacnik_2.Text := tblRacuniNASLOV_PARTNER.AsString;
        edtPlacnik_3.Text := tblRacuniKRAJ_PARTNER.AsString;
        edtPlacnik_4.Text := tblRacuniDAVCNAST.AsString;
      end;
    end;
  end;
end;

procedure TfrmNosilec.ObdelajPartnerja;
var
  Partner : LongInt;
begin
  with dmOdjava,dmPartner do
    if (not ReadOnly) OR StornoPlacila then
      if IzberiPartnerja(1, Partner) then begin

        PostaviImeGosta_12_Partner(Partner);

      end;
end;

procedure TfrmNosilec.edtImeGosta_1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F2     : ObdelajGosta;
    VK_F3     : ObdelajPartnerja;
    VK_F4     : VpisiGostPodjetje;
    VK_F5     : CitajGostPodjetje;
  end;
end;

procedure TfrmNosilec.edtImeGosta_1Exit(Sender: TObject);
var st_gosta : double;
    drzava,JS:LongInt;
    Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol_g,dokum,TipDok,IdDok:string;
    jezik,valuta:integer;
    DatRoj:TDateTime;
begin
  with dmOdjava do
    if (Hotelski_prosti = 2) AND (not ReadOnly) AND
        rekreacija_prm and
        ((imegosta_1 <> edtimegosta_1.text) OR (imegosta_1 = '')) then begin

      Naziv := edtimegosta_1.text;

      if dmgosti.prikazigosta(Naziv,Priimek,Ime,st_gosta,drzava,JS,naslov,kraj,rojen,opomba,spol_g,dokum,TipDok,IdDok,DatRoj) then begin
        tblRacuni['GOST_ID'] := st_gosta;
        ImeGosta_1 := tblRacuniImeGosta.Value;
        edtImeGosta_1.Text := ImeGosta_1;
        if Recepcija_prm='GOLF' then begin
          ImeGosta_2 := NazivDrzave(drzava,jezik,valuta);
          edtImeGosta_2.Text := ImeGosta_2;
        end;
      end
      else if (Recepcija_prm='GOLF') then begin
        dlggostiHitro.PriimekInImeGosta:=naziv;
        if dlgGostiHitro.dodajanje then begin
          with dmGosti do begin
            tblRacuni['GOST_ID'] := tblGostiGost_id.Value;
            ImeGosta_1 := tblRacuniImeGosta.Value;
            edtImeGosta_1.Text := ImeGosta_1;
            if Recepcija_prm='GOLF' then begin
              ImeGosta_2 := NazivDrzave(tblGostiDRZAVA_ID.AsInteger,jezik,valuta);
              edtImeGosta_2.Text := ImeGosta_2;
            end;
          end;
        end
        else begin
          ActiveControl:=edtImeGosta_1;
          edtImeGosta_1.SelectAll;
        end;

         { dlggosti.PriimekInImeGosta:=naziv;
          dlgGosti.IzPrijave := false; 
          if dlgGosti.dodajanje then
            with dmGosti do begin
              tblRacuni['GOST_ID'] := tblGostiGost_id.asinteger;
              ImeGosta_1 := tblRacuniImeGosta.Value;
              edtImeGosta_1.Text := ImeGosta_1;
            end;  }
      end;
    end;
end;

procedure TfrmNosilec.FormCreate(Sender: TObject);
begin
  if (Recepcija_prm <> 'TERME_MB') AND (not RacunDZ_prm) AND (not DobavnicaJeFakt_prm) then begin
    Label4.Visible := false;
    Label5.Visible := false;
    Label6.Visible := false;
    Label7.Visible := false;
    Label8.Visible := false;
    edtPlacnik_1.Visible := false;
    edtPlacnik_2.Visible := false;
    edtPlacnik_3.Visible := false;
    edtPlacnik_4.Visible := false;

    Label9.Visible := false;

    frmNosilec.Height := 200;
    frmNosilec.Height := frmNosilec.Height + 64;
  end
  else begin
    if (Recepcija_prm <> 'TERME_MB') AND (not DobavnicaJeFakt_prm) then begin
      frmNosilec.Height := 280;
      frmNosilec.Height := frmNosilec.Height + 64;
    end;
  end;

  pnlNosilec.Visible := false;
// Igor 27.09.2013 >>
  pnlLyoness.Visible := false;

  if ObvezenProdajnik_prm OR PrikazInspektor_prm then begin
    pnlNosilec.Visible := true;
    frmNosilec.Height := frmNosilec.Height + pnlNosilec.Height;
  end;

  if Lyoness_prm then begin
    pnlLyoness.Visible := true;
    frmNosilec.Height := frmNosilec.Height + pnlLyoness.Height;
  end;
// Igor 27.09.2013 >>

  Label9.Visible := RacunDZ_prm;

  Label10.Visible := (Recepcija_prm = 'TERME_MB') OR DobavnicaJeFakt_prm;
  DBEdit1.Visible := (Recepcija_prm = 'TERME_MB') OR DobavnicaJeFakt_prm;

  {if (Recepcija_prm <> 'HIT') AND (Recepcija_prm<>'LARIX') then begin}
  rgD_P.Visible := false;
  {end;}
end;

procedure TfrmNosilec.edtPlacnik_4Exit(Sender: TObject);
var
  Partner : LongInt;
  OK : boolean;

///////////

function IdSt_OK(IdSt: string): Boolean;

  function IsItNum(sText: string): Boolean;
  var
    i: Integer;
  begin
        Result := True;
    for i := 1 to length(sText) do
    begin
      if not(sText[i] in ['0'..'9']) then
      begin
        result := False;
        Break;
      end;

    end;
  end;

   function IsItA(sText: string): Boolean;
  var
    i: Integer;
  begin
    Result := True;
    for i := 1 to length(sText) do
    begin
      if not(sText[i] in ['A'..'Z','0'..'9','.']) then
      begin
        result := False;
        Break;
      end;

    end;
  end;

var
  Drzava, Stevilka: string;
  I: Integer;
  Ct: Integer;
begin
  Result := True;
//  if IdSt = 'NEZNANA' then
//    Exit; //vse OK
  Replace(IdSt, ' ', '', False);
  Drzava := LeftStr(IdST, 2);
  Stevilka := RightStr(IdST, Length(IdSt) - 2);
  if UpperCase(Drzava) ='SI' then
  begin
    Result := False;
    DelNonNumeric(Stevilka);
    if Length(Stevilka) <> 8 then
      Exit; //ni prava
    Ct := 0;
    for I := 1 to 7 do
      Ct := Ct + StrToInt(Stevilka[I]) * (9 - I);
    Ct := Ct mod 11;
    Ct := 11 - Ct;
    if Ct = 10 then
      Ct := 0;
    if Ct = 11 then
      Exit; //ni prava
    if StrToInt(Stevilka[8]) <> Ct then
      Exit; //ni prava
    Result := True;
  end
  else if IsItA(Drzava) then
  begin
    //if IsItNum(Stevilka) then
    if IsItA(Stevilka) then
     Result:=True
    else
    Result:=False;

  end else
   Result:=False;
//   else
//  begin
//    if Trim(IdSt) <> '' then
//    begin
//      if not (NiSlovenija) then
//        VRedu(IdSt + ' NI SLOVENSKA IDŠT!');
//    end;
//  end;
end;

/////////


  procedure Poisci_davcni_zavezanec;
  begin
    try
      dmSql.Query('select * from DAVCNI_ZAVEZANEC '+
                  ' where DAVCNAST = '+#39+edtPlacnik_4.Text+#39,'DBRECEPC');

      if (not dmSQL.Prazno) then begin

        edtPlacnik_1.Text := dmSQL.SQL.FieldByName('NAZIV_PARTNER').AsString;

        edtPlacnik_2.Text := Trim(dmSQL.SQL.FieldByName('NASLOV_PARTNER').AsString);

        edtPlacnik_3.Text := Trim(dmSQL.SQL.FieldByName('KRAJ_PARTNER').AsString);

  //          if dmSQL.SQL.FieldByName('DAVCNAST').AsString <> '' then
        edtPlacnik_4.Text := {'Davèna številka: ' + }dmSQL.SQL.FieldByName('DAVCNAST').AsString;
  //        else
  //          edtPlacnik_4.Text := '*';

        DS_old := edtPlacnik_4.Text;

        edtPlacnik_1.ReadOnly := true;
        edtPlacnik_2.ReadOnly := true;
        edtPlacnik_3.ReadOnly := true;

      end
      else begin

        edtPlacnik_1.Text := '';
        edtPlacnik_2.Text := '';
        edtPlacnik_3.Text := '';

        edtPlacnik_1.ReadOnly := false;
        edtPlacnik_2.ReadOnly := false;
        edtPlacnik_3.ReadOnly := false;

      end;
    except
    end;
  end;

var
  IdSt : string;
begin
  Partner := 0;
  if (not edtPlacnik_4.ReadOnly) AND (Trim(edtPlacnik_4.Text) = '') then
    edtPlacnik_4.Text := '*';

  OK := true;
  if (not edtPlacnik_4.ReadOnly) AND (Trim(edtPlacnik_4.Text) <> '') AND (edtPlacnik_4.Text <> '*') then begin
    IdSt := edtPlacnik_4.Text;
    Replace(IdSt, ' ', '', False);
    edtPlacnik_4.Text := IdSt;
    OK := IdSt_OK(edtPlacnik_4.Text);
  end;

  if not OK then begin
    MessageDlg(PrevedenTekst('Napaèna davèna številka'),mtError,[mbOk],0);
    ActiveControl:=edtPlacnik_4;
    Exit;
  end;


  if (DS_old<>edtPlacnik_4.Text) OR
     (((not ReadOnly) OR StornoPlacila) AND (dmOdjava.tblRacuniPARTNER_ID.AsInteger=0)) then begin

    btnVpisi.Visible := false;
    if (Trim(edtPlacnik_4.Text) <> '') then begin
       {IsNumber(Trim(edtPlacnik_4.Text)) then begin}

      if (copy(Trim(edtPlacnik_4.Text),1,1) <> '*') then begin
        dmSql.Query('SELECT PARTNER_ID, NAZIV, V_UPORABI FROM PARTNER '+
                    'WHERE DAVCNAST = '+#39+edtPlacnik_4.Text+#39,'DBRECEPC');

        if (not dmSQL.Prazno) then begin
          if dmSQL.SQL.FieldByName('V_UPORABI').AsInteger<>2 then
            Partner := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger
          else begin
            MessageDlg(PrevedenTekst('Partner '+dmSQL.SQL.FieldByName('NAZIV').AsString+' je izven uporabe!'),mtError,[mbOk],0);
            ActiveControl:=edtPlacnik_4;
            Exit;
          end;
        end;
      end;

      PostaviImeGosta_12_Partner(Partner);

      if Partner=0 then
        Poisci_davcni_zavezanec;

    end
    else begin
      edtPlacnik_1.Text := '';
      edtPlacnik_2.Text := '';
      edtPlacnik_3.Text := '';

      edtPlacnik_1.ReadOnly := true;
      edtPlacnik_2.ReadOnly := true;
      edtPlacnik_3.ReadOnly := true;
    end;
  end;
end;

procedure TfrmNosilec.edtPlacnik_1KeyPress(Sender: TObject; var Key: Char);
var
  Tekst : string;
begin
  if edtPlacnik_1.ReadOnly and (dmOdjava.tblRacuni['PARTNER_ID'] = 0) then begin

    Tekst := 'Opozorilo!'+#13#10+
             'Podatki o firmi so že vpisani! Ali resnièno želite spremeniti te podatke? '+#13#10+
             'Prekinem?';

    if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrNo then begin

      edtPlacnik_1.ReadOnly := false;
      edtPlacnik_2.ReadOnly := false;
      edtPlacnik_3.ReadOnly := false;

    end;
  end;
end;

procedure TfrmNosilec.edtPlacnik_4Enter(Sender: TObject);
begin
  DS_old := edtPlacnik_4.Text;
end;

procedure TfrmNosilec.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);

  function Prodajnik_OK : boolean;
  begin
    Result := true;

    if ((not ReadOnly) OR StornoPlacila) then begin
      Result := dmOdjava.tblRacuniNOSILEC_ID.AsInteger <> 0;

      if Result then
        Result := NazivOsebjaFunkcija(ID_Prodajnik_prm, dmOdjava.tblRacuniNOSILEC_ID.AsInteger) <> '';
    end;
  end;

begin
  with dmOdjava do
    if (ModalResult=mrOK) AND ((not ReadOnly) OR StornoPlacila) then begin
      {if (tblRacuniPARTNER_ID.AsInteger = 0) then begin}

      if (copy(Trim(edtPlacnik_4.Text),1,1) = '*') AND (edtPlacnik_1.Text='') AND
                                                       (edtPlacnik_2.Text='') AND
                                                       (edtPlacnik_3.Text='') then
        edtPlacnik_4.Text := '';

      if (Trim(edtPlacnik_1.Text) <> '') OR (Trim(edtPlacnik_4.Text) <> '') then begin
        tblRacuni['NAZIV_PARTNER'] := edtPlacnik_1.Text;
        tblRacuni['NASLOV_PARTNER'] := edtPlacnik_2.Text;
        tblRacuni['KRAJ_PARTNER'] := edtPlacnik_3.Text;
        if Trim(edtPlacnik_4.Text) <> '' then
          tblRacuni['DAVCNAST'] := edtPlacnik_4.Text
        else
          tblRacuni['DAVCNAST'] := Null;

        if (Trim(edtPlacnik_4.Text) <> '') and (tblRacuniPARTNER_ID.AsInteger = 0) then
          Zapisi_davcni_zavezanec;

      end
      else begin
        tblRacuni['NAZIV_PARTNER'] := Null;
        tblRacuni['NASLOV_PARTNER'] := Null;
        tblRacuni['KRAJ_PARTNER'] := Null;
        tblRacuni['DAVCNAST'] := Null;
      end;

      if (edtImeGosta_1.Text<>'') AND
         ((tblRacuniGOST_ID.Value = 0) OR
          (tblRacuniImeGosta.AsString<>edtImeGosta_1.Text)) then begin
        tblRacuni['NAZIV_GOST'] := edtImeGosta_1.Text;
      end
      else begin
        tblRacuni['NAZIV_GOST'] := Null;
      end;

      if (edDatumOd.date <> dmOdjava.tblRacuniDATUM_OD.AsDateTime) OR
         (edDatumDo.date <> dmOdjava.tblRacuniDATUM_DO.AsDateTime) then begin
        dmOdjava.tblRacuniDATUM_OD_IZP.AsDateTime := edDatumOd.date;
        dmOdjava.tblRacuniDATUM_DO_IZP.AsDateTime := edDatumDo.date;
      end
      else begin
        dmOdjava.tblRacuni['DATUM_OD_IZP'] := null;
        dmOdjava.tblRacuni['DATUM_DO_IZP'] := null;
      end;


      if (Hotelski_prosti = 2) AND rekreacija_prm AND (Recepcija_prm='GOLF') AND
         (tblRacuniGOST_ID.Value = 0) AND (edtImeGosta_1.Text='') then begin
        CanClose := false;
        ActiveControl:=edtImeGosta_1;
        edtImeGosta_1.SelectAll;
      end;

      if CanClose then begin
        dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                    'SPREMEMBA NOSILCA RAÈUNA  - R:'+
                    IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                    IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                    ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                    ' - '  +tblRacuniNAZIV_GOST.AsString + ' - ' + tblRacuniNAZIV_PARTNER.AsString);
      end;
    end;

  if ObvezenProdajnik_prm and (not Prodajnik_OK) then begin
    CanClose := false;
    ActiveControl:=edProdajnik;
    edProdajnik.SelectAll;
  end;
end;

procedure TfrmNosilec.ObnoviGosta;
begin
  with dmOdjava do begin
    if (tblRacuniGOST_ID.Value = 0) OR
       ((tblRacuniNAZIV_GOST.AsString<>'') AND (tblRacuniImeGosta.AsString<>tblRacuniNAZIV_GOST.AsString)) then begin
      ImeGosta_1 := tblRacuniNAZIV_GOST.AsString;
      edtImeGosta_1.Text := ImeGosta_1;
    end;
  end;
end;

procedure TfrmNosilec.ObnoviPartnerja;
begin
  with dmOdjava do begin
    edtPlacnik_1.Text := tblRacuniNAZIV_PARTNER.AsString;
    edtPlacnik_2.Text := tblRacuniNASLOV_PARTNER.AsString;
    edtPlacnik_3.Text := tblRacuniKRAJ_PARTNER.AsString;
    edtPlacnik_4.Text := tblRacuniDAVCNAST.AsString;
  end;
end;

procedure TfrmNosilec.FormShow(Sender: TObject);
begin
  rgD_P.ItemIndex := 0;

  if (dmOdjava.tblRacuni['DATUM_OD_IZP'] <> null) AND (dmOdjava.tblRacuni['DATUM_DO_IZP'] <> null) then begin
    edDatumOd.date := dmOdjava.tblRacuniDATUM_OD_IZP.AsDateTime;
    edDatumDo.date := dmOdjava.tblRacuniDATUM_DO_IZP.AsDateTime;
  end
  else begin
    edDatumOd.date := dmOdjava.tblRacuniDATUM_OD.AsDateTime;
    edDatumDo.date := dmOdjava.tblRacuniDATUM_DO.AsDateTime;
  end;

  edNazivProdajnik.text := '';
// Igor 16.10.2013 >>
  if (ObvezenProdajnik_prm OR PrikazInspektor_prm) AND (dmOdjava.tblRacuniNOSILEC_ID.AsInteger<>0) then
// Igor 16.10.2013 <<
    edNazivProdajnik.text:=NazivOsebjaFunkcija(ID_Prodajnik_prm, dmOdjava.tblRacuniNOSILEC_ID.AsInteger);

  btnCitaj.Visible := false;
  if (dmOdjava.tblRacuniGOST_ID.Value <> 0) then begin
      dmSQL.Query('select PODJETJE, NASLOV_PODJETJE, KRAJ_PODJETJE, DAVCNAST_PODJETJE from GOST '+
                  'where GOST_ID='+FloatToStr(dmOdjava.tblRacuniGOST_ID.Value), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PODJETJE').AsString <> '') AND
                                (dmSQL.SQL.FieldByName('DAVCNAST_PODJETJE').AsString <> '') then begin

        btnCitaj.Visible := true;

      end;
  end;

end;

procedure TfrmNosilec.btnVpisiClick(Sender: TObject);
begin
  VpisiGostPodjetje;
end;

procedure TfrmNosilec.btnCitajClick(Sender: TObject);
begin
  CitajGostPodjetje;
end;

procedure TfrmNosilec.edLyonessExit(Sender: TObject);
var
  Ok : boolean;
begin
  if dmOdjava.tblRacuniLYONESS_ID.AsString <> '' then begin
    Ok := false;
    if IsNumeric(dmOdjava.tblRacuniLYONESS_ID.AsString) AND
       (Length(dmOdjava.tblRacuniLYONESS_ID.AsString) = 13) AND
       (Copy(dmOdjava.tblRacuniLYONESS_ID.AsString,1,2) = '77') AND
       (Copy(dmOdjava.tblRacuniLYONESS_ID.AsString,3,1) <> '0') then
       Ok := true;

    if not Ok then begin
      MessageDlg(PrevedenTekst('Lyoness ID ni pravilen'),mtError,[mbOk],0);
      ActiveControl:=edLyoness;
      edLyoness.SelectAll;
    end;
  end;
end;

procedure TfrmNosilec.edProdajnikExit(Sender: TObject);
var
  Tekst : string;
  VrstaCenika,NObr : integer;
begin
// Igor 16.10.2013 >>
  if ((not ReadOnly) OR StornoPlacila) AND
     (ObvezenProdajnik_prm OR (dmOdjava.tblRacuniNOSILEC_ID.AsInteger>0)) then begin
// Igor 16.10.2013 <<
    edNazivProdajnik.text:=NazivOsebjaFunkcija(ID_Prodajnik_prm, dmOdjava.tblRacuniNOSILEC_ID.AsInteger);
    if(edNazivProdajnik.text='')then begin
      if Prevedi_prm then
        Tekst := 'Šifra prodajnika ne postoji!'
      else
        Tekst := 'Vnešena številka prodajnika ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=edProdajnik;
      edProdajnik.SelectAll;
    end;
  end;
end;

procedure TfrmNosilec.edProdajnikKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : if ((not ReadOnly) OR StornoPlacila) then begin
              Key:=0;
              if ListaOsebja(ID_Prodajnik_prm, sifra,naziv) then begin
                dmOdjava.tblRacuniNOSILEC_ID.AsInteger:=sifra;
                edNazivProdajnik.text:=naziv;
              end;
            end;
  end;
end;

procedure TfrmNosilec.wwDBLookupCombo3Exit(Sender: TObject);
begin
  if (dmOdjava.tblRacuniJEZIK_SK.AsInteger=0) OR (wwDBLookupCombo3.DisplayValue = '') then begin
    MessageDlg(PrevedenTekst('Jezikovna skupina ni podana'),mtError,[mbOk],0);
    if wwDBLookupCombo3.CanFocus then
      wwDBLookupCombo3.SetFocus;
  end;
end;

end.


