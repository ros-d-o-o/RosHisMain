unit FormAvansiTRR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ExtCtrls, ComCtrls, DBCtrls, StdCtrls, Grids, DBGrids, Mask, wwdbedit, 
  Wwdotdot, Wwdbcomb, Buttons, Wwdbigrd, Wwdbgrid, Db, Wwdatsrc,
  wwdbdatetimepicker, Variants, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmAvansiTRR = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    pnlGlava: TPanel;
    Panel2: TPanel;
    btnBrisanje: TSpeedButton;
    rgOblika: TRadioGroup;
    Panel3: TPanel;
    BitBtn1: TBitBtn;
    Label10: TLabel;
    grdNapot: TwwDBGrid;
    cbStatus: TComboBox;
    Label3: TLabel;
    Panel4: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    DatumOd: TwwDBDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    DatumDo: TwwDBDateTimePicker;
    btnTiskaj: TBitBtn;
    btnRezerviraj: TSpeedButton;
    btnVsebinaRez: TSpeedButton;
    btnSeznamRez: TSpeedButton;
    sqlAvansi: TFDQuery;
    dsAvansi: TwwDataSource;
    sqlAvansiPLACILO_AI: TFloatField;
    sqlAvansiTRRACUN: TStringField;
    sqlAvansiBANKA: TStringField;
    sqlAvansiPARTIJA: TStringField;
    sqlAvansiPLACNIK: TStringField;
    sqlAvansiSKLIC: TStringField;
    sqlAvansiZNESEK: TFloatField;
    sqlAvansiDATUM_PLACILA: TDateTimeField;
    sqlAvansiBESEDILO: TStringField;
    sqlAvansiDATUM_UPDATE: TDateTimeField;
    sqlAvansiREZERVACIJA_ID: TFloatField;
    sqlAvansiVALUTA_ID: TFloatField;
    sqlAvansiOZNAKA: TStringField;
    sqlAvansiStats_opis: TStringField;
    sqlAvansiSTATUS: TFloatField;
    btnAvansi: TSpeedButton;
    sqlAV: TFDQuery;
    sqlAVPLACILO_AI: TFloatField;
    sqlAVSKLIC: TStringField;
    sqlAVZNESEK: TFloatField;
    sqlAVVALUTA_ID: TFloatField;
    sqlAVDATUM_PLACILA: TDateTimeField;
    sqlAvansiOSEBA_ID: TFloatField;
    sqlAvansiNAZIV: TStringField;
    sqlAVPLACNIK: TStringField;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    pnlOpomba: TPanel;
    Label23: TLabel;
    BitBtn2: TBitBtn;
    edOpomba: TEdit;
    sqlAvansiOPOMBA: TStringField;
    procedure grdNapotKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdNapotEnter(Sender: TObject);
    procedure grdNapotCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure grdNapotKeyPress(Sender: TObject; var Key: Char);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnRezervirajClick(Sender: TObject);
    procedure btnVsebinaRezClick(Sender: TObject);
    procedure btnSeznamRezClick(Sender: TObject);
    procedure sqlAvansiCalcFields(DataSet: TDataSet);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnAvansiClick(Sender: TObject);
    procedure grdNapotDblClick(Sender: TObject);
    procedure grdNapotTitleButtonClick(Sender: TObject;
      AFieldName: String);
    procedure grdNapotCalcTitleAttributes(Sender: TObject;
      AFieldName: String; AFont: TFont; ABrush: TBrush;
      var ATitleAlignment: TAlignment);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure pnlOpombaExit(Sender: TObject);
  private
    { Private declarations }
    OrderBy : string;
    procedure PostaviPregled;
    function PoisciRezervacijo(sklic,placnik : string; ID,Valuta : integer; Znesek : double) : Integer;
    function ZnesekRezervacijeOK(ID, Rez,Valuta : integer; Znesek : double; var ZB,ZN : double) : boolean;
    function ZapisiAvans(Rez,Valuta : integer; Znesek : double; DatPlac : TDateTime) : boolean;
    function PobrisiAvans(Rez,Poz : integer) : boolean;
  public
    { Public declarations }
    procedure Prikaz;
  end;

var
  frmAvansiTRR: TfrmAvansiTRR;

implementation

uses
  AppGlob, UnitListeREC, UnitKonvertSQL, Global_params, DataRezervacije, 
  DialogRezervacije, RecpGlob, DataSQL, FormRezervacije, DataPlacilaRez, 
  DataKronologija, DataDolocila, DataTecaji, DataStor_Cenik, 
  DataStoritveRezervacije, FormListaRezAvans, UnitPrevod;

{$R *.DFM}

