unit FormBlokirane;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls, ComCtrls, DBCtrls, StdCtrls, Grids, DBGrids, Mask, 
  wwdbedit, Wwdotdot, Wwdbcomb, Buttons, Wwdbigrd, Wwdbgrid, Db, Wwdatsrc, 
  wwdbdatetimepicker;

type
  TfrmBlokirane = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    pnlGlava: TPanel;
    Panel2: TPanel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
    Panel3: TPanel;
    BitBtn1: TBitBtn;
    grdNapot: TwwDBGrid;
    Panel4: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    DatumOd: TwwDBDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    DatumDo: TwwDBDateTimePicker;
    btnTiskaj: TBitBtn;
    Label7: TLabel;
    cbObrat: TComboBox;
    Label6: TLabel;
    rgPrikaz: TRadioGroup;
    rgBlok: TRadioGroup;
    procedure grdNapotKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdNapotEnter(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure edSobaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdNapotKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure grdNapotCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure FormShow(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    Kreditor : LongInt;
    FObrat : Integer;
    procedure PostaviPregled;
    procedure ObdelajZapis;
  public
    { Public declarations }
    procedure Prikaz;
    procedure Blokada_NovaSoba(soba : integer);
    property Obrat : Integer read FObrat write FObrat;
  end;

var
  frmBlokirane: TfrmBlokirane;

implementation

uses
  AppGlob, UnitListeREC, UnitKonvertSQL, Global_params, DataRezervacije, 
  DialogRezervacije, RecpGlob, DataSQL, FormRezervacije, DataBlokirane, 
  FormDodajBlokirano, FormQR_Blokirane, FormIzbiraProstora, FormStylesRcp;

{$R *.DFM}

procedure TfrmBlokirane.PostaviPregled;
{const
  StavekAll =
    'select * from ( '+
    'select BLOKIRANE_SOBE.PROSTOR_ID,BLOKIRANE_SOBE.DATUM_ZAC,BLOKIRANE_SOBE.DATUM_KON, '+
    '           BLOKIRANE_SOBE.NAZIV_OSEBA as Naziv_dol,'' as Naziv_sob, -2.0 as REZERVACIJA_ID,BLOKIRANE_SOBE.OPOMBA '+
    'from BLOKIRANE_SOBE '+
    'where BLOKIRANE_SOBE.OBRAT_ID = :Obrat '+
    '  and BLOKIRANE_SOBE.DATUM_ZAC >= :Danes '+
    'union all '+
    'select REZERV_PROSTORI.PROSTOR_ID,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, '+
    '       REZERV_DOLOCILA.NAZIV_OSEBA as Naziv_dol,REZERV_PROSTORI.NAZIV_OSEBA as Naziv_sob, '+
    '       REZERV_PROSTORI.REZERVACIJA_ID,REZERV_DOLOCILA.OPOMBA '+
    'from REZERV_PROSTORI,REZERV_DOLOCILA '+
    'where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
    '  and REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID '+
    '  and nvl(REZERV_DOLOCILA.STATUS,' ') <> 'S' '+
    '  and REZERV_PROSTORI.KOLIKO_OSEB>REZERV_PROSTORI.KORISTI_OSEB '+
    '  and REZERV_DOLOCILA.DATUM_ZAC >= :Danes '+
    '  and REZERV_DOLOCILA.OBRAT_ID = :Obrat '+
    'union all '+
    'select PREMESTITEV.PROSTOR_ID,PREMESTITEV.DAT_ZAC as DATUM_ZAC,PREMESTITEV.DAT_KON as DATUM_KON, '+
    '       GOST.NAZIV as Naziv_dol,'' as Naziv_sob, -1.0 as REZERVACIJA_ID, PRIJAVA.OPOMBA '+
    'from PREMESTITEV, PRIJAVA, GOST '+
    'where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
    '  and PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID '+
    '  and PRIJAVA.GOST_ID = GOST.GOST_ID '+
    '  and PREMESTITEV.PRIJAVLJEN = 'D' '+
    '  and PREMESTITEV.STATUS = 'B' '+
    '  and PREMESTITEV.VRSTA_STORITVE = 3 '+
    '  and PREMESTITEV.OBRAT_ID = :Obrat '+
    '  and PREMESTITEV.DAT_ZAC > :Danes '+
    ') B '+
    'order by PROSTOR_ID,DATUM_ZAC'; }


var Stavek : string;
begin
  with dmBlokirane do begin

    if rgBlok.ItemIndex = 0 then begin
      sqlBlok_lista.Close;
      Stavek := 'select BLOKIRANE_SOBE.PROSTOR_ID,BLOKIRANE_SOBE.DATUM_ZAC,BLOKIRANE_SOBE.DATUM_KON, '+
                       'BLOKIRANE_SOBE.NAZIV_OSEBA as Naziv_dol,''                                                  '' as Naziv_sob, '+
                       'BLOKIRANE_SOBE.OPOMBA as OPOMBA, -2.0 as REZERVACIJA_ID, BLOKIRANE_SOBE.BLOKIRANA_AI '+
                'from BLOKIRANE_SOBE '+
                'where BLOKIRANE_SOBE.OBRAT_ID = '+IntToStr(dmBlokirane.TekociObrat);

      if rgPrikaz.ItemIndex = 0 then
        Stavek := Stavek + ' and ((BLOKIRANE_SOBE.OBLIKA=0 AND BLOKIRANE_SOBE.DATUM_ZAC >= '+FormatSQLDate(Date) + ') OR '+
                                 '(BLOKIRANE_SOBE.OBLIKA=1 AND BLOKIRANE_SOBE.DATUM_KON > '+FormatSQLDate(Date) + '))';

      if DatumOd.Date <> 0 then
        Stavek := Stavek + ' and ((BLOKIRANE_SOBE.OBLIKA=0 AND BLOKIRANE_SOBE.DATUM_ZAC >= '+FormatSQLDate(DatumOd.Date) + ') OR '+
                                 '(BLOKIRANE_SOBE.OBLIKA=1 AND BLOKIRANE_SOBE.DATUM_KON > '+FormatSQLDate(DatumOd.Date) + '))';

      if DatumDo.Date <> 0 then
        Stavek := Stavek + ' and BLOKIRANE_SOBE.DATUM_ZAC <= '+FormatSQLDate(DatumDo.Date);


      Stavek := Stavek + ' order by PROSTOR_ID,DATUM_ZAC';
      sqlBlok_lista.SQL.Text := Stavek;
      sqlBlok_lista.Open;
    end

    else begin
      sqlBlok_lista.Close;
      Stavek := 'select PROSTOR_ID, DATUM_ZAC, DATUM_KON, '+
                       'Naziv_dol, '+
                       'Naziv_sob, '+
                       'OPOMBA, '+
                       'REZERVACIJA_ID, BLOKIRANA_AI '+
                 ' from ( '+
                'select BLOKIRANE_SOBE.PROSTOR_ID,BLOKIRANE_SOBE.DATUM_ZAC,BLOKIRANE_SOBE.DATUM_KON, '+
                       'BLOKIRANE_SOBE.NAZIV_OSEBA as Naziv_dol,'''' as Naziv_sob, '+
                       'BLOKIRANE_SOBE.OPOMBA, -2.0 as REZERVACIJA_ID, BLOKIRANE_SOBE.BLOKIRANA_AI '+
                'from BLOKIRANE_SOBE '+
                'where BLOKIRANE_SOBE.OBRAT_ID = '+IntToStr(dmBlokirane.TekociObrat);

      if rgPrikaz.ItemIndex = 0 then
        Stavek := Stavek + ' and BLOKIRANE_SOBE.DATUM_ZAC >= '+FormatSQLDate(Date);

      if DatumOd.Date <> 0 then
        Stavek := Stavek + ' and BLOKIRANE_SOBE.DATUM_ZAC >= '+FormatSQLDate(DatumOd.Date);

      if DatumDo.Date <> 0 then
        Stavek := Stavek + ' and BLOKIRANE_SOBE.DATUM_ZAC <= '+FormatSQLDate(DatumDo.Date);

      Stavek := Stavek + ' union all '+
                'select REZERV_PROSTORI.PROSTOR_ID,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, '+
                       'REZERV_DOLOCILA.NAZIV_OSEBA as Naziv_dol,REZERV_PROSTORI.NAZIV_OSEBA as Naziv_sob, '+
                       'substr(REZERV_DOLOCILA.OPOMBA,1,150) OPOMBA,  REZERV_PROSTORI.REZERVACIJA_ID, 0.0 as BLOKIRANA_AI '+
                'from REZERV_PROSTORI,REZERV_DOLOCILA '+
                'where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                '  and REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID '+
                '  and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''''+
                '  and REZERV_PROSTORI.KOLIKO_OSEB>REZERV_PROSTORI.KORISTI_OSEB '+
                '  and REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(dmBlokirane.TekociObrat);

      if rgPrikaz.ItemIndex = 0 then
        Stavek := Stavek + ' and REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(Date);

      if DatumOd.Date <> 0 then
        Stavek := Stavek + ' and REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(DatumOd.Date);

      if DatumDo.Date <> 0 then
        Stavek := Stavek + ' and REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(DatumDo.Date);

      Stavek := Stavek + ' union all '+
                'select PREMESTITEV.PROSTOR_ID,PREMESTITEV.DAT_ZAC as DATUM_ZAC,PREMESTITEV.DAT_KON as DATUM_KON, '+
                       'GOST.NAZIV as Naziv_dol,'''' as Naziv_sob, '+
                       'substr(PRIJAVA.OPOMBA,1,150) OPOMBA,-1.0 as REZERVACIJA_ID, 0.0 as BLOKIRANA_AI '+
                'from PREMESTITEV, PRIJAVA, GOST '+
                'where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
                '  and PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID '+
                '  and PRIJAVA.GOST_ID = GOST.GOST_ID '+
                '  and PREMESTITEV.PRIJAVLJEN = '''+'D'+''''+
                '  and PREMESTITEV.STATUS = '''+'B'+''''+
                '  and PREMESTITEV.VRSTA_STORITVE = 3 '+
                '  and PREMESTITEV.OBRAT_ID = '+IntToStr(dmBlokirane.TekociObrat);

      if rgPrikaz.ItemIndex = 0 then
        Stavek := Stavek + ' and PREMESTITEV.DAT_ZAC >= '+FormatSQLDate(Date);

      if DatumOd.Date <> 0 then
        Stavek := Stavek + ' and PREMESTITEV.DAT_ZAC >= '+FormatSQLDate(DatumOd.Date);

      if DatumDo.Date <> 0 then
        Stavek := Stavek + ' and PREMESTITEV.DAT_ZAC <= '+FormatSQLDate(DatumDo.Date);

      Stavek := Stavek + ') B '+
                         'order by PROSTOR_ID,DATUM_ZAC';

      {sqlBlok_lista.paramByName('Obrat').AsInteger:=dmBlokirane.TekociObrat;
      sqlBlok_lista.paramByName('Danes').AsDateTime:=Date;}
      sqlBlok_lista.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);
      sqlBlok_lista.Open;
    end;


    {
          if rgPrikaz.ItemIndex = 0 then begin

    sqlBlok_lista.sql.Text := 'select * from BLOKIRANE_SOBE ';

    sqlBlok_lista.sql.Text := sqlBlok_lista.sql.Text + ' where BLOKIRANA_AI >= 0';

    if DatumOd.Date <> 0 then
      sqlBlok_lista.sql.Text := sqlBlok_lista.sql.Text + ' and DATUM_ZAC >= '+FormatSQLDate(DatumOd.Date);

    if DatumDo.Date <> 0 then
      sqlBlok_lista.sql.Text := sqlBlok_lista.sql.Text + ' and DATUM_KON <= '+FormatSQLDate(DatumDo.Date);

    if cbStatus.ItemIndex < (cbStatus.Items.Count -1) then begin
      sqlBlok_lista.sql.Text := sqlBlok_lista.sql.Text + ' and STATUS = '+#39+IntToStr(cbStatus.ItemIndex)+#39;
    end;

    sqlBlok_lista.sql.Text := sqlBlok_lista.sql.Text + ' ORDER BY PROSTOR_ID,DATUM_ZAC';}

  end;
end;

procedure TfrmBlokirane.Prikaz;
begin
  edtSearch.Text := '';

  rgBlok.ItemIndex := 0;
  rgPrikaz.ItemIndex := 0;
  dmBlokirane.sqlBlok_lista.Close;

  ActiveControl := rgBlok;
  {if ActiveControl <> grdNapot then}
    PostaviPregled;
  {else
    ActiveControl := grdNapot;}

  ShowModal;

end;

procedure TfrmBlokirane.Blokada_NovaSoba(soba : integer);
var Tip,status,nadstropje:integer;
    Lega : string;
begin
  edtSearch.Text := '';

  rgBlok.ItemIndex := 0;
  rgPrikaz.ItemIndex := 0;
  dmBlokirane.sqlBlok_lista.Close;

  ActiveControl := rgBlok;
  PostaviPregled;

  with dmBlokirane do begin
    frmDodajBlokirano.Operacija := 0;
    AktivnaBlokirana := 0{sqlBlok_listaNAPOTNICA_ID.AsInteger};
    sqlBlokirane.Close;
    sqlBlokirane.Open;
    sqlBlokirane.Insert;

    if SobaObstaja(dmBlokirane.sqlBlokiraneOBRAT_ID.AsInteger,0, soba,
                   Tip,status,nadstropje,Lega) then begin
      sqlBlokiranePROSTOR_ID.AsInteger := soba;
      sqlBlokiraneTIP_PROSTOR_ID.AsInteger:=Tip;
    end;

    ObdelajZapis;
  end;
end;


procedure TfrmBlokirane.grdNapotKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_Delete : begin
                  Key := 0;
                  btnBrisanjeClick(Sender);
                end;
    VK_Insert : begin
                  Key := 0;
                  btnNoviClick(Sender);
                end;
    VK_RETURN : begin
                  Key := 0;
                  btnSpremembaClick(Sender);
                end;
  end;
end;

procedure TfrmBlokirane.grdNapotEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmBlokirane.ObdelajZapis;
var
  Id1, SobaOsn : LongInt;
  Novi : boolean;

  procedure ObdelajIzSeznama;
  var
    i : integer;
    Obr : LongInt;
    D1, D2 : TDateTime;
    G_id : Double;
    Naz, Opom, Oblika : string;
  begin
    with dmBlokirane do begin
      Obr := sqlBlokiraneOBRAT_ID.AsInteger ;
      D1  := sqlBlokiraneDATUM_ZAC.AsDateTime;
      D2  := sqlBlokiraneDATUM_KON.AsDateTime;
      G_id:= sqlBlokiraneGOST_ID.Value;
      Naz := sqlBlokiraneNAZIV_OSEBA.AsString;
      Opom:= sqlBlokiraneOPOMBA.AsString;
      Oblika:= sqlBlokiraneOBLIKA.AsString;

      with frmIzbiraProstora.DBGrid1, frmIzbiraProstora.DBGrid1.datasource.dataset do begin
        if SelectedList.Count > 0 then begin
          DisableControls;
          for i:= 0 to SelectedList.Count-1 do begin
            GotoBookmark(SelectedList.items[i]);

            if frmIzbiraProstora.sqlProstori.FieldByName('PROSTOR_ID').AsInteger <> SobaOsn then begin
              sqlBlokirane.Insert;

              sqlBlokirane['OBRAT_ID'] := Obr;
              sqlBlokirane['DATUM_ZAC'] := D1;
              sqlBlokirane['DATUM_KON'] := D2;

              sqlBlokirane['TIP_PROSTOR_ID'] := frmIzbiraProstora.sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger;
              sqlBlokirane['PROSTOR_ID'] := frmIzbiraProstora.sqlProstori.FieldByName('PROSTOR_ID').AsInteger;
              if G_id <> 0 then
                sqlBlokirane['GOST_ID'] := G_id;
              sqlBlokirane['NAZIV_OSEBA'] := Naz;
              sqlBlokirane['OPOMBA'] := Opom;
              sqlBlokirane['OBLIKA'] := Oblika;

              sqlBlokirane.Post;
            end;
            //  Freebookmark(SelectedList.items[i]);
          end;
          SelectedList.clear;
          EnableControls;
          frmIzbiraProstora.sqlProstori.Close;
        end;
      end;
    end;
  end;

begin
  with dmBlokirane do begin

    if frmDodajBlokirano.ShowModal = mrOK then begin
      Novi := sqlBlokirane.State = dsInsert;
      SobaOsn := sqlBlokiranePROSTOR_ID.AsInteger;
      sqlBlokirane.Post;

      Id1 := sqlBlokiraneBLOKIRANA_AI.AsInteger;

      if Novi then
        ObdelajIzSeznama;

      sqlBlokirane.Close;

      PostaviPregled;
      sqlBlok_lista.Locate('BLOKIRANA_AI',Id1,[]);
    end
    else begin
      sqlBlokirane.Cancel;
      sqlBlokirane.Close;
      with frmIzbiraProstora.DBGrid1, frmIzbiraProstora.DBGrid1.datasource.dataset do begin
        if SelectedList.Count > 0 then
          SelectedList.clear;
        frmIzbiraProstora.sqlProstori.Close;
      end;
    end;
  end;
end;

procedure TfrmBlokirane.btnNoviClick(Sender: TObject);
begin
  with dmBlokirane do begin
    frmDodajBlokirano.Operacija := 0;
    AktivnaBlokirana := 0{sqlBlok_listaNAPOTNICA_ID.AsInteger};
    sqlBlokirane.Close;
    sqlBlokirane.Open;
    sqlBlokirane.Insert;

    ObdelajZapis;
  end;
end;

procedure TfrmBlokirane.btnBrisanjeClick(Sender: TObject);
begin
  with dmBlokirane do
    if btnBrisanje.Enabled AND (not (sqlBlok_lista.BOF AND sqlBlok_lista.EOF)) then begin
      AktivnaBlokirana := sqlBlok_listaBLOKIRANA_AI.AsInteger;
      sqlBlokirane.Close;
      sqlBlokirane.Open;
      if not (sqlBlokirane.BOF AND sqlBlokirane.EOF) then begin
        SplosnoBrisanje(sqlBlokirane, 'Potrdi brisanje vrstice!');
        sqlBlokirane.Close;
        PostaviPregled;
      end;
    end;
end;

procedure TfrmBlokirane.btnSpremembaClick(Sender: TObject);
begin
  with dmBlokirane do
    if btnSprememba.Enabled AND (dmBlokirane.sqlBlok_listaBLOKIRANA_AI.AsInteger > 1) then begin
      if not (sqlBlok_lista.BOF AND sqlBlok_lista.EOF) then begin
        frmDodajBlokirano.Operacija := 1;
        AktivnaBlokirana := sqlBlok_listaBLOKIRANA_AI.AsInteger;
        sqlBlokirane.Close;
        sqlBlokirane.Open;
        sqlBlokirane.Edit;
        ObdelajZapis;
      end
      else begin
        btnNoviClick(Sender);
      end;
    end;
end;

procedure TfrmBlokirane.edSobaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Soba,Tip,status : integer;
begin
  with dmBlokirane do
  {  case key of
      VK_F2 : if ListaVsehSob(TekociObrat,Soba,Tip,status) then begin
                TekocaSoba := Soba;
                edSoba.Text := IntToStr(TekocaSoba);
              end;
    end; }
end;

procedure TfrmBlokirane.grdNapotKeyPress(Sender: TObject; var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    if IsNumber(Niz) then
      {Result := }dmBlokirane.sqlBlok_lista.Locate('PROSTOR_ID',StrToInt(Niz),[])
    else
      Result := dmBlokirane.sqlBlok_lista.Locate('NAZIV_DOL',Niz,[loPartialKey]);
      {Result := dmBlokirane.sqlBlok_lista.Locate('NAZIV_OSEBA',Niz,[loPartialKey]);}

  end;

begin
//  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
  if Key <> #8 then begin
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

procedure TfrmBlokirane.FormCreate(Sender: TObject);
begin
  with cbObrat do
    begin
      Items.Assign(SeznamObratov);
      ItemIndex := PozicijaObrata(RecpGlob.TekociObrat);
      dmBlokirane.TekociObrat := RecpGlob.TekociObrat;
    end;
end;

procedure TfrmBlokirane.cbObratChange(Sender: TObject);
begin
  try
    dmBlokirane.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;

procedure TfrmBlokirane.grdNapotCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if dmBlokirane.sqlBlok_listaBLOKIRANA_AI.AsInteger < 1 then
    AFont.Color := clGray;
end;

procedure TfrmBlokirane.FormShow(Sender: TObject);
begin
  btnBrisanje.Enabled := Glob_Blokirana_delete;
  btnSprememba.Enabled := Glob_Blokirana_update;
  ActiveControl := rgBlok;
end;

procedure TfrmBlokirane.btnTiskajClick(Sender: TObject);
begin
    try
      if QRBlokirane = nil then begin
        QRBlokirane:=TQRBlokirane.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRBlokirane');
        Prevedi_formo(16, QRBlokirane);
      end;

      TiskajBlokiraneSobe;
    finally
      QRBlokirane.Free;
      QRBlokirane:=Nil;
    end;
end;

procedure TfrmBlokirane.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  dmBlokirane.sqlBlok_lista.Close;
  dmBlokirane.sqlBlokirane.Close;
end;

end.
