unit FormNapotnice;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ExtCtrls, ComCtrls, DBCtrls, StdCtrls, Grids, DBGrids, Mask, wwdbedit, 
  Wwdotdot, Wwdbcomb, Buttons, Wwdbigrd, Wwdbgrid, Db, Wwdatsrc,
  wwdbdatetimepicker;

type
  TfrmNapotnice = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    pnlGlava: TPanel;
    Panel2: TPanel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
    rgOblika: TRadioGroup;
    Panel3: TPanel;
    btnCancel: TBitBtn;
    Label10: TLabel;
    grdNapot: TwwDBGrid;
    cbStatus: TComboBox;
    Label3: TLabel;
    Panel4: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    cbTipZdrav: TwwDBComboBox;
    Label13: TLabel;
    DatumOd: TwwDBDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    DatumDo: TwwDBDateTimePicker;
    Label19: TLabel;
    edKreditor: TEdit;
    NazivKreditor: TEdit;
    btnTiskaj: TBitBtn;
    btnRezerviraj: TSpeedButton;
    btnVsebinaRez: TSpeedButton;
    btnSeznamRez: TSpeedButton;
    Label4: TLabel;
    edStandard: TEdit;
    NazivStandard: TEdit;
    btnWord: TSpeedButton;
    btnZapri: TButton;
    procedure grdNapotKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdNapotEnter(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure edSobaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdNapotCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure grdNapotKeyPress(Sender: TObject; var Key: Char);
    procedure edKreditorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnRezervirajClick(Sender: TObject);
    procedure btnVsebinaRezClick(Sender: TObject);
    procedure btnSeznamRezClick(Sender: TObject);
    procedure edStandardKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnWordClick(Sender: TObject);
    procedure btnZapriClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    Kreditor : LongInt;
    Standard : string;
    procedure PostaviPregled;
    procedure ObdelajZapis;
  public
    { Public declarations }
    procedure Prikaz;
    procedure VpogledNapotnico(St:integer);
  end;

var
  frmNapotnice: TfrmNapotnice;

implementation

uses
  AppGlob, UnitListeREC, DataNapotnice, FormDodajNapotnico, FormIzpisNapotnic, 
  UnitKonvertSQL, Global_params, DataRezervacije, DialogRezervacije, RecpGlob, 
  DataSQL, FormRezervacije, DataKronologija, FormStylesRcp;

{$R *.DFM}

procedure TfrmNapotnice.PostaviPregled;
var TZ : string;
begin
  with dmNapotnice do begin
    sqlNapot_lista.Close;

    sqlNapot_lista.sql.Text := 'select * from NAPOTNICA ';

    sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text + ' where NAPOTNICA_ID >= 0';

    if RecpGlob.KontrolaPogOce_prm then begin
      if (Destinacija_prm<>-1) then
        sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text + ' and ( nvl(OCE_STRM_ID,0)='+IntToStr(Destinacija_prm)+ ' OR '+
                                                                    'nvl(OCE_STRM_ID,0)=0 OR '+
                                                                    '0='+ IntToStr(Destinacija_prm)+') '
      else
        sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text + ' and OCE_STRM_ID= '+ IntToStr(RecpGlob.OceObrat);
    end;

    if DatumOd.Date <> 0 then
      sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text + ' and DAT_PREJEM >= '+FormatSQLDate(DatumOd.Date);

    if DatumDo.Date <> 0 then
      sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text + ' and DAT_PREJEM <= '+FormatSQLDate(DatumDo.Date);

    if cbStatus.ItemIndex < (cbStatus.Items.Count -1) then begin
      sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text + ' and STATUS = '+#39+IntToStr(cbStatus.ItemIndex)+#39;
    end;

    if cbTipZdrav.ItemIndex < (cbTipZdrav.Items.Count -1) then begin
      case cbTipZdrav.ItemIndex of
        0 : TZ := 'N';
        1 : TZ := 'D';
        2 : TZ := 'A';
        3 : TZ := 'Z';
      end;
      sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text + ' and ZZZS_ZDRAV = '+#39+TZ+#39;
    end;

    if (Standard<>'') then
      sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text + ' and STANDARD = '+#39+Standard+#39;

    if (Kreditor<>0) then
      sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text + ' and PARTNER_ID = '+IntToStr(Kreditor);

    case rgOblika.ItemIndex of
      0 :  sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text +
                                         ' ORDER BY NAPOTNICA_ID desc';
      1 :  sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text +
                                         ' ORDER BY NAZIV_OSEBA';
      2 :  sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text +
                                         ' ORDER BY DAT_PREJEM';
      3 :  sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text +
                                         ' ORDER BY DAT_IZDAJE';
      4 :  sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text +
                                         ' ORDER BY DAT_VELJAV';
      5 :  sqlNapot_lista.sql.Text := sqlNapot_lista.sql.Text +
                                         ' ORDER BY ZZZS_ZDRAV, NAPOTNICA_ID desc';
    end;

    sqlNapot_lista.SQL.Text := KonvertSQL.Prevedi_SQL(sqlNapot_lista.SQL.Text);
    sqlNapot_lista.Open;
  end;
end;

procedure TfrmNapotnice.VpogledNapotnico(St:integer);
begin
  with dmNapotnice do begin
    frmDodajNapotnico.Operacija := 2;
    AktivnaNapotnica := St;
    sqlNapotnice.Close;
    sqlNapotnice.Open;
    frmDodajNapotnico.ScrollBox1.Enabled := false;
    frmDodajNapotnico.ShowModal;
    frmDodajNapotnico.ScrollBox1.Enabled := true;
  end;
end;

procedure TfrmNapotnice.Prikaz;
begin
  edtSearch.Text := '';

  cbStatus.ItemIndex := cbStatus.Items.Count - 1;
  cbTipZdrav.ItemIndex := cbTipZdrav.Items.Count - 1;

  Standard := '';
  edStandard.Text := '';
  NazivStandard.Text := '';

  Kreditor := 0;
  edKreditor.Text := '';
  NazivKreditor.Text := '';

  rgOblika.ItemIndex := 0;

//  if ActiveControl <> grdNapot then
//    PostaviPregled
//  else
//    ActiveControl := grdNapot;

  if not btnCancel.Enabled then
     Show
   else
     ShowModal;

end;

procedure TfrmNapotnice.grdNapotKeyDown(Sender: TObject;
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

procedure TfrmNapotnice.grdNapotEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmNapotnice.ObdelajZapis;
var
  Id1 : LongInt;
begin
  with dmNapotnice do begin

    if frmDodajNapotnico.ShowModal = mrOK then begin

      if dmNapotnice.sqlNapotnice.State=dsInsert then
        dmKronologija.gdpr_napotnica(AppGlob.Uporabnik, dmNapotnice.sqlNapotniceNAPOTNICA_ID.AsInteger, 1, 'HIS', c_gdrp_gost);

      sqlNapotnice.Post;

      Id1 := sqlNapotniceNAPOTNICA_ID.AsInteger;
      sqlNapotnice.Close;

      PostaviPregled;
      sqlNapot_lista.Locate('NAPOTNICA_ID',Id1,[]);
    end
    else begin
      sqlNapotnice.Cancel;
      sqlNapotnice.Close;
    end;
  end;
end;

procedure TfrmNapotnice.btnNoviClick(Sender: TObject);
begin
  with dmNapotnice do begin
    frmDodajNapotnico.Operacija := 0;
    AktivnaNapotnica := 0{sqlNapot_listaNAPOTNICA_ID.AsInteger};
    sqlNapotnice.Close;
    sqlNapotnice.Open;
    sqlNapotnice.Insert;

    ObdelajZapis;
  end;
end;

procedure TfrmNapotnice.btnBrisanjeClick(Sender: TObject);
begin
  with dmNapotnice do
    if not (sqlNapot_lista.BOF AND sqlNapot_lista.EOF) then begin
      AktivnaNapotnica := sqlNapot_listaNAPOTNICA_ID.AsInteger;
      sqlNapotnice.Close;
      sqlNapotnice.Open;
      if not (sqlNapotnice.BOF AND sqlNapotnice.EOF) then begin
        SplosnoBrisanje(sqlNapotnice, 'Potrdi brisanje vrstice!');
        sqlNapotnice.Close;
        PostaviPregled;
      end;
    end;
end;

procedure TfrmNapotnice.btnSpremembaClick(Sender: TObject);
begin
  with dmNapotnice do
    if not (sqlNapot_lista.BOF AND sqlNapot_lista.EOF) then begin
      frmDodajNapotnico.Operacija := 1;
      AktivnaNapotnica := sqlNapot_listaNAPOTNICA_ID.AsInteger;
      sqlNapotnice.Close;
      sqlNapotnice.Open;
      sqlNapotnice.Edit;
      ObdelajZapis;
    end
    else begin
      btnNoviClick(Sender);
    end;
end;

procedure TfrmNapotnice.edSobaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Soba,Tip,status : integer;
begin
  with dmNapotnice do
  {  case key of
      VK_F2 : if ListaVsehSob(TekociObrat,Soba,Tip,status) then begin
                TekocaSoba := Soba;
                edSoba.Text := IntToStr(TekocaSoba);
              end;
    end; }
end;

procedure TfrmNapotnice.grdNapotCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if dmNapotnice.sqlNapot_listaSTATUS.AsString = '1' then
    AFont.Color := clRed
  else if dmNapotnice.sqlNapot_listaSTATUS.AsString = '2' then
    AFont.Color := clGreen;
end;

procedure TfrmNapotnice.grdNapotKeyPress(Sender: TObject; var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    if IsNumber(Niz) then
      {Result := }dmNapotnice.sqlNapot_lista.Locate('NAPOTNICA_ID',StrToInt(Niz),[])
    else
      Result := dmNapotnice.sqlNapot_lista.Locate('NAZIV_OSEBA',Niz,[loPartialKey]);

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

procedure TfrmNapotnice.edKreditorKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(Sif,Naz) then begin
                  Kreditor := Sif;
                  edKreditor.Text := IntToStr(Sif);
                  NazivKreditor.Text := Naz;
                end;
    VK_BACK   : begin
                  Kreditor := 0;
                  edKreditor.Text := '';
                  NazivKreditor.Text := '';
                end;
  end;
end;

procedure TfrmNapotnice.btnTiskajClick(Sender: TObject);
begin
  try
    if frmIzpisNapotnic = nil then begin
      frmIzpisNapotnic:=TfrmIzpisNapotnic.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIzpisNapotnic');
      Prevedi_formo(14, frmIzpisNapotnic);
    end;

    TiskajNapotnice;
  finally
    frmIzpisNapotnic.Free;
    frmIzpisNapotnic:=Nil;
  end;
end;

procedure TfrmNapotnice.btnRezervirajClick(Sender: TObject);
var
  Id1 : LongInt;
begin
  Id1 := dmNapotnice.sqlNapot_listaNAPOTNICA_ID.AsInteger;

  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      IzNapotnice := true;
      TekociObrat := RecpGlob.TekociObrat;
      TekociStatus := 'Z';
    end;
//  if(RezervacijeNovaForma_prm) then
//  begin
//    if dlgRezervacijeNovo.Dodajanje then
//    begin
//      dmsql.Exec('update NAPOTNICA set STATUS='+#39+'1'+#39+
//                 ' where NAPOTNICA_ID='+IntToStr(Id1), 'dbRecepc');
//    end;
//  end
//  else
//  begin
    if dlgRezervacije.Dodajanje then
    begin
      dmsql.Exec('update NAPOTNICA set STATUS='+#39+'1'+#39+
                 ' where NAPOTNICA_ID='+IntToStr(Id1), 'dbRecepc');
    end;
//  end;

  PostaviPregled;
  dmNapotnice.sqlNapot_lista.Locate('NAPOTNICA_ID',Id1,[]);
end;

procedure TfrmNapotnice.btnVsebinaRezClick(Sender: TObject);
var
  Id1,RId : LongInt;
  OK : boolean;
begin
  OK := false;
  Id1 := dmNapotnice.sqlNapot_listaNAPOTNICA_ID.AsInteger;

  if (dmNapotnice.sqlNapot_listaSTATUS.AsString='1') OR
     (dmNapotnice.sqlNapot_listaRezervacija.AsString<>'') then begin
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select distinct REZERVACIJA.REZERVACIJA_ID '+
                'from REZERVACIJA, REZERV_DOLOCILA '+
                'where REZERVACIJA.REZERVACIJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID '+
                 ' and nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                 ' and REZERVACIJA.NAS_ZNAK='+#39+IntToStr(Id1)+#39),'dbRecepc');

    if not dmSQL.Prazno then begin
      RId := dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger;

      dmGlaveRezervacij.AktivnaRezerv := RId;
      dmGlaveRezervacij.tblGlaveRezervacij.Close;
      dmGlaveRezervacij.tblGlaveRezervacij.Open;

      OK := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=RId;
    end;
  end;

  if OK then begin
    dmGlaveRezervacij.IzNapotnice := true;
    dmGlaveRezervacij.TekociStatus := 'Z';
//    if(RezervacijeNovaForma_prm) then
//    begin
//      if dlgRezervacijeNovo.Spreminjanje then
//      begin
//        PostaviPregled;
//        dmNapotnice.sqlNapot_lista.Locate('NAPOTNICA_ID',Id1,[]);
//      end;
//    end
//    else
//    begin
      if dlgRezervacije.Spreminjanje then
      begin
        PostaviPregled;
        dmNapotnice.sqlNapot_lista.Locate('NAPOTNICA_ID',Id1,[]);
      end;
//    end;
  end

  else begin
    with dmGlaveRezervacij do
      begin
        IzPogodbe := False;
        IzNapotnice := true;
        TekociObrat := RecpGlob.TekociObrat;
        TekociStatus := 'Z';
      end;

//    if(RezervacijeNovaForma_prm) then
//    begin
//      if dlgRezervacijeNovo.Dodajanje then
//      begin
//        dmsql.Exec('update NAPOTNICA set STATUS='+#39+'1'+#39+
//                   ' where NAPOTNICA_ID='+IntToStr(Id1), 'dbRecepc');
//
//        PostaviPregled;
//        dmNapotnice.sqlNapot_lista.Locate('NAPOTNICA_ID',Id1,[]);
//      end;
//    end
//    else
//    begin
      if dlgRezervacije.Dodajanje then
      begin
        dmsql.Exec('update NAPOTNICA set STATUS='+#39+'1'+#39+
                   ' where NAPOTNICA_ID='+IntToStr(Id1), 'dbRecepc');

        PostaviPregled;
        dmNapotnice.sqlNapot_lista.Locate('NAPOTNICA_ID',Id1,[]);
      end;
//    end;
  end;
end;

procedure TfrmNapotnice.btnSeznamRezClick(Sender: TObject);
var
  Id1 : LongInt;
begin
  Id1 := dmNapotnice.sqlNapot_listaNAPOTNICA_ID.AsInteger;

  dmGlaveRezervacij.IzNapotnice := true;
  dmGlaveRezervacij.UpostevajOpcijo := False;
  dmGlaveRezervacij.TekociStatus := 'Z';
  frmRezervacije.VnosRezervacij(RecpGlob.TekociObrat,True,False,2);
  frmRezervacije.ShowModal;

  PostaviPregled;
  dmNapotnice.sqlNapot_lista.Locate('NAPOTNICA_ID',Id1,[]);
end;

procedure TfrmNapotnice.edStandardKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra,naziv:string;
begin
  case Key of
    VK_F2     : if ListaZDR_Standard(sifra,naziv) then begin
                  Standard := sifra;
                  edStandard.Text := sifra;
                  NazivStandard.Text := Naziv;
                end;
    VK_BACK   : begin
                  Standard := '';
                  edStandard.Text := '';
                  NazivStandard.Text := '';
                end;
  end;
end;

procedure TfrmNapotnice.btnWordClick(Sender: TObject);
begin
  dmNapotnice.IzpisNapotVWord;
end;

procedure TfrmNapotnice.btnZapriClick(Sender: TObject);
begin
self.Close;
end;

procedure TfrmNapotnice.FormKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
begin
  if key=vk_escape then begin
    Close;
    Key := 0;
  end;
end;

procedure TfrmNapotnice.FormShow(Sender: TObject);
begin
  if ActiveControl <> grdNapot then
    PostaviPregled
  else
    ActiveControl := grdNapot;
end;

end.