procedure TfrmAvansiTRR.PostaviPregled;
var TZ : string;
begin
  sqlAvansi.Close;

  sqlAvansi.sql.Text := 'select EUVOZPLACIL.*, VALUTA.OZNAKA, OSEBJE.NAZIV from EUVOZPLACIL,VALUTA,OSEBJE '+
                        ' where EUVOZPLACIL.VALUTA_ID = VALUTA.VALUTA_ID(+) '+
                          ' and EUVOZPLACIL.OSEBA_ID = OSEBJE.OSEBA_ID(+) ';

  if rgOblika.ItemIndex = 0 then begin
    if DatumOd.Date <> 0 then
      sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' and DATUM_PLACILA >= '+FormatSQLDate(DatumOd.Date);

    if DatumDo.Date <> 0 then
      sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' and DATUM_PLACILA < '+FormatSQLDate(DatumDo.Date+1);
  end
  else begin
    if DatumOd.Date <> 0 then
      sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' and DATUM_UPDATE >= '+FormatSQLDate(DatumOd.Date);

    if DatumDo.Date <> 0 then
      sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' and DATUM_UPDATE < '+FormatSQLDate(DatumDo.Date+1);
  end;

  case cbStatus.ItemIndex of
    0 : sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' and nvl(STATUS,0) in (0,1,6)';
    1 : sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' and nvl(STATUS,0) in (2,3,4)';
    2 : sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' and nvl(STATUS,0) <> 5';
    3 : sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' and nvl(STATUS,0) = 5';
  end;

  if (OrderBy = 'DATUM_PLACILA') or (OrderBy = 'DATUM_UPDATE') then
    sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' ORDER BY '+OrderBy+' DESC'
  else if OrderBy = 'Stats_opis' then
    sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' ORDER BY STATUS'
  else
    sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' ORDER BY '+OrderBy;

  sqlAvansi.sql.Text := KonvertSQL.Prevedi_SQL(sqlAvansi.sql.Text);

  {case rgOblika.ItemIndex of
    0 :  sqlAvansi.sql.Text := sqlAvansi.sql.Text +
                                       ' ORDER BY NAPOTNICA_ID';
    1 :  sqlAvansi.sql.Text := sqlAvansi.sql.Text +
                                       ' ORDER BY NAZIV_OSEBA';
    2 :  sqlAvansi.sql.Text := sqlAvansi.sql.Text +
                                       ' ORDER BY DAT_PREJEM';
    3 :  sqlAvansi.sql.Text := sqlAvansi.sql.Text +
                                       ' ORDER BY DAT_IZDAJE';
    4 :  sqlAvansi.sql.Text := sqlAvansi.sql.Text +
                                       ' ORDER BY DAT_VELJAV';
  end;}

  sqlAvansi.Open;
end;

procedure TfrmAvansiTRR.Prikaz;
begin
  edtSearch.Text := '';
  pnlOpomba.Visible := false;

  btnAvansi.Visible := Recepcija_prm <> 'KRKA_ZDR';

  cbStatus.ItemIndex := cbStatus.Items.Count - 2;
  {cbStatus.ItemIndex := 0;}

  rgOblika.ItemIndex := 0;
  OrderBy := 'PLACILO_AI';

  if ActiveControl <> grdNapot then
    PostaviPregled
  else
    ActiveControl := grdNapot;

  ShowModal;

end;

procedure TfrmAvansiTRR.grdNapotKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_Delete : begin
                  Key := 0;
                  btnBrisanjeClick(Sender);
                end;
    VK_Insert : begin
                  Key := 0;
                  btnRezervirajClick(Sender);
                end;
    VK_RETURN : begin
                  Key := 0;
                  btnVsebinaRezClick(Sender);
                end;
  end;
end;

procedure TfrmAvansiTRR.grdNapotDblClick(Sender: TObject);
begin
  btnRezervirajClick(Sender);
end;

procedure TfrmAvansiTRR.grdNapotEnter(Sender: TObject);
begin
  PostaviPregled;
end;


procedure TfrmAvansiTRR.grdNapotCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if not Highlight then
    case sqlAvansiSTATUS.AsInteger of
      1    :  AFont.Color := clRed;
      2    :  AFont.Color := clBlue;
      3    :  AFont.Color := clGreen;
      6    :  AFont.Color := clGray; //clOlive;//clFuchsia;
      else ;
    end;
end;

