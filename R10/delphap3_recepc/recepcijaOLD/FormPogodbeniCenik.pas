unit FormPogodbeniCenik;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Buttons, StdCtrls, ExtCtrls, ComCtrls, Grids, DBGrids, DB, Wwquery, 
  wwdblook, wwdbdatetimepicker, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmPogodbeniCenik = class(TForm)
    DBGrid1: TDBGrid;
    StatusBar1: TStatusBar;
    Panel3: TPanel;
    pnlIzbira: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label15: TLabel;
    rgDrzava: TRadioGroup;
    cmbDrzava: TwwDBLookupCombo;
    sqlDrzava: TFDQuery;
    sqlDrzavaNAZIV: TStringField;
    sqlDrzavaOZNAKA: TStringField;
    sqlDrzavaDRZAVA_ID: TFloatField;
    sqlDrzavaPRIVZET_JEZIK_SK: TFloatField;
    sqlDrzavaVALUTA_ID: TFloatField;
    sqlDrzavaDRZAVA_ID_SURS: TFloatField;
    sqlDrzavaNAZIV_SURS: TStringField;
    sqlDrzavaTITULA_M: TStringField;
    sqlDrzavaTITULA_Z: TStringField;
    sqlDrzavaNAGOVOR_M: TStringField;
    sqlDrzavaNAGOVOR_Z: TStringField;
    sqlDrzavaNARODNOST: TStringField;
    Panel4: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    Panel1: TPanel;
    pnlGumbi: TPanel;
    btnNovi: TSpeedButton;
    btnSpreminjanje: TSpeedButton;
    btnBrisanje: TSpeedButton;
    Label1: TLabel;
    rgPrikaz: TRadioGroup;
    CheckBox1: TCheckBox;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    Label2: TLabel;
    btnTiskaj: TBitBtn;
    btnTiskajPog: TBitBtn;
    btnZakupi: TSpeedButton;
    btnOcenaAlotma: TSpeedButton;
    btnKopiranje: TSpeedButton;
    BitBtn3: TBitBtn;
    procedure btnNoviClick(Sender: TObject);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure btnZakupiClick(Sender: TObject);
    procedure btnOcenaAlotmaClick(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure rgDrzavaClick(Sender: TObject);
    procedure cmbDrzavaChange(Sender: TObject);
    procedure DBGrid1Enter(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnTiskajPogClick(Sender: TObject);
    procedure btnKopiranjeClick(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  private
    { Private declarations }
    Drzava,CurrDestinacija : Integer;
    procedure PoazurirajGumbe;
    procedure PripraviGrid;
  public
    { Public declarations }
    procedure PrikazPogodb;
    procedure PrikazKongresov;
    procedure PrikazAkcij;
    procedure PrikazSerial;
    procedure PrikazPavsalistov;
    procedure PrikazStacionar;
    function Izbira(Obrat_rez : Integer; var Pogodba:Integer):Boolean;
  end;

var
  frmPogodbeniCenik: TfrmPogodbeniCenik;

implementation

uses
  DataPogodbe, DialogPogodba, FinGlob, DataZakupi, FormZakupi, DataOcenaAlotma, 
  FormOcenaAlotma, UnitKonvertSQL, Global_params, AppGlob, RecpGlob, 
  FormIzpisRezervacij, DataRezervacije, FormIzpisPogodb, UnitPrevod, DataSQL, 
  AsciiStandard;

{$R *.DFM}

procedure TfrmPogodbeniCenik.btnNoviClick(Sender: TObject);
var
  pog_id : LongInt;
begin
  if not btnNovi.Enabled then Exit;

  dlgPogodba.Dodajanje(pog_id);
  if pog_id<>0 then begin
    PripraviGrid;
    dmPogodbe.sqlPogodbe.Locate('POGODBA_ID',Pog_id,[]);
  end;

  PoazurirajGumbe;
end;

procedure TfrmPogodbeniCenik.btnSpreminjanjeClick(Sender: TObject);
var
  pog_id : LongInt;
begin
  if not btnSpreminjanje.Enabled then Exit;
  pog_id := dmPogodbe.sqlPogodbePOGODBA_ID.AsInteger;
  dlgPogodba.Spreminjanje(dmPogodbe.sqlPogodbePOGODBA_ID.AsInteger);

  PripraviGrid;
  dmPogodbe.sqlPogodbe.Locate('POGODBA_ID',Pog_id,[]);

  PoazurirajGumbe;
end;

procedure TfrmPogodbeniCenik.btnKopiranjeClick(Sender: TObject);
var
  pog_id : LongInt;
  Tekst : string;
begin
  if not btnKopiranje.Enabled then Exit;

  if Prevedi_prm then
    Tekst := 'Potvrdi kopiranje ugovora u novog.'
  else
    Tekst := 'Potrdi kopiranje celotne pogodbe v novo.';
  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

    pog_id := dmPogodbe.sqlPogodbePOGODBA_ID.AsInteger;

    dlgPogodba.Kopiranje(pog_id);
    if pog_id<>0 then begin
      PripraviGrid;
      dmPogodbe.sqlPogodbe.Locate('POGODBA_ID',Pog_id,[]);
    end;

    PoazurirajGumbe;
  end;
end;

procedure TfrmPogodbeniCenik.PoazurirajGumbe;
var
  Prazno : Boolean;
begin
  with dmPogodbe do
    Prazno := sqlPogodbe.EOF and sqlPogodbe.BOF;

  if pnlGumbi.Visible then begin
    btnSpreminjanje.Enabled := not Prazno;
    btnBrisanje.Enabled := (not Prazno) AND JeProdaja;
    btnKopiranje.Enabled := (not Prazno) AND JeProdaja;
    btnZakupi.Enabled := not Prazno;
    btnOcenaAlotma.Enabled := not Prazno;
  end;

 { btnZakupi.Visible := pnlGumbi.Visible;
  btnOcenaAlotma.Visible := pnlGumbi.Visible;
  btnZakupi.Enabled := pnlGumbi.Visible;
  btnOcenaAlotma.Enabled := pnlGumbi.Visible;

  if (not pnlGumbi.Visible) OR Prazno then begin
    btnNovi.Visible := false;
    btnSpreminjanje.Visible := false;
    btnBrisanje.Visible := false;
    btnNovi.Enabled := false;
    btnSpreminjanje.Enabled := false;
    btnBrisanje.Enabled := false;
  end
  else begin
    btnNovi.Visible := true;
    btnSpreminjanje.Visible := true;
    btnBrisanje.Visible := true;
    btnNovi.Enabled := true;
    btnSpreminjanje.Enabled := true;
    btnBrisanje.Enabled := true;
  end; }
end;

procedure TfrmPogodbeniCenik.PripraviGrid;
var
  Stavek : string;

  procedure PostaviVidnostSobe;
  var
    I,K,P : integer;
  begin
    K := 7;
    for I:=0 to DBGrid1.Columns.Count-1 do begin
      if DBGrid1.Columns.Items[I].FieldName = 'Soba' then
        K := I;
      if DBGrid1.Columns.Items[I].FieldName = 'PRODAJNIK' then
        P := I;
    end;


    if (dmPogodbe.sqlPogodbeSTATUS.AsString<>'L') AND (dmPogodbe.sqlPogodbeSTATUS.AsString<>'C') then begin
      DBGrid1.Columns.Items[K].Visible := false;
      frmPogodbeniCenik.Width := 1082;
    end
    else begin
      DBGrid1.Columns.Items[K].Visible := true;
      frmPogodbeniCenik.Width := 1140;
    end;

    if Recepcija_prm='KRKA_ZDR' then
      DBGrid1.Columns.Items[P].Title.Caption := 'Skrbnik pogodbe';
  end;

begin
  with dmPogodbe do begin
    Stavek := 'select POGODBA.POGODBA_ID,POGODBA.POG_PARTNER_ID,'+
                     'PARTNER.NAZIV,nvl(DRZAVA.OZNAKA,'''+'SI'+''') as Drzava,'+
                     //'PARTNER.NAZIV,DRZAVA.OZNAKA as Drzava,'+
                     'POGODBA.DAT_POGODBA,POGODBA.DAT_VELJ_OD,POGODBA.DAT_VELJ_DO,'+
                     'POGODBA.KON_OSEBA, POGODBA.OPOMBE, POGODBA.OPOMBA2, POGODBA.STATUS, OSEBJE.NAZIV as Prodajnik,'+
                     'PARTNER.KATEGORIJA_ID POZOR '+
              'from POGODBA,PARTNER,DRZAVA,OSEBJE '+
              'where POGODBA.POG_PARTNER_ID = PARTNER.PARTNER_ID'+
               ' and POGODBA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'+
               ' and PARTNER.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)';

    if StatusPogodbe <> '' then
      Stavek := Stavek + ' and nvl(POGODBA.STATUS,''P'') = '''+StatusPogodbe+'''';

    if rgDrzava.ItemIndex = 1 then
      Stavek := Stavek + ' and nvl(DRZAVA.DRZAVA_ID,0) = '+ IntToStr(Drzava);

    if (rgPrikaz.ItemIndex = 0) AND (not CheckBox1.Checked) then
      Stavek := Stavek + ' and POGODBA.DAT_VELJ_DO > '+ FormatSQLDate(Date);

    if CheckBox1.Checked then
      Stavek := Stavek + ' and POGODBA.DAT_VELJ_OD <='+ FormatSQLDate(edDatumDo.Date) +
                         ' and POGODBA.DAT_VELJ_DO > '+ FormatSQLDate(edDatumOd.Date);

    if RecpGlob.KontrolaPogOce_prm then begin
      if (dmPogodbe.StatusPogodbe<>'L') AND (dmPogodbe.StatusPogodbe<>'C') AND (CurrDestinacija<>-1) then
        Stavek := Stavek + ' and ( nvl(POGODBA.OCE_STRM_ID,0)='+IntToStr(CurrDestinacija)+ ' OR '+
                                  'nvl(POGODBA.OCE_STRM_ID,0)=0 OR '+
                                  '0='+ IntToStr(CurrDestinacija)+') '
      else
        Stavek := Stavek + ' and POGODBA.OCE_STRM_ID= '+ IntToStr(RecpGlob.OceObrat);
    end;

    if JePosebnaPogodba(StatusPogodbe) then
      Stavek := Stavek + ' order by POGODBA.DAT_VELJ_OD,PARTNER.NAZIV'
    else
      Stavek := Stavek + ' order by PARTNER.NAZIV';

    sqlPogodbe.Close;
    sqlPogodbe.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);
    sqlPogodbe.Open;
  end;

  PostaviVidnostSobe;

  PoazurirajGumbe;
end;

procedure TfrmPogodbeniCenik.PrikazPogodb;
begin
  CurrDestinacija := Destinacija_prm;
  Drzava := 0;
  Label15.Visible := true;
  rgDrzava.Visible := true;
  rgDrzava.ItemIndex := 0;
  cmbDrzava.Visible := false;
  sqlDrzava.Open;
  rgPrikaz.Visible := true;
  rgPrikaz.ItemIndex := 0;

  CheckBox1.Checked := false;
  edDatumOd.Enabled := CheckBox1.Checked;
  edDatumDo.Enabled := CheckBox1.Checked;
  edDatumOd.Date := Date;
  edDatumDo.Date := Date + 90;


  Panel1.Caption := PrevedenTekst('SEZNAM POGODB');
  btnZakupi.Visible := true;
  btnOcenaAlotma.Visible := false;
  btnNovi.Enabled := JeProdaja;
  btnBrisanje.Enabled := JeProdaja;
  btnKopiranje.Enabled := JeProdaja;

  btnTiskaj.Visible := false;

  dmPogodbe.StatusPogodbe := 'P';

  if ActiveControl = DBGrid1 then
    PripraviGrid
  else
    ActiveControl := DBGrid1;

  edtSearch.Text := '';
  BitBtn1.Visible := False;
  BitBtn2.Visible := False;
  pnlGumbi.Visible := True;
  Panel3.Visible := True;
  PoazurirajGumbe;
  ShowModal;

  dmPogodbe.sqlPogodbe.Close;
  sqlDrzava.Open;
end;

procedure TfrmPogodbeniCenik.PrikazKongresov;
begin
  CurrDestinacija := Destinacija_prm;
  Drzava := 0;
  Label15.Visible := true;
  rgDrzava.Visible := true;
  rgDrzava.ItemIndex := 0;
  cmbDrzava.Visible := false;
  sqlDrzava.Open;
  rgPrikaz.Visible := true;
  rgPrikaz.ItemIndex := 0;

  CheckBox1.Checked := false;
  edDatumOd.Enabled := CheckBox1.Checked;
  edDatumDo.Enabled := CheckBox1.Checked;
  edDatumOd.Date := Date;
  edDatumDo.Date := Date + 90;


  Panel1.Caption := PrevedenTekst('SEZNAM KONGRESOV');
  btnZakupi.Visible := true;
  btnOcenaAlotma.Visible := false;
  btnNovi.Enabled := JeProdaja;
  btnBrisanje.Enabled := JeProdaja;
  btnKopiranje.Enabled := JeProdaja;

  btnTiskaj.Visible := true;

  dmPogodbe.StatusPogodbe := 'K';

  if ActiveControl = DBGrid1 then
    PripraviGrid
  else
    ActiveControl := DBGrid1;

  edtSearch.Text := '';
  BitBtn1.Visible := False;
  BitBtn2.Visible := False;
  pnlGumbi.Visible := True;
  Panel3.Visible := True;
  PoazurirajGumbe;
  ShowModal;

  dmPogodbe.sqlPogodbe.Close;
  sqlDrzava.Open;
end;

procedure TfrmPogodbeniCenik.PrikazAkcij;
begin
  CurrDestinacija := Destinacija_prm;
  Drzava := 0;
  Label15.Visible := true;
  rgDrzava.Visible := true;
  rgDrzava.ItemIndex := 0;
  cmbDrzava.Visible := false;
  sqlDrzava.Open;
  rgPrikaz.Visible := true;
  rgPrikaz.ItemIndex := 0;

  CheckBox1.Checked := false;
  edDatumOd.Enabled := CheckBox1.Checked;
  edDatumDo.Enabled := CheckBox1.Checked;
  edDatumOd.Date := Date;
  edDatumDo.Date := Date + 90;


  Panel1.Caption := PrevedenTekst('SEZNAM AKCIJ');
  btnZakupi.Visible := true;
  btnOcenaAlotma.Visible := false;
  btnNovi.Enabled := JeProdaja;
  btnBrisanje.Enabled := JeProdaja;
  btnKopiranje.Enabled := JeProdaja;

  btnTiskaj.Visible := true;

  dmPogodbe.StatusPogodbe := 'A';

  if ActiveControl = DBGrid1 then
    PripraviGrid
  else
    ActiveControl := DBGrid1;

  edtSearch.Text := '';
  BitBtn1.Visible := False;
  BitBtn2.Visible := False;
  pnlGumbi.Visible := True;
  Panel3.Visible := True;
  PoazurirajGumbe;
  ShowModal;

  dmPogodbe.sqlPogodbe.Close;
  sqlDrzava.Open;
end;

procedure TfrmPogodbeniCenik.PrikazSerial;
begin
  CurrDestinacija := Destinacija_prm;
  Drzava := 0;
  Label15.Visible := true;
  rgDrzava.Visible := true;
  rgDrzava.ItemIndex := 0;
  cmbDrzava.Visible := false;
  sqlDrzava.Open;
  rgPrikaz.Visible := true;
  rgPrikaz.ItemIndex := 0;

  CheckBox1.Checked := false;
  edDatumOd.Enabled := CheckBox1.Checked;
  edDatumDo.Enabled := CheckBox1.Checked;
  edDatumOd.Date := Date;
  edDatumDo.Date := Date + 90;


  Panel1.Caption := PrevedenTekst('SEZNAM SERIALOV');
  btnZakupi.Visible := true;
  btnOcenaAlotma.Visible := false;
  btnNovi.Enabled := JeProdaja;
  btnBrisanje.Enabled := JeProdaja;
  btnKopiranje.Enabled := JeProdaja;

  btnTiskaj.Visible := true;

  dmPogodbe.StatusPogodbe := 'S';

  if ActiveControl = DBGrid1 then
    PripraviGrid
  else
    ActiveControl := DBGrid1;

  edtSearch.Text := '';
  BitBtn1.Visible := False;
  BitBtn2.Visible := False;
  pnlGumbi.Visible := True;
  Panel3.Visible := True;
  PoazurirajGumbe;
  ShowModal;

  dmPogodbe.sqlPogodbe.Close;
  sqlDrzava.Open;
end;

procedure TfrmPogodbeniCenik.PrikazPavsalistov;
begin
  CurrDestinacija := Destinacija_prm;
  Drzava := 0;
  Label15.Visible := true;
  rgDrzava.Visible := true;
  rgDrzava.ItemIndex := 0;
  cmbDrzava.Visible := false;
  sqlDrzava.Open;
  rgPrikaz.Visible := true;
  rgPrikaz.ItemIndex := 0;

  CheckBox1.Checked := false;
  edDatumOd.Enabled := CheckBox1.Checked;
  edDatumDo.Enabled := CheckBox1.Checked;
  edDatumOd.Date := Date;
  edDatumDo.Date := Date + 90;


  Panel1.Caption := PrevedenTekst('SEZNAM PAVŠALISTOV');
  btnZakupi.Visible := true;
  btnOcenaAlotma.Visible := false;
  btnNovi.Enabled := JeProdaja;
  btnBrisanje.Enabled := JeProdaja;
  btnKopiranje.Enabled := JeProdaja;

  btnTiskaj.Visible := true;

  dmPogodbe.StatusPogodbe := 'L';  // pavšal

  if ActiveControl = DBGrid1 then
    PripraviGrid
  else
    ActiveControl := DBGrid1;

  edtSearch.Text := '';
  BitBtn1.Visible := False;
  BitBtn2.Visible := False;
  pnlGumbi.Visible := True;
  Panel3.Visible := True;
  PoazurirajGumbe;
  ShowModal;

  dmPogodbe.sqlPogodbe.Close;
  sqlDrzava.Open;
end;

procedure TfrmPogodbeniCenik.PrikazStacionar;
begin
  CurrDestinacija := Destinacija_prm;
  Drzava := 0;
  Label15.Visible := true;
  rgDrzava.Visible := true;
  rgDrzava.ItemIndex := 0;
  cmbDrzava.Visible := false;
  sqlDrzava.Open;
  rgPrikaz.Visible := true;
  rgPrikaz.ItemIndex := 0;

  CheckBox1.Checked := false;
  edDatumOd.Enabled := CheckBox1.Checked;
  edDatumDo.Enabled := CheckBox1.Checked;
  edDatumOd.Date := Date;
  edDatumDo.Date := Date + 90;


  Panel1.Caption := PrevedenTekst('SEZNAM STOJNIN');
  btnZakupi.Visible := true;
  btnOcenaAlotma.Visible := false;
  btnNovi.Enabled := JeProdaja;
  btnBrisanje.Enabled := JeProdaja;
  btnKopiranje.Enabled := JeProdaja;

  btnTiskaj.Visible := true;

  dmPogodbe.StatusPogodbe := 'C';  // stacionar

  if ActiveControl = DBGrid1 then
    PripraviGrid
  else
    ActiveControl := DBGrid1;

  edtSearch.Text := '';
  BitBtn1.Visible := False;
  BitBtn2.Visible := False;
  pnlGumbi.Visible := True;
  Panel3.Visible := True;
  PoazurirajGumbe;
  ShowModal;

  dmPogodbe.sqlPogodbe.Close;
  sqlDrzava.Open;
end;


function TfrmPogodbeniCenik.Izbira(Obrat_rez : Integer; var Pogodba:Integer):Boolean;
begin
  CurrDestinacija := Destinacija_prm;
  if Destinacija_prm = 0 then begin
     try
       dmSQL.Query('select DESTINACIJA_ID from DESTINACIJE '+
                   ' where '+IntToStr(Obrat_rez)+' between STRM_ID_OD and STRM_ID_DO', 'dbRecepc');
       if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger <> 0) then
         CurrDestinacija := dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger;
     except
     end;
  end;

  Drzava := 0;
  Label15.Visible := false;
  rgDrzava.Visible := false;
  rgDrzava.ItemIndex := 0;
  cmbDrzava.Visible := false;
  rgPrikaz.Visible := false;
  rgPrikaz.ItemIndex := 0;

  dmPogodbe.StatusPogodbe := '';

  if ActiveControl = DBGrid1 then
    PripraviGrid
  else
    ActiveControl := DBGrid1;

  edtSearch.Text := '';
  BitBtn1.Visible := True;
  BitBtn2.Visible := True;
  pnlGumbi.Visible := False;
  Panel3.Visible := False;
  PoazurirajGumbe;

  Result := ShowModal=mrOk;

  if Result then
    Result := dmPogodbe.tblPogodbe.Locate('POGODBA_ID',dmPogodbe.sqlPogodbePOGODBA_ID.AsInteger,[]);

  if Result then
    Pogodba := dmPogodbe.tblPogodbePOGODBA_ID.AsInteger;

  dmPogodbe.sqlPogodbe.Close;
end;

procedure TfrmPogodbeniCenik.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_ESCAPE then
    begin
      Close;
      Key := 0;
    end
  else if (Key=VK_INSERT) AND (ActiveControl = DBGrid1) then
    begin
      btnNoviClick(Sender);
      Key := 0;
    end
  else if (Key=VK_DELETE) AND (ActiveControl = DBGrid1) then
    begin
      btnBrisanjeClick(Sender);
      Key := 0;
    end
  else if (Key=VK_RETURN) AND (ActiveControl = DBGrid1) then
    begin
      btnSpreminjanjeClick(Sender);
      Key := 0;
    end;
end;

procedure TfrmPogodbeniCenik.BitBtn3Click(Sender: TObject);
var
  ImeDat, Tekst : string;
begin
  try
    if Prevedi_prm then
      Tekst := 'Radnja je završena!'
    else
      Tekst := 'Postopek je zakljuèen!';

    if IzbiraPoti_prm then begin
      if dmGlaveRezervacij.PodajImeExcel(PotGosti_prm, 'SEZNAM_POGODB', ImeDat) then begin
        SaveToAscii(dmPogodbe.sqlPogodbe,ImeDat,true,true);
        MessageDlg(PrevedenTekst(Tekst),mtWarning,[mbOk],0);
      end;
    end
    else begin
      SaveToAscii(dmPogodbe.sqlPogodbe,PotGosti_prm+'SEZNAM_POGODB.CSV',true,true);
      MessageDlg(PrevedenTekst(Tekst),mtWarning,[mbOk],0);
    end;

  except
  end;
end;

procedure TfrmPogodbeniCenik.btnBrisanjeClick(Sender: TObject);
var
  pog_id : LongInt;
  Tekst : string;
begin
  if (btnBrisanje.Enabled) AND (btnBrisanje.Visible) then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi brisanje ugovora'
    else
      Tekst := 'Brisanje tekoèe pogodbe ?';
    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      if dmPogodbe.tblPogodbe.Locate('POGODBA_ID',dmPogodbe.sqlPogodbePOGODBA_ID.AsInteger,[]) then
        pog_id := dmPogodbe.sqlPogodbePOGODBA_ID.AsInteger;
        if SplosnoBrisanje(dmPogodbe.tblPogodbe,'Ali resnièno brišem tekoèo pogodbo ?') then begin
          PripraviGrid;
          dmPogodbe.sqlPogodbe.Locate('POGODBA_ID',Pog_id-1,[loPartialKey]);
        end;
    end;
  end;
end;

procedure TfrmPogodbeniCenik.DBGrid1DblClick(Sender: TObject);
begin
  if not pnlGumbi.Visible then
    ModalResult := mrOk
  else with dmPogodbe do
    if tblPogodbe.EOF and tblPogodbe.BOF then
      btnNoviClick(Sender)
    else
      btnSpreminjanjeClick(Sender);
end;

procedure TfrmPogodbeniCenik.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  if dmPogodbe.sqlPogodbePOZOR.AsInteger = 2 then

    with Sender as TDBGrid do begin
   //   Canvas.Brush.Color:= clRed;
      Canvas.Font.Color:= clRed;
      Canvas.Font.Style := [fsBold];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;

end;

procedure TfrmPogodbeniCenik.btnZakupiClick(Sender: TObject);
var
  pog_id : LongInt;
begin
  if not btnZakupi.Enabled then Exit;
  dmZakupi.TekociPrikaz := dmPogodbe.sqlPogodbePOGODBA_ID.AsInteger;
  pog_id := dmPogodbe.sqlPogodbePOGODBA_ID.AsInteger;

  if dmPogodbe.tblPogodbe.Locate('POGODBA_ID',dmPogodbe.sqlPogodbePOGODBA_ID.AsInteger,[]) then begin
    frmZakupi.PrikaziModalno := true;
    frmZakupi.Prikaz;

    PripraviGrid;
    dmPogodbe.sqlPogodbe.Locate('POGODBA_ID',Pog_id,[]);
  end;
end;

procedure TfrmPogodbeniCenik.btnOcenaAlotmaClick(Sender: TObject);
var
  pog_id : LongInt;
begin
  if not btnOcenaAlotma.Enabled then Exit;
  dmOcenaAlotma.TekociPrikaz := dmPogodbe.sqlPogodbePOGODBA_ID.AsInteger;
  pog_id := dmPogodbe.sqlPogodbePOGODBA_ID.AsInteger;

  if dmPogodbe.tblPogodbe.Locate('POGODBA_ID',dmPogodbe.sqlPogodbePOGODBA_ID.AsInteger,[]) then begin
    frmOcenaAlotma.Prikaz;

    PripraviGrid;
    dmPogodbe.sqlPogodbe.Locate('POGODBA_ID',Pog_id,[]);
  end;
end;

procedure TfrmPogodbeniCenik.DBGrid1KeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    if IsNumber(Niz) then
      {Result := }dmPogodbe.sqlPogodbe.Locate('POGODBA_ID',StrToInt(Niz),[])
    else
      Result := dmPogodbe.sqlPogodbe.Locate('NAZIV',Niz,[loPartialKey]);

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

procedure TfrmPogodbeniCenik.rgDrzavaClick(Sender: TObject);
begin
  if rgDrzava.ItemIndex = 0 then begin
    cmbDrzava.Visible := false;
  end
  else begin
    cmbDrzava.Visible := true;
    ActiveControl := cmbDrzava;
  end;
end;

procedure TfrmPogodbeniCenik.cmbDrzavaChange(Sender: TObject);
begin
  Drzava := sqlDrzavaDRZAVA_ID.AsInteger;
end;

procedure TfrmPogodbeniCenik.DBGrid1Enter(Sender: TObject);
begin
  PripraviGrid;
end;

procedure TfrmPogodbeniCenik.FormShow(Sender: TObject);
begin
  if (AppGlob.Privilegiji <> '') AND (btnBrisanje.Visible) then begin
    if (copy(AppGlob.Privilegiji,1,2) = 'XX') OR (UpperCase(AppGlob.UporabniskoIme) = 'BKOREN') then
      btnBrisanje.Visible := true
    else
      btnBrisanje.Visible := false;
  end
  else
    btnBrisanje.Visible := false;
end;

procedure TfrmPogodbeniCenik.CheckBox1Click(Sender: TObject);
begin
  edDatumOd.Enabled := CheckBox1.Checked;
  edDatumDo.Enabled := CheckBox1.Checked;
end;

procedure TfrmPogodbeniCenik.btnTiskajClick(Sender: TObject);
begin
  try
    if frmIzpisRezervacij = nil then begin
      frmIzpisRezervacij:=TfrmIzpisRezervacij.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIzpisRezervacij');
      Prevedi_formo(14, frmIzpisRezervacij);
    end;

    with dmGlaveRezervacij do begin
      sqlGlaveRezervacij.Close;
      sqlGlaveRezervacij.SQL.Text :=
      'SELECT REZERV_DOLOCILA.REZERVACIJA_ID ,'#13+
      'REZERV_DOLOCILA.DOLOCILO_ID ,'#13+
      'REZERV_DOLOCILA.DATUM_ZAC ,'#13+
      'REZERV_DOLOCILA.DATUM_KON ,REZERVACIJA.DAT_OPCIJA, REZERVACIJA.NAS_ZNAK,'#13+
      'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.KOLIKO_SOB,'#13+
      'REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB, '#13+
      'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as KOLIKO_OTROK,'#13+
      'REZERV_DOLOCILA.KOLIKO_OTROK as KOLIKO_OTROK_1, POPUST_PROC as POPUST_PROC_1, '#13+
      'REZERV_DOLOCILA.KOLIKO_OTROK_1 as KOLIKO_OTROK_2, POPUST_PROC_1 as POPUST_PROC_2, '#13+
      'REZERV_DOLOCILA.KOLIKO_OTROK_2 as KOLIKO_OTROK_3, POPUST_PROC_2 as POPUST_PROC_3 , '#13+
      'REZERV_DOLOCILA.TIP_OBROK_P, REZERV_DOLOCILA.TIP_OBROK_O, REZERV_DOLOCILA.OBROKI,'#13+
      'REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as Naziv_TG, REZERV_DOLOCILA.TIP_PROGRAM_ID,'#13+
      'REZERVACIJA.STATUS as STATUS_R, REZERVACIJA.DAT_REZERVACIJA, REZERVACIJA.POGODBA_ID, '#13+
      'REZERV_DOLOCILA.STATUS, REZERVACIJA.PARTNER_ID, REZERVACIJA.NAR_PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA,'#13+
      'REZERV_DOLOCILA.OSEBA_ID, REZERV_DOLOCILA.DATUM_UPDATE, REZERVACIJA."OSEBA_ID" as OSEBA_ID_R,REZERVACIJA.NOSILEC_ID,'+
      'REZERV_DOLOCILA.OPOMBA, REZERV_DOLOCILA.POGODBA_ID as POGODBA_CEN, REZERV_DOLOCILA.GOST_ID, REZERV_DOLOCILA.AKONTACIJA,'#13+
      'REZERVACIJA.NAZIV_OSEBA as IME_GOSTA, REZERVACIJA.NAS_ULICA as NASLOV, REZERVACIJA.POSTA_ID||'' ''||REZERVACIJA.NAS_POSTA as KRAJ, '#13+
      'REZERVACIJA.EMAIL, REZERVACIJA.VABILO,DRZAVA.OZNAKA as DRZAVA, JEZIKOVNA_SKUPINA.NAZIV as JEZIKOVNA_SKUPINA, REZERVACIJA.TUJA_SIFRA '#13+
      'FROM REZERV_DOLOCILA, '#13+
           'REZERVACIJA left outer join DRZAVA on REZERVACIJA.DRZAVA_ID = DRZAVA.DRZAVA_ID '#13+
                      ' left outer join JEZIKOVNA_SKUPINA on REZERVACIJA.JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '#13+
          ',TIP_GOST '#13+
      'WHERE'#13+
      '( REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID )'#13+
      'AND( REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID )'#13+
      'AND (nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''')'+
      'AND'#13+
      ' REZERVACIJA.POGODBA_ID in  ' +
      ' ( select distinct POGODBA.POGODBA_ID '+
           'from POGODBA,PARTNER,DRZAVA '+
          'where POGODBA.POG_PARTNER_ID = PARTNER.PARTNER_ID'+
           ' and PARTNER.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'+
           ' and nvl(POGODBA.STATUS,''P'') = '''+dmPogodbe.StatusPogodbe+'''';

      if rgDrzava.ItemIndex = 1 then
        sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text + ' and nvl(DRZAVA.DRZAVA_ID,0) = '+ IntToStr(Drzava);

      if (rgPrikaz.ItemIndex = 0) AND (not CheckBox1.Checked) then
        sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text + ' and POGODBA.DAT_VELJ_DO > '+ FormatSQLDate(Date);

      if CheckBox1.Checked then
        sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text + ' and POGODBA.DAT_VELJ_OD <='+ FormatSQLDate(edDatumDo.Date) +
                                                                     ' and POGODBA.DAT_VELJ_DO > '+ FormatSQLDate(edDatumOd.Date);

      if RecpGlob.KontrolaPogOce_prm then begin
        if (dmPogodbe.StatusPogodbe<>'L') AND (dmPogodbe.StatusPogodbe<>'C') AND (Destinacija_prm<>-1) then
          sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text +
                             ' and ( nvl(POGODBA.OCE_STRM_ID,0)='+IntToStr(Destinacija_prm)+ ' OR '+
                                    'nvl(POGODBA.OCE_STRM_ID,0)=0 OR '+
                                    '0='+ IntToStr(Destinacija_prm)+') '
        else
          sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text + ' and POGODBA.OCE_STRM_ID= '+ IntToStr(RecpGlob.OceObrat);
      end;

      sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text + ') ORDER BY REZERVACIJA.POGODBA_ID, REZERVACIJA.STATUS, REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_ID';

      sqlGlaveRezervacij.SQL.Text := KonvertSQL.Prevedi_SQL(sqlGlaveRezervacij.SQL.Text);
      sqlGlaveRezervacij.Open;
    end;

    TiskajRezervacije(1);
  finally
    frmIzpisRezervacij.Free;
    frmIzpisRezervacij:=Nil;
  end;
end;

procedure TfrmPogodbeniCenik.btnTiskajPogClick(Sender: TObject);
begin
  try
    if frmIzpisPogodb = nil then begin
      frmIzpisPogodb:=TfrmIzpisPogodb.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIzpisPogodb');
      Prevedi_formo(14, frmIzpisPogodb);
    end;

    TiskajPogodbe;
  finally
    frmIzpisPogodb.Free;
    frmIzpisPogodb:=Nil;
  end;
end;

end.
