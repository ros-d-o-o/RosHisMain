unit FormPripravaKartPrij;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGrids, DB, ComCtrls, ExtCtrls;

type
  TfrmPripravaKartPrij = class(TForm)
    pnlIzbira: TPanel;
    StatusBar1: TStatusBar;
    grdKartPrij: TDBGrid;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    Label1: TLabel;
    edtSearch: TEdit;
    Label3: TLabel;
    edRez: TEdit;
    Label4: TLabel;
    edSkup: TEdit;
    edNazSkup: TEdit;
    Panel2: TPanel;
    Label9: TLabel;
    btnPrijavi: TSpeedButton;
    btnTiskaj: TBitBtn;
    Panel1: TPanel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
    lblImeGosta: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    lblSob: TLabel;
    lblOseb: TLabel;
    pnlGlava: TPanel;
    procedure grdKartPrijKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdKartPrijKeyPress(Sender: TObject; var Key: Char);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdKartPrijDblClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnPrijaviClick(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
  private
    { Private declarations }
    ImeGosta : string;
    Rezervacija, Dolocilo, Skupina, Soba : LongInt;
    DatOd, DatDo : TDateTime;
    Sob,Oseb : Integer;
    procedure PostaviPregled;
    procedure ObdelajZapis;
    procedure PobrisiZapis;
    function ListaPrazna : boolean;
    procedure PrijaviGosta;
    procedure KontrilorajSob_Oseb;
  public
    { Public declarations }
    TipSobe : LongInt;
    procedure ObdelajPredpripravoPrijave(ImeG : string; Rez,Dol,Skup,TS,S : LongInt; D1,D2 : TDateTime);
  end;

var
  frmPripravaKartPrij: TfrmPripravaKartPrij;

implementation

uses DataKartPrij, OdjavaGlob, Globals, DialogPrijave, FormDodajPripravaKartPrij, UnitListeREC,
  FormQR_PripravaKartPrij, UnitKonvertSQL, Global_params, DataSQL, FormStylesRcp;

{$R *.DFM}

procedure TfrmPripravaKartPrij.ObdelajPredpripravoPrijave(ImeG : string; Rez,Dol,Skup,TS,S : LongInt; D1,D2 : TDateTime);

  procedure PoisciSteviloSobOseb;
  begin
    if S <> 0 then
      dmsql.query('select Count(1) SOB, sum(KOLIKO_OSEB) OSEB from REZERV_PROSTORI '+
                  ' where REZERVACIJA_ID='+IntToStr(Rez) +
                    ' and DOLOCILO_ID='+IntToStr(Dol) +
                    ' and PROSTOR_ID='+IntToStr(S),'DBRECEPC')
    else
      dmsql.query('select sum(KOLIKO_SOB) SOB, sum(KOLIKO_OSEB) OSEB from REZERV_DOLOCILA '+
                  ' where REZERVACIJA_ID='+IntToStr(Rez) +
                    ' and DOLOCILO_ID='+IntToStr(Dol),'DBRECEPC');

    if (not dmsql.Prazno) then begin
      Sob  := dmsql.sql.fieldbyname('SOB').AsInteger;
      Oseb := dmsql.sql.fieldbyname('OSEB').AsInteger;
      lblSob.Caption := IntToStr(Sob);
      lblOseb.Caption:= IntToStr(Oseb);
      Label5.Visible := true;
      Label6.Visible := true;
      lblSob.Visible := true;
      lblOseb.Visible := true;
    end;
  end;

begin
  with dmKartPrij do begin

    Label3.Visible := false;
    Label4.Visible := false;
    edRez.Visible := false;
    edSkup.Visible := false;
    edNazSkup.Visible := false;

    ImeGosta := ImeG;
    lblImeGosta.Caption := ImeGosta;

    Label5.Visible := false;
    Label6.Visible := false;
    lblSob.Visible := false;
    lblOseb.Visible := false;

    Rezervacija := Rez;
    Dolocilo := Dol;
    Skupina := Skup;

    TipSobe := TS;
    Soba := S;

    DatOd := D1;
    DatDo := D2;

    if Rezervacija <> 0 then begin
      Label3.Visible := true;
      edRez.Visible := true;

      edRez.Text := IntToStr(Rezervacija);

      PoisciSteviloSobOseb;
    end;

    if Skupina <> 0 then begin
      Label4.Visible := true;
      edSkup.Visible := true;
      edNazSkup.Visible := true;

      edSkup.Text := IntToStr(Skupina);
      edNazSkup.Text := NazivPartnerja(Skupina);
    end;

    ActiveControl := grdKartPrij;
    edtSearch.Text := '';


    PostaviPregled;

    ShowModal;

  end;
end;

procedure TfrmPripravaKartPrij.KontrilorajSob_Oseb;
var
  Stavek : string;
  S,O : integer;
begin
  S := 0;
  O := 0;

  try
    Stavek := 'select count(distinct prostor_id) as SOB, count(1) as OSEB from KARTPRIJ '+
              ' where TIP_KART<>'+#39+'X'+#39 +
                ' and REZERVACIJA_ID = ' + IntToStr(Rezervacija) +
                ' and DOLOCILO_ID = ' + IntToStr(Dolocilo);
    if Soba <> 0 then
      Stavek := Stavek + ' and PROSTOR_ID = ' + IntToStr(Soba);

    dmSQL.Query(Stavek,'dbRecepc');

    if not dmSQL.Prazno then begin
      S := dmSQL.SQL.FieldByName('Sob').AsInteger;
      O := dmSQL.SQL.FieldByName('Oseb').AsInteger;
    end;
  except
  end;

  if Sob > S then
    lblSob.Color := clLime
  else
    lblSob.Color := clRed;

  if Oseb > O then
    lblOseb.Color := clLime
  else
    lblOseb.Color := clRed;

  if (Sob < S) OR (Oseb < O) then begin
    if Prevedi_prm then
      SplosnaNapaka('Broj izdanih kartica je veèi od rezervisanih !')
    else
      SplosnaNapaka('Prekoraèeno je število izdelanih kartic !');
  end;

end;

procedure TfrmPripravaKartPrij.PostaviPregled;
var
  Stavek : string;
begin
  with dmKartPrij do begin

    Stavek := 'select * from KARTPRIJ '+
              ' where TIP_KART='+#39+'P'+#39+
                ' and OBRAT_ID='+IntToStr(TekociObrat);

    if Rezervacija <> 0 then
      Stavek := Stavek + ' and REZERVACIJA_ID = ' + IntToStr(Rezervacija) +
                         ' and DOLOCILO_ID = ' + IntToStr(Dolocilo);

    if Soba <> 0 then
      Stavek := Stavek + ' and PROSTOR_ID = ' + IntToStr(Soba);

    if Skupina <> 0 then
      Stavek := Stavek + ' and PLACNIK_ID = ' + IntToStr(Skupina);

    Stavek := Stavek + ' order by PROSTOR_ID,IMEGOSTA';


    sqlPripravaKP.Close;
    sqlPripravaKP.SQL.Text := Stavek;
    {sqlPripravaKP.paramByName('TipK').AsString:='P';}
    sqlPripravaKP.Open;

    if Rezervacija <> 0 then
      KontrilorajSob_Oseb;
  end;
end;

function TfrmPripravaKartPrij.ListaPrazna : boolean;
begin
  with dmKartPrij do
    Result := sqlPripravaKP.BOF AND sqlPripravaKP.EOF;
end;

procedure TfrmPripravaKartPrij.ObdelajZapis;
var
  K_ai : LongInt;
begin
  with dmKartPrij do begin
    K_ai := sqlPripravaKPKART_AI.AsInteger;

    if frmDodajPripravo.ShowModal = mrOK then begin

      {if (dmKartPrij.sqlPripravaKP.State = dsInsert) AND
         (frmDodajPripravo.StevSobe_old <> dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger) then
        SpremeniFizicnoSoboRezervacije;}

      sqlPripravaKP.Post;
      PostaviPregled;
      sqlPripravaKP.Locate('KART_AI',K_ai,[]);
    end
    else
      sqlPripravaKP.Cancel;
  end;
end;

procedure TfrmPripravaKartPrij.PobrisiZapis;
begin
  if SporociloPotrdi('Potrdi brisanje vrstice!') then begin
    dmKartPrij.sqlPripravaKP.Delete;
    if Rezervacija <> 0 then
      KontrilorajSob_Oseb;
  end;
end;

procedure TfrmPripravaKartPrij.btnSpremembaClick(Sender: TObject);
begin
  if not ListaPrazna then begin
    dmKartPrij.sqlPripravaKP.Edit;
    frmDodajPripravo.Operacija := 1;
    ObdelajZapis;
  end
  else begin
    btnNoviClick(Sender);
//    dmKartPrij.sqlPripravaKP.Insert;
//    frmDodajPripravo.Operacija := 0;
//    ObdelajZapis;
  end;
end;

procedure TfrmPripravaKartPrij.btnBrisanjeClick(Sender: TObject);
begin
  if not ListaPrazna then
    PobrisiZapis;
end;

procedure TfrmPripravaKartPrij.btnNoviClick(Sender: TObject);
var
  StSob,AliSoba : integer;
  IzbraniNazivGosta : string;
begin
  dmKartPrij.sqlPripravaKP.Insert;
  if Rezervacija <> 0 then begin
    dmKartPrij.sqlPripravaKPREZERVACIJA_ID.AsInteger := Rezervacija;
    dmKartPrij.sqlPripravaKPDOLOCILO_ID.AsInteger := Dolocilo;
  end;

  if Skupina <> 0 then
    dmKartPrij.sqlPripravaKPPLACNIK_ID.AsInteger := Skupina;

  if ImeGosta <> '' then
    dmKartPrij.sqlPripravaKPIMEGOSTA.AsString := ImeGosta;


  if Soba <> 0 then begin
    dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger := Soba;
    frmDodajPripravo.StevSobe_old := dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger;
  end
  else if Rezervacija <> 0 then begin
    StSob := SteviloRezerviranihSob(Rezervacija,Dolocilo);

    if StSob = 1 then begin
      dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger := KateraSobaRezervirana(Rezervacija,Dolocilo, AliSoba,IzbraniNazivGosta);
      frmDodajPripravo.StevSobe_old := dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger;
      dmKartPrij.sqlPripravaKPIMEGOSTA.AsString := IzbraniNazivGosta;
    end
    else if StSob > 1 then begin
      repeat
        dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger := IzbiraRezerviraneSobe(Rezervacija,Dolocilo, AliSoba,IzbraniNazivGosta);
      until dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger>-999999;
      frmDodajPripravo.StevSobe_old := dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger;
      dmKartPrij.sqlPripravaKPIMEGOSTA.AsString := IzbraniNazivGosta;
    end;
  end;

  if DatOd <> 0 then begin
    dmKartPrij.sqlPripravaKPDAT_PRI.AsDateTime := DatOd;
    dmKartPrij.sqlPripravaKPDAT_ODH.AsDateTime := DatDo;
  end;

  frmDodajPripravo.Operacija := 0;
  ObdelajZapis;
end;

procedure TfrmPripravaKartPrij.grdKartPrijKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_Escape : begin
                  Key := 0;
                  Close;
                end;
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

procedure TfrmPripravaKartPrij.grdKartPrijKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    Result := dmKartPrij.sqlPripravaKP.Locate('IMEGOSTA',Niz,[loPartialKey]);
  end;

begin
//  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
  if (Key <> #8) AND (Key <> #13) then begin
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

procedure TfrmPripravaKartPrij.btnPrijaviClick(Sender: TObject);
begin
  PrijaviGosta;
end;

procedure TfrmPripravaKartPrij.PrijaviGosta;
begin
  IzbranaSoba:=dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger;
  IzbraniNazivGosta := '';

  if IzbranaSoba<>0 then begin
    IzbranaRez     := dmKartPrij.sqlPripravaKPREZERVACIJA_ID.AsInteger;
    IzbranaRez_dol := dmKartPrij.sqlPripravaKPDOLOCILO_ID.AsInteger;
    IzbranKart_ai  := dmKartPrij.sqlPripravaKPKART_AI.AsInteger;

    if (ObvezenGost_prm) {OR
       ((sqlPripravaKPPRIJAVA_ID.Value=0) AND
        (sqlPripravaKPPRIJAVA_ID.Value <> sqlPripravaKPKART_AI.Value))} then
      IzbranGost_id  := dmKartPrij.sqlPripravaKPPRIJAVA_ID.Value;

    IzbraniNazivGosta := dmKartPrij.sqlPripravaKPIMEGOSTA.AsString;

    dlgPrijave.NovaPrijava:=True;

    if DanasnjiObracunOK(TekociObrat) then
      if DlgPrijave.dodajanje then begin
        PostaviPregled;
      end;
  end;
end;


procedure TfrmPripravaKartPrij.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_PripravaKartPrij = nil then begin
      QR_PripravaKartPrij:=TQR_PripravaKartPrij.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_PripravaKartPrij');
      Prevedi_formo(12, QR_PripravaKartPrij);
    end;

    TiskajPripravoKartPrij;
  finally
    QR_PripravaKartPrij.Free;
    QR_PripravaKartPrij:=Nil;
  end;
end;

procedure TfrmPripravaKartPrij.grdKartPrijDblClick(Sender: TObject);
begin
  PrijaviGosta;
end;

end.