procedure TfrmAvansiTRR.grdNapotKeyPress(Sender: TObject; var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

   { if IsNumber(Niz) then
      sqlAvansi.Locate('ZNESEK',StrToInt(Niz),[])
    else }
      Result := sqlAvansi.Locate('PLACNIK',Niz,[loPartialKey]);
  end;

begin
  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
    edtSearch.Text := edtSearch.Text+Key;
    edtSearch.SelStart := Length(edtSearch.Text)+1;
    if not SearchSQL(edtSearch.Text) then
      edtSearch.Text := '';
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    if edtSearch.Text<>'' then begin
      edtSearch.Text := '';
      Key := #0;
    end;
  end;
end;

procedure TfrmAvansiTRR.btnTiskajClick(Sender: TObject);
begin
 { try
    if frmIzpisNapotnic = nil then begin
      frmIzpisNapotnic:=TfrmIzpisNapotnic.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIzpisNapotnic');
      Prevedi_formo(14, frmIzpisNapotnic);
    end;

    TiskajNapotnice;
  finally
    frmIzpisNapotnic.Free;
    frmIzpisNapotnic:=Nil;
  end; }
end;

function TfrmAvansiTRR.PoisciRezervacijo(sklic,placnik : string; ID,Valuta : integer; Znesek : double) : Integer;
var
  OK : boolean;
  ZnB,ZnN : double;

  procedure Iz_sklica;
  var
    S : string;
    I,P,L : Integer;
  begin
    try
      S := Sklic;
      {for I:=1 to 2 do begin}
        P := Pos('-',S);
        if P=1 then exit;
        L := Length(S)-P;
        S := Copy(S, P+1, L);
        {S := Copy(S, Pos('-',S)+1, Length(S)-Pos('-',S)-1);}
      {end;}

      P := Pos('-',S);
      if P=1 then exit;

      L := Length(S)-P;
      if Trim(Copy(S, P+1, L)) <> PriponaSlikca_prm {'9'} then Exit;

      S := Copy(S, 1, P-1);
      Result := StrToInt(Trim(S));

    except
    end;
  end;

  procedure Iz_placnika;
  var
    dmSQL1 : TdmSql;
    Stavek,P1,P2 : string;
    P : integer;

    procedure ZapisiListoRez;
    var
      i : integer;
    begin
      with frmListaRezAvans do begin
        cdsListaRez.Close;
        cdsListaRez.CreateDataSet;

        dmSQL1.SQL.First;

        while (not dmSQL1.SQL.EOF) {AND (not OK)} do begin

          dmGlaveRezervacij.AktivnaRezerv := dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
          dmGlaveRezervacij.tblGlaveRezervacij.Close;
          dmGlaveRezervacij.tblGlaveRezervacij.Open;

          OK := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
          if OK then
            OK := ZnesekRezervacijeOK(2, dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger, Valuta, Znesek, ZnB,ZnN);
            if OK then
              try
                cdsListaRez.insert;
                for i:=0 to dmSQL1.SQL.FieldCount-1 do
                  cdsListaRez.fields[i] := dmSQL1.SQL.Fields[i];
                cdsListaRezVREDNOST.AsFloat := ZnB;
                cdsListaRezNETO_VREDNOST.AsFloat := ZnN;
                cdsListaRez.post;
              except
              end;

          dmSQL1.SQL.Next;
        end;

        if (frmListaRezAvans.ShowModal = mrOK) AND (cdsListaRezREZERVACIJA_ID.AsInteger<>0) then begin
          Result := cdsListaRezREZERVACIJA_ID.AsInteger;

          dmGlaveRezervacij.AktivnaRezerv := Result;
          dmGlaveRezervacij.tblGlaveRezervacij.Close;
          dmGlaveRezervacij.tblGlaveRezervacij.Open;

          if not dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=Result then
            Result := 0;
        end
        else
          Result := 0;
      end;
    end;

  begin
    dmSQL1:=TdmSql.Create(nil);

    dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                 'select * from ( '+
                 'select distinct REZERVACIJA.REZERVACIJA_ID, Upper(LTrim(RTrim(REZERVACIJA.NAZIV_OSEBA))) as OSEBA, '+
                                 'REZERVACIJA.PARTNER_ID, Upper(LTrim(RTrim(PARTNER.NAZIV))) as PARTNER, 0.0 as VREDNOST, 0.0 as NETO_VREDNOST '+
                 ' from REZERV_DOLOCILA, REZERVACIJA left outer join PARTNER on REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID '+
                 ' where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                   ' and nvl(REZERV_DOLOCILA.STATUS,' +#39+' '+#39+ ') <> '+#39+'S'+#39+
                   ' and REZERV_DOLOCILA.DATUM_KON >='+FormatSQLDate(Date) +
                 ') R '+
                 'where OSEBA LIKE '+#39+'%'+ AnsiUpperCase(Trim(placnik)) +'%'+#39), 'dbRecepc');

    if (dmSQL1.Prazno) then begin
      dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                   'select * from ( '+
                   'select distinct REZERVACIJA.REZERVACIJA_ID, Upper(LTrim(RTrim(REZERVACIJA.NAZIV_OSEBA))) as OSEBA, '+
                                   'REZERVACIJA.PARTNER_ID, Upper(LTrim(RTrim(PARTNER.NAZIV))) as PARTNER, 0.0 as VREDNOST, 0.0 as NETO_VREDNOST '+
                   ' from REZERV_DOLOCILA, REZERVACIJA left outer join PARTNER on REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID '+
                   ' where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                     ' and nvl(REZERV_DOLOCILA.STATUS,' +#39+' '+#39+ ') <> '+#39+'S'+#39+
                     ' and REZERV_DOLOCILA.DATUM_KON >='+FormatSQLDate(Date) +
                   ') R '+
                   'where PARTNER LIKE '+#39+'%'+ AnsiUpperCase(Trim(placnik)) +'%'+#39), 'dbRecepc');
    end;

    if ID>0 then begin
      if (dmSQL1.Prazno) then begin
        Stavek := 'select * from ( '+
                  'select distinct REZERVACIJA.REZERVACIJA_ID, Upper(LTrim(RTrim(REZERVACIJA.NAZIV_OSEBA))) as OSEBA, '+
                                  'REZERVACIJA.PARTNER_ID, Upper(LTrim(RTrim(PARTNER.NAZIV))) as PARTNER, 0.0 as VREDNOST, 0.0 as NETO_VREDNOST '+
                  ' from REZERV_DOLOCILA, REZERVACIJA left outer join PARTNER on REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID '+
                  ' where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                    ' and nvl(REZERV_DOLOCILA.STATUS,' +#39+' '+#39+ ') <> '+#39+'S'+#39+
                    ' and REZERV_DOLOCILA.DATUM_KON >='+FormatSQLDate(Date) +
                  ') R ';

        P1 := '';  P2 := '';
        placnik := AnsiUpperCase(Trim(placnik));
        P := Pos(' ',placnik);
        if P>0 then begin
          P1 := Copy(placnik, 1, P-1);
          placnik := Copy(placnik, P+1, Length(placnik)-P);
          P := Pos(' ',placnik);
          if P>0 then
            P2 := Copy(placnik, 1, P-1)
          else
            P2 := placnik;
        end
        else
          P1 := placnik;

        P1 := AnsiUpperCase(Trim(P1));
        Stavek := Stavek + 'where OSEBA LIKE '+#39+'%'+ P1 +'%'+#39 + ' OR PARTNER LIKE '+#39+'%'+ P1 +'%'+#39;


        P2 := AnsiUpperCase(Trim(P2));
        if P2<>'' then
          Stavek := Stavek + ' OR OSEBA LIKE '+#39+'%'+ P2 +'%'+#39 + ' OR PARTNER LIKE '+#39+'%'+ P2 +'%'+#39;

        dmSQL1.Query(KonvertSQL.Prevedi_SQL(Stavek), 'dbRecepc');
      end;

   {   if (dmSQL1.Prazno) then begin
        dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                     'select * from ( '+
                     'select distinct REZERVACIJA.REZERVACIJA_ID, Upper(LTrim(RTrim(REZERVACIJA.NAZIV_OSEBA))) as OSEBA, '+
                                     'REZERVACIJA.PARTNER_ID, Upper(LTrim(RTrim(PARTNER.NAZIV))) as PARTNER, 0.0 as VREDNOST, 0.0 as NETO_VREDNOST '+
                     ' from REZERVACIJA, REZERV_DOLOCILA, PARTNER '+
                     ' where REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID(+) '+
                       ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                       ' and nvl(REZERV_DOLOCILA.STATUS,' +#39+' '+#39+ ') <> '+#39+'S'+#39+
                       ' and REZERV_DOLOCILA.DATUM_KON >='+FormatSQLDate(Date) +
                     ') R '), 'dbRecepc');
      end;  }
    end;

    if (not dmSQL1.Prazno) then begin
      Result := dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger;

      dmSQL1.SQL.Next;
      if not dmSQL1.SQL.EOF then begin
        Result := 0; OK := false;

        if ID>0 then begin
          dmSQL1.SQL.First;

          if MessageDlg(PrevedenTekst('Program je našel veè rezervacij s podobnimi podatki. Potrdi pripravo prikaza! '),
                        mtConfirmation, [mbYes, mbNo], 0) = mrYes then
            ZapisiListoRez;
        end;
      end
      else begin
        dmGlaveRezervacij.AktivnaRezerv := Result;
        dmGlaveRezervacij.tblGlaveRezervacij.Close;
        dmGlaveRezervacij.tblGlaveRezervacij.Open;

        OK := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=Result;
        if OK then
          OK := ZnesekRezervacijeOK(ID, Result {dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger}, Valuta, Znesek, ZnB,ZnN);

        if not OK then
          Result := 0;
      end;
    end;
  end;

begin
  Result := 0;

  Iz_sklica;

  if Result <> 0 then begin
    dmGlaveRezervacij.AktivnaRezerv := Result;
    dmGlaveRezervacij.tblGlaveRezervacij.Close;
    dmGlaveRezervacij.tblGlaveRezervacij.Open;

    OK := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=Result;

    if OK then begin
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'SELECT Max(DATUM_KON) DATUM FROM REZERV_DOLOCILA '+
                        ' WHERE REZERVACIJA_ID='+IntToStr(Result)+
                          ' AND nvl(STATUS,'''+' '+''')<>'''+'S'''), 'dbRecepc');

      if (dmSQL.Prazno) OR (dmSQL.SQL.FieldByName('DATUM').AsDateTime<Date) then begin
        if ID>0 then
          Application.MessageBox(PChar(PrevedenTekst('Rezervacija s številko ')+IntToStr(Result)+PrevedenTekst(' je že potekla!')),
                                 PChar(PrevedenTekst('Napaka')),
                                 MB_ICONHAND+MB_OK);

        Result := 0;
        Exit;
      end;

      OK := ZnesekRezervacijeOK(ID, Result, Valuta, Znesek, ZnB,ZnN);
      if not OK then begin
        Result := 0;
        Exit;
      end;
    end
    else
      Result := 0;
  end;

  if Result = 0 then
    Iz_placnika;


end;

function Rez_iz_sklica_placnika(sklic,placnik : string) : Integer;

  procedure Iz_sklica;
  var
    S : string;
    I,P,L : Integer;
  begin
    try
      S := Sklic;
      {for I:=1 to 2 do begin}
        P := Pos('-',S);
        if P=1 then exit;
        L := Length(S)-P;
        S := Copy(S, P+1, L);
        {S := Copy(S, Pos('-',S)+1, Length(S)-Pos('-',S)-1);}
      {end;}

      P := Pos('-',S);
      if P=1 then exit;

      L := Length(S)-P;
      if Trim(Copy(S, P+1, L)) <> PriponaSlikca_prm {'9'} then Exit;

      S := Copy(S, 1, P-1);
      Result := StrToInt(Trim(S));

    except
    end;
  end;

  procedure Iz_placnika;
  begin
  end;

begin
// #16 – #38- #06-#37
// #16#38- #06-#37
  Result := 0;

  if Result = 0 then
    Iz_placnika;

end;

function TfrmAvansiTRR.ZnesekRezervacijeOK(ID, Rez,Valuta : integer; Znesek : double; var ZB,ZN : double) : boolean;
var
  VredRez,NetoVredRez,Proc,ProcPop,Vred_Dajatev : Double;
  Val,ValT : Integer;
begin
  Result := true;

  VredRez := dmDolocila.PodajVrednostRezervacije(Rez ,0, 0,0,0, Val, -1);
  ProcPop := dmDolocila.DolociProcentPop_ProvPartnerja;

  if ProcPop<>0 then begin
    if dmStoritveRezervacije.DajatevZeIzbrana(Rez,1) then
      Vred_Dajatev := dmDolocila.PodajVrednostRezervacije(Rez,0, 4,0,0, ValT, -1)
    else
      Vred_Dajatev := 0;

    NetoVredRez := VredRez - ((VredRez-Vred_Dajatev) * ProcPop / 100);
  end
  else
    NetoVredRez := VredRez;



  dmSQL.Query('SELECT PROC_AVANS from REZERVACIJA '+
                    ' WHERE REZERVACIJA_ID='+IntToStr(Rez), 'dbRecepc');

  if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('PROC_AVANS').AsFloat<>0) then
    Proc := dmSQL.SQL.FieldByName('PROC_AVANS').AsFloat
  else
    Proc := 100;

  VredRez := VredRez * Proc / 100;
  NetoVredRez := NetoVredRez * Proc / 100;

  if Valuta <> Val then begin
    if Val <> VodilnaValuta_prm then begin
      VredRez := VredRez * dmTecaji.VrniTec(Date,1, Val);
      NetoVredRez := NetoVredRez * dmTecaji.VrniTec(Date,1, Val);
    end;

    if Valuta <> VodilnaValuta_prm then
      Znesek := Znesek * dmTecaji.VrniTec(Date,1, Valuta);
  end;

  ZB := VredRez;
  ZN := NetoVredRez;

  if ID=2 then begin
    if (ABS(NetoVredRez - Znesek) > Toleranca_prm*10) OR (NetoVredRez=0) then
      Result := false
    else
      Result := true;
  end
  else begin

    if PreplaciloAvans_prm then
      Result := Znesek >= NetoVredRez
    else
      Result := ABS(NetoVredRez - Znesek) <= Toleranca_prm;

    if (not Result) AND (ID=1) then begin
      if VredRez <> NetoVredRez then
        Result := MessageDlg(PrevedenTekst('Znesek avansa (')+FormatFloat('###,###,##0.00',Znesek)+
                             PrevedenTekst(' EUR) se ne ujema z neto vrednostjo avansa rezervacije številka ')+IntToStr(Rez)+' - '+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+
                             ' ('+FormatFloat('###,###,##0.00',NetoVredRez)+' EUR) !' +#13+#13+
                             PrevedenTekst('ALI NADALJUJEMO S PRENOSOM? '),
                             mtConfirmation, [mbYes, mbNo], 0) = mrYes
      else
        Result := MessageDlg(PrevedenTekst('Znesek avansa (')+FormatFloat('###,###,##0.00',Znesek)+
                             PrevedenTekst(' EUR) se ne ujema z vrednostjo avansa rezervacije številka ')+IntToStr(Rez)+' - '+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+
                             ' ('+FormatFloat('###,###,##0.00',VredRez)+' EUR) !' +#13+#13+
                             PrevedenTekst('ALI NADALJUJEMO S PRENOSOM? '),
                             mtConfirmation, [mbYes, mbNo], 0) = mrYes
    end;
  end;
end;

function TfrmAvansiTRR.ZapisiAvans(Rez,Valuta : integer; Znesek : double; DatPlac : TDateTime) : boolean;
var
  Plac_id,Part_id,Poz, Status : integer;
  Bruto, Vred_Dajatev, ProcPop : Double;
  Bruto_str, Neto_str, ProcPop_str : string;
  PrejStatus : string;
begin
  Result := false;

  dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'SELECT Max(DATUM_KON) DATUM FROM REZERV_DOLOCILA '+
                    ' WHERE REZERVACIJA_ID='+IntToStr(Rez)+
                      ' AND nvl(STATUS,'''+' '+''')<>'''+'S'''), 'dbRecepc');

  if (dmSQL.Prazno) OR (dmSQL.SQL.FieldByName('DATUM').AsDateTime<Date) then Exit;


  if dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger<>0 then begin
    Plac_id := AvansDZ_prm;
    Part_id := dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger;
  end
  else begin
    Plac_id := AvansDNZ_prm;
    Part_id := 0;
  end;


  ProcPop := dmDolocila.DolociProcentProvPartnerja;

  if (ProcPop=0) OR (ProcPop=100) then
    Bruto := Znesek

  else begin
    if dmStoritveRezervacije.DajatevZeIzbrana(Rez,1) then
      Vred_Dajatev := dmDolocila.PodajVrednostRezervacije(Rez,0, 4,0,0, valuta, -1)
    else
      Vred_Dajatev := 0;

    Bruto := ((Znesek * 100) - (Vred_Dajatev * ProcPop)) / (100 - ProcPop);
  end;

  str(Bruto:13:2,Bruto_str);
  str(Znesek:13:2,Neto_str);
  str(ProcPop:13:2,ProcPop_str);

  if AvansDnevnaBlokada_prm then
    Status := 1
  else
    Status := 0;

  if DatPlac = 0 then
    DatPlac := Date;

  if Frac(DatPlac) = 0 then
    DatPlac := Int(DatPlac) + EncodeTime(12,0,0,0);

  Poz := dmPlacilaRez.NovaPozicijaPlacila(0,0);

//Igor 12.02.2013 >>
  dmSQL.Exec('INSERT INTO RACUNI_PLACILA '+
                    '( RACUN_ID, RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, PARTNER_ID, '+
                      'ZNESEK, NETO_ZNESEK, DATUM_PLAC, STATUS, OBRAT_ID, OSEBA_ID, '+
                      'REZERVACIJA_ID, DEVIZNI_ZNESEK, DEVIZNI_NETO_ZNESEK, PROVIZIJA, VALUTA_ID, STEVILKA, LIKVIDATOR, DATUM_UPDATE ) '+
             'VALUES ( 0, 0,'+
                       IntToStr(Poz)+','+
                       IntToStr(Plac_id)+','+
                       IntToStr(Part_id)+','+
                       Bruto_str+','+
                       Neto_str+','+
                       FormatSQLDate(0)+','+
                       IntToStr(Status)+','+
                       IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+
                       IntToStr(AppGlob.Uporabnik)+','+
                       IntToStr(Rez)+','+
                       Bruto_str+','+
                       Neto_str+','+
                       ProcPop_str+','+
                       IntToStr(Valuta)+','+
                       sqlAvansiBESEDILO.AsString+','+
                       IntToStr(sqlAvansiPLACILO_AI.AsInteger)+','+
                       FormatSQLDateTime(DatPlac{Now})+')', 'DBRECEPC');
//Igor 12.02.2013 <<

  if dmSQL.SQL.RowsAffected > 0 then begin
     PrejStatus := dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString;

     dmSQL.Exec('UPDATE REZERVACIJA SET STATUS='+'''P'''+',DAT_OPCIJA=null WHERE REZERVACIJA_ID='+IntToStr(Rez), 'DBRECEPC');

     if dmSQL.SQL.RowsAffected > 0 then begin
       Result := true;

       { postavi inverte }
       if (PrejStatus <> 'P') then begin { sprememba }
         dmDolocila.TekociPrikaz := Null;
         dmDolocila.TekociPrikaz := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];
         dmDolocila.SpremembaStatusaDolocilRezervacije(PrejStatus,'P', true);
       end;
     end
     else
       dmSQL.Exec('DELETE FROM RACUNI_PLACILA '+
                  'WHERE REZERVACIJA_ID='+IntToStr(Rez)+
                   ' AND RACUN_ID=0 AND RACUN_ZAP=0 '+
                   ' AND POZICIJA='+IntToStr(Poz), 'DBRECEPC');

  end;
end;

function TfrmAvansiTRR.PobrisiAvans(Rez,Poz : integer) : boolean;
var
  PrejStatus : string;
begin
  Result := false;

  dmSQL.Exec('DELETE FROM RACUNI_PLACILA '+
             'WHERE REZERVACIJA_ID='+IntToStr(Rez)+
                   ' AND RACUN_ID=0 AND RACUN_ZAP=0 '+
                   ' AND POZICIJA='+IntToStr(Poz), 'DBRECEPC');

  if dmSQL.SQL.RowsAffected > 0 then begin
    PrejStatus := dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString;

    dmSQL.Exec('UPDATE REZERVACIJA SET STATUS='+'''N'''+' WHERE REZERVACIJA_ID='+IntToStr(Rez), 'DBRECEPC');

    if dmSQL.SQL.RowsAffected > 0 then begin
      Result := true;

      { postavi inverte }
      if (PrejStatus <> 'N') then begin { sprememba }
        dmDolocila.TekociPrikaz := Null;
        dmDolocila.TekociPrikaz := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];
        dmDolocila.SpremembaStatusaDolocilRezervacije(PrejStatus,'N', false);
      end;
    end
  end;
end;

procedure TfrmAvansiTRR.btnAvansiClick(Sender: TObject);
var
  IdCurr,Id1,RId : LongInt;
  ZB,ZN : double;
  OK : boolean;
begin
  if cbStatus.ItemIndex = 3 then Exit;

  if MessageDlg(PrevedenTekst('Potrdi prenos vseh nerazporejenih avansov v rezervacije'),
      mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

    IdCurr := sqlAvansiPLACILO_AI.AsInteger;

    sqlAV.Close;
    sqlAV.Open;

    while not sqlAV.EOF do begin

      Id1 := sqlAVPLACILO_AI.AsInteger;

      RId := PoisciRezervacijo(sqlAVSKLIC.AsString,sqlAVPLACNIK.AsString, 0, sqlAVVALUTA_ID.AsInteger, sqlAVZNESEK.AsFloat);

      if RId <> 0 then begin

        OK := ZapisiAvans(RId,sqlAVVALUTA_ID.AsInteger,sqlAVZNESEK.AsFloat,sqlAVDATUM_PLACILA.AsDateTime);

        if OK then begin
          dmsql.Exec('update EUVOZPLACIL set STATUS=2 '+
                                          ', REZERVACIJA_ID='+IntToStr(RId)+
                                          ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                          ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                     ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

          dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                                         AppGlob.Uporabnik,Now,
                                         'AUTO PRENOS AVANSA        -REZ:'+
                                         IntToStr(RId)+' -'+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+'  '+
                                         FormatFloat('###,###,##0.00',sqlAVZNESEK.AsFloat));
        end;
      end


           {RId := Rez_iz_sklica_placnika(sqlAVSKLIC.AsString,sqlAVPLACNIK.AsString);
           if RId <> 0 then begin
             OK := dmGlaveRezervacij.tblGlaveRezervacij.Locate('REZERVACIJA_ID', RId,[]);
             if OK then begin
               OK := ZnesekRezervacijeOK(0, RId, sqlAVVALUTA_ID.AsInteger,sqlAVZNESEK.AsFloat, ZB,ZN);
               if OK then begin
                 OK := ZapisiAvans(RId,sqlAVVALUTA_ID.AsInteger,sqlAVZNESEK.AsFloat);
                 if OK then begin
                   dmsql.Exec('update EUVOZPLACIL set STATUS=2 '+
                                                   ', REZERVACIJA_ID='+IntToStr(RId)+
                                                   ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                                   ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                              ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

                   dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                                                  AppGlob.Uporabnik,Now,
                                                  'AUTO PRENOS AVANSA        -REZ:'+
                                                  IntToStr(RId)+' -'+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+'  '+
                                                  FormatFloat('###,###,##0.00',sqlAVZNESEK.AsFloat));
                 end;
               end;
             end;

             if not OK then
               dmsql.Exec('update EUVOZPLACIL set STATUS=1 '+
                          ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
           end}


      else
        dmsql.Exec('update EUVOZPLACIL set STATUS=1 '+
                   ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

      sqlAV.Next;
    end;

    PostaviPregled;
    sqlAvansi.Locate('PLACILO_AI',Id1,[]);
  end;
end;

procedure TfrmAvansiTRR.btnRezervirajClick(Sender: TObject);
var
  Id1,RId, PId, Pogodba,Nosilec : LongInt;
  ZB,ZN : double;
  OK : boolean;

  procedure PoisciRezervacijoInPrenos;
  var
    Naziv : string;
  begin
    if ListaVsehRezervacij(0, RId, PId,Pogodba,Nosilec, Naziv) then begin
      if RId <> 0 then begin
        dmGlaveRezervacij.AktivnaRezerv := RId;
        dmGlaveRezervacij.tblGlaveRezervacij.Close;
        dmGlaveRezervacij.tblGlaveRezervacij.Open;

        OK := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=RId;
        if OK then begin

          OK := ZapisiAvans(RId,sqlAvansiVALUTA_ID.AsInteger,sqlAvansiZNESEK.AsFloat,sqlAvansiDATUM_PLACILA.AsDateTime);

          if OK then begin
            dmsql.Exec('update EUVOZPLACIL set STATUS=3 '+
                                            ', REZERVACIJA_ID='+IntToStr(RId)+
                                            ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                            ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                       ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

            dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                                           AppGlob.Uporabnik,Now,
                                           'ROÈNI PRENOS AVANSA        -REZ:'+
                                           IntToStr(RId)+' -'+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+'  '+
                                           FormatFloat('###,###,##0.00',sqlAvansiZNESEK.AsFloat));
          end
          else
            Application.MessageBox(PChar(PrevedenTekst('Prenos avansa v rezervacijo številka ')+IntToStr(RId)+PrevedenTekst(' ni uspel!')),
                                   PChar(PrevedenTekst('Napaka')),
                                   MB_ICONHAND+MB_OK);
        end;
      end;
    end;
  end;

begin
  if cbStatus.ItemIndex = 3 then Exit;

  Id1 := sqlAvansiPLACILO_AI.AsInteger;
  OK := false;
  if (sqlAvansiSTATUS.AsInteger in [0,1]) then begin

    RId := PoisciRezervacijo(sqlAvansiSKLIC.AsString, sqlAvansiPLACNIK.AsString, 1, sqlAvansiVALUTA_ID.AsInteger, sqlAvansiZNESEK.AsFloat);

    if RId <> 0 then begin

      OK := ZapisiAvans(RId,sqlAvansiVALUTA_ID.AsInteger,sqlAvansiZNESEK.AsFloat,sqlAvansiDATUM_PLACILA.AsDateTime);

      if OK then begin
        dmsql.Exec('update EUVOZPLACIL set STATUS=2 '+
                                        ', REZERVACIJA_ID='+IntToStr(RId)+
                                        ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                        ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                   ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

        dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                                       AppGlob.Uporabnik,Now,
                                       'AUTO PRENOS AVANSA        -REZ:'+
                                       IntToStr(RId)+' -'+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+'  '+
                                       FormatFloat('###,###,##0.00',sqlAvansiZNESEK.AsFloat));
      end
      else begin
        Application.MessageBox(PChar(PrevedenTekst('Prenos avansa v rezervacijo številka ')+IntToStr(RId)+PrevedenTekst(' ni uspel!')),
                               PChar(PrevedenTekst('Napaka')),
                               MB_ICONHAND+MB_OK);
        dmsql.Exec('update EUVOZPLACIL set STATUS=1 '+
                   ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
      end;
    end
    else begin
      SplosnaNapaka('Neprepoznavna rezervacija!');
      dmsql.Exec('update EUVOZPLACIL set STATUS=1 '+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
    end;

    if not OK then
      PoisciRezervacijoInPrenos;

    PostaviPregled;
    sqlAvansi.Locate('PLACILO_AI',Id1,[]);
  end
  else if (sqlAvansiSTATUS.AsInteger = 1) then begin

    PoisciRezervacijoInPrenos;

    PostaviPregled;
    sqlAvansi.Locate('PLACILO_AI',Id1,[]);
  end;
end;

procedure TfrmAvansiTRR.btnBrisanjeClick(Sender: TObject);
var
  Id1,RId,Pozic : LongInt;
  OK : boolean;
  Znes_str : string;
begin
  if cbStatus.ItemIndex = 3 then Exit;

  Id1 := sqlAvansiPLACILO_AI.AsInteger;

  if (sqlAvansiSTATUS.AsInteger > 0) AND
     (sqlAvansiREZERVACIJA_ID.AsInteger <> 0) then begin

    RId := sqlAvansiREZERVACIJA_ID.AsInteger;
    if RId <> 0 then begin
      dmGlaveRezervacij.AktivnaRezerv := RId;
      dmGlaveRezervacij.tblGlaveRezervacij.Close;
      dmGlaveRezervacij.tblGlaveRezervacij.Open;

      OK := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=RId;
      if OK then begin

        str(sqlAvansiZNESEK.AsFloat:13:2,Znes_str);

        dmSQL.Query('SELECT POZICIJA FROM RACUNI_PLACILA '+
                    ' WHERE REZERVACIJA_ID='+IntToStr(RId)+
                      ' AND RACUN_ID=0 AND RACUN_ZAP=0 '+
                      ' AND VALUTA_ID='+IntToStr(sqlAvansiVALUTA_ID.AsInteger)+
                      ' AND DEVIZNI_NETO_ZNESEK='+Znes_str, 'dbRecepc');

        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then begin
          Pozic := dmSQL.SQL.FieldByName('POZICIJA').AsInteger;

          if MessageDlg(PrevedenTekst('Potrdi brisanje avansa v znesku ')+Trim(FormatFloat('###,###,##0.00',sqlAvansiZNESEK.AsFloat))+
                        PrevedenTekst(' iz rezervacije številka ')+IntToStr(RId)+' - '+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString,
                        mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

            OK := PobrisiAvans(RId,Pozic);

            if OK then begin
              dmsql.Exec('update EUVOZPLACIL set STATUS=0, REZERVACIJA_ID=null, DATUM_UPDATE=null'+
                                            ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                         ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

              dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                                             AppGlob.Uporabnik,Now,
                                             'BRISANJE PRENEŠENEGA AVANSA        -REZ:'+
                                             IntToStr(RId)+' -'+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+'  '+
                                             FormatFloat('###,###,##0.00',sqlAvansiZNESEK.AsFloat));
            end
            else
              Application.MessageBox(PChar(PrevedenTekst('Prenos avansa v rezervacijo številka ')+IntToStr(RId)+PrevedenTekst(' ni uspel!')),
                                     PChar(PrevedenTekst('Napaka')),
                                     MB_ICONHAND+MB_OK);
          end;
        end
        else
          Application.MessageBox(PChar(PrevedenTekst('Avans v rezervaciji številka ')+IntToStr(RId)+PrevedenTekst(' ne obstaja!')),
                                 PChar(PrevedenTekst('Napaka')),
                                 MB_ICONHAND+MB_OK);

      end
      else
        Application.MessageBox(PChar(PrevedenTekst('Rezervacija številka ')+IntToStr(RId)+PrevedenTekst(' ne obstaja!')),
                               PChar(PrevedenTekst('Napaka')),
                               MB_ICONHAND+MB_OK);

    end;

    PostaviPregled;
    sqlAvansi.Locate('PLACILO_AI',Id1,[]);
  end;
end;

procedure TfrmAvansiTRR.btnVsebinaRezClick(Sender: TObject);
var
  Id1,RId : LongInt;
  OK : boolean;
begin
  OK := false;
  Id1 := sqlAvansiPLACILO_AI.AsInteger;

  if (sqlAvansiSTATUS.AsInteger > 0) AND
     (sqlAvansiREZERVACIJA_ID.AsInteger <> 0) then begin

    RId := sqlAvansiREZERVACIJA_ID.AsInteger;
    dmGlaveRezervacij.AktivnaRezerv := RId;
    dmGlaveRezervacij.tblGlaveRezervacij.Close;
    dmGlaveRezervacij.tblGlaveRezervacij.Open;

    OK := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=RId;
  end;

  if OK then begin
    dmGlaveRezervacij.IzNapotnice := false;
    dmGlaveRezervacij.TekociStatus := '';
    if dlgRezervacije.Spreminjanje then begin
      PostaviPregled;
      sqlAvansi.Locate('PLACILO_AI',Id1,[]);
    end;
  end;
end;

procedure TfrmAvansiTRR.btnSeznamRezClick(Sender: TObject);
var
  Id1 : LongInt;
begin
  Id1 := sqlAvansiPLACILO_AI.AsInteger;

  dmGlaveRezervacij.IzNapotnice := false;
  dmGlaveRezervacij.UpostevajOpcijo := False;
  dmGlaveRezervacij.TekociStatus := '';
  frmRezervacije.VnosRezervacij(RecpGlob.TekociObrat,True,True,1);

  PostaviPregled;
  sqlAvansi.Locate('PLACILO_AI',Id1,[]);
end;

procedure TfrmAvansiTRR.sqlAvansiCalcFields(DataSet: TDataSet);
begin
  case sqlAvansiSTATUS.AsInteger of
    1    :  sqlAvansiStats_opis.AsString := 'Nepovezan';
    2    :  sqlAvansiStats_opis.AsString := 'Automatski prenos';
    3    :  sqlAvansiStats_opis.AsString := 'Roèni prenos';
    4    :  sqlAvansiStats_opis.AsString := 'Neaktualno';
    5    :  sqlAvansiStats_opis.AsString := 'Izloèen';
    6    :  sqlAvansiStats_opis.AsString := 'V èakanju';
    else    sqlAvansiStats_opis.AsString := 'Odprt';
  end;
end;

procedure TfrmAvansiTRR.grdNapotTitleButtonClick(Sender: TObject;
  AFieldName: String);
var
  Id1 : LongInt;
begin
//  if AFieldName='Stats_opis' then Exit;

  Id1 := sqlAvansiPLACILO_AI.AsInteger;
  OrderBy := AFieldName;

  PostaviPregled;
  sqlAvansi.Locate('PLACILO_AI',Id1,[]);
end;

procedure TfrmAvansiTRR.grdNapotCalcTitleAttributes(Sender: TObject;
  AFieldName: String; AFont: TFont; ABrush: TBrush;
  var ATitleAlignment: TAlignment);
begin
  if AFieldName=OrderBy then
    AFont.Style := [fsBold]
  else
    AFont.Style := [];
end;

procedure TfrmAvansiTRR.SpeedButton1Click(Sender: TObject);
var
  Id1 : LongInt;
begin
  Id1 := sqlAvansiPLACILO_AI.AsInteger;

  if not (sqlAvansiSTATUS.AsInteger in [0,1,5]) then
    Exit;

  if (sqlAvansiSTATUS.AsInteger = 5) then begin
    if MessageDlg(PrevedenTekst('Aktiviranje avansa v seznama prejetih avansov? '),
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      dmsql.Exec('update EUVOZPLACIL set STATUS=0 '+
                                      ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                      ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
      PostaviPregled;
    end;
  end
  else begin
    if MessageDlg(PrevedenTekst('Izloèitev avansa iz seznama prejetih avansov? '),
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      dmsql.Exec('update EUVOZPLACIL set STATUS=5 '+
                                      ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                      ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
      PostaviPregled;
    end;
  end;
end;

procedure TfrmAvansiTRR.SpeedButton2Click(Sender: TObject);
var
  Id1 : LongInt;
begin
  Id1 := sqlAvansiPLACILO_AI.AsInteger;

  if not (sqlAvansiSTATUS.AsInteger in [0,1,6]) then
    Exit;

  if (sqlAvansiSTATUS.AsInteger = 6) then begin
    if MessageDlg(PrevedenTekst('Aktiviranje avansa? '),
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      dmsql.Exec('update EUVOZPLACIL set STATUS=0 '+
                                      ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                      ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
      PostaviPregled;
      sqlAvansi.Locate('PLACILO_AI',Id1,[]);
    end;
  end
  else begin
    pnlOpomba.Visible := true;
    edOpomba.Text := sqlAvansiOPOMBA.AsString;
//    pnlOpomba.Top :=
    ActiveControl := edOpomba;

{
    if MessageDlg(PrevedenTekst('Postavitev avansa v èakanje? '),
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      dmsql.Exec('update EUVOZPLACIL set STATUS=6 '+
                                      ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                      ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
      PostaviPregled;
      sqlAvansi.Locate('PLACILO_AI',Id1,[]);
    end;  }
  end;
end;

procedure TfrmAvansiTRR.BitBtn2Click(Sender: TObject);
var
  Id1 : LongInt;
begin
  Id1 := sqlAvansiPLACILO_AI.AsInteger;

  if MessageDlg(PrevedenTekst('Postavitev avansa v èakanje? '),
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

    dmsql.Exec('update EUVOZPLACIL set STATUS=6 '+
                                    ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                    ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                                    ', OPOMBA='+''''+edOpomba.Text+''''+
               ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
  end;

  ActiveControl := grdNapot;
//    PostaviPregled;
  sqlAvansi.Locate('PLACILO_AI',Id1,[]);
end;

procedure TfrmAvansiTRR.pnlOpombaExit(Sender: TObject);
begin
  pnlOpomba.Visible := false;
end;

end.
