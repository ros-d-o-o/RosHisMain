unit FormRooming;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, FormEmpty, StdCtrls, Buttons, Mask, DBCtrls, DB, Grids, DBGrids, 
  ExtCtrls, ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmRooming = class(TfrmEmpty)
    grd: TDBGrid;
    sqlOsn: TFDQuery;
    dsSobeRezervacije: TDataSource;
    sqlSobeRezervacije: TFDQuery;
    sqlSobeRezervacijePROSTOR_ID: TFloatField;
    sqlSobeRezervacijeKOLIKO_OSEB: TFloatField;
    sqlSobeRezervacijeVRSTA_PROSTORA: TFloatField;
    sqlSobeRezervacijeREZERVACIJA_ID: TFloatField;
    sqlSobeRezervacijeDOLOCILO_ID: TFloatField;
    sqlSobeRezervacijeTIP_PROSTOR_ID: TFloatField;
    sqlSobeRezervacijeKORISTI_OSEB: TFloatField;
    sqlSobeRezervacijeDATUM_UPDATE: TDateTimeField;
    sqlSobeRezervacijeNazivprostora: TStringField;
    sqlSobeRezervacijeGOST_ID: TFloatField;
    sqlSobeRezervacijeNAZIV_OSEBA: TStringField;
    sqlSobeRezervacijeKljuci: TIntegerField;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    pnlKljuc: TPanel;
    Label10: TLabel;
    btnKljuc: TSpeedButton;
    Panel2: TPanel;
    Label9: TLabel;
    btnNovi: TSpeedButton;
    Panel3: TPanel;
    Label8: TLabel;
    edtSearch: TEdit;
    sqlSobeRezervacijeStatusSoba: TIntegerField;
    Panel4: TPanel;
    btnTiskaj: TBitBtn;
    cbVsaDolocila: TCheckBox;
    procedure grdTitleClick(Column: TColumn);
    procedure grdKeyPress(Sender: TObject; var Key: Char);
    procedure btnKljucClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure sqlSobeRezervacijeCalcFields(DataSet: TDataSet);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure grdDblClick(Sender: TObject);
    procedure grdKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure btnTiskajClick(Sender: TObject);
    procedure cbVsaDolocilaClick(Sender: TObject);
  private
    { Private declarations }
    Sort : Integer;
    procedure PostaviPregled;
    procedure PrijaviGosta;
  public
    { Public declarations }
  end;

var
  frmRooming: TfrmRooming;

implementation

uses
  FormSeznamRez, Globals, DialogPrijave, UnitListeREC, FormPripravaKartPrij, 
  FormDodajPripravaKartPrij, Global_params, DataSQL, AppGlob, FormStylesRcp,
  FormIzpisSifrantov, UnitPrevod;

{$R *.dfm}

procedure TfrmRooming.FormShow(Sender: TObject);
begin
  inherited;
  edtSearch.Text := '';
  Sort := 0;

  PostaviPregled;
  grd.SetFocus;

 { if not PisiMetra_prm then begin
    grd.Columns.Items[5].Width := 0;
  end; }
end;

procedure TfrmRooming.PostaviPregled;
begin
  sqlSobeRezervacije.Close;

  case Sort of
    1 :  sqlSobeRezervacije.sql.Text := sqlOsn.sql.Text +
                                       ' ORDER BY REZERV_PROSTORI.NAZIV_OSEBA, REZERV_PROSTORI.PROSTOR_ID';
    else sqlSobeRezervacije.sql.Text := sqlOsn.sql.Text +
                                       ' ORDER BY REZERV_PROSTORI.PROSTOR_ID, REZERV_PROSTORI.NAZIV_OSEBA';
  end;

  //  REZERVACIJA_ID;DOLOCILO_ID

  sqlSobeRezervacije.paramByName('REZERVACIJA_ID').AsInteger := frmSeznamRez.sqlRezerv_dolocREZERVACIJA_ID.AsInteger;
  if cbVsaDolocila.Checked then
    sqlSobeRezervacije.paramByName('DOLOCILO_ID').AsInteger := 0
  else
    sqlSobeRezervacije.paramByName('DOLOCILO_ID').AsInteger := frmSeznamRez.sqlRezerv_dolocDOLOCILO_ID.AsInteger;


  sqlSobeRezervacije.Open;
end;

procedure TfrmRooming.PrijaviGosta;
begin
  edtSearch.Text := '';
  IzbranaSoba:=sqlSobeRezervacijePROSTOR_ID.AsInteger;
  IzbraniNazivGosta := '';

  if IzbranaSoba<>0 then begin
    IzbranaRez     := sqlSobeRezervacije['REZERVACIJA_ID'];
    IzbranaRez_dol := sqlSobeRezervacije['DOLOCILO_ID'];
    IzbranKart_ai:=0;
    IzbranGost_id:=0;

    if sqlSobeRezervacijeNAZIV_OSEBA.AsString<>'' then
      IzbraniNazivGosta := sqlSobeRezervacijeNAZIV_OSEBA.AsString
    else begin
      with frmSeznamRez do
        if (sqlRezerv_dolocPARTNER_ID.asinteger=0) OR
           ((sqlRezerv_dolocPARTNER_ID.asinteger<>0) AND
            (sqlRezerv_dolocNAZIV_OSEBA.AsString<>sqlRezerv_dolocIMESKUPINE.AsString)) then
          IzbraniNazivGosta := sqlRezerv_dolocNAZIV_OSEBA.AsString;
    end;

    dlgPrijave.NovaPrijava:=True;

    if DanasnjiObracunOK(TekociObrat) then
      if DlgPrijave.dodajanje then begin
        sqlSobeRezervacije.Close;
        sqlSobeRezervacije.Open;
        sqlSobeRezervacije.Locate('PROSTOR_ID',IzbranaSoba,[]);
      end;
  end;
end;



procedure TfrmRooming.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  Exit;
end;



procedure TfrmRooming.sqlSobeRezervacijeCalcFields(DataSet: TDataSet);
begin
  inherited;
  sqlSobeRezervacijeNazivprostora.AsString := NazivTipaSobe(sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger);

  sqlSobeRezervacije['StatusSoba'] := StatusSobe(TekociObrat,sqlSobeRezervacijeVRSTA_PROSTORA.AsInteger,sqlSobeRezervacijePROSTOR_ID.AsInteger);

  if PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiKonica_prm OR PisiOrbitaLock_prm then begin
    dmsql.query('select count(1) as CNT from KARTPRIJ '+
                'where TIP_KART<>''X''' +
                 ' and REZERVACIJA_ID='+IntToStr(sqlSobeRezervacijeREZERVACIJA_ID.AsInteger) +
                 ' and DOLOCILO_ID='+IntToStr(sqlSobeRezervacijeDOLOCILO_ID.AsInteger) +
                 ' and PROSTOR_ID='+IntToStr(sqlSobeRezervacijePROSTOR_ID.AsInteger),'DBRECEPC');
    if (not dmsql.Prazno) then
      sqlSobeRezervacijeKljuci.AsInteger := dmsql.sql.fieldbyname('CNT').AsInteger;
  end;
end;



procedure TfrmRooming.btnNoviClick(Sender: TObject);
begin
  inherited;
  PrijaviGosta;
end;

procedure TfrmRooming.btnTiskajClick(Sender: TObject);
var
  Izpis : TFrmIzpisSifrantov;
  Naslov : string;
begin
  Izpis := TFrmIzpisSifrantov.Create(Self);
  try
    grd.Fields[3].Visible := false;
    grd.Fields[5].Visible := false;
    grd.Columns.Items[3].Visible := false;
    grd.Columns.Items[5].Visible := false;
    sqlSobeRezervacijeKORISTI_OSEB.Visible := false;

    Naslov := PrevedenTekst('ROOMING LISTA')+#13#10+
              PrevedenTekst('Rezervacija:')+' '+IntToStr(sqlSobeRezervacijeREZERVACIJA_ID.AsInteger);
    if frmSeznamRez.sqlRezerv_dolocIMESKUPINE.AsString <> '' then
      Naslov := Naslov +#13#10+ PrevedenTekst('Skupina:')+' '+frmSeznamRez.sqlRezerv_dolocIMESKUPINE.AsString;

    Izpis.PripravaIzGrida(grd, Naslov);
    Visible := False;
    Izpis.Preview;
    Visible := True;
  finally
    Izpis.Release;
    grd.Columns.Items[3].Visible := true;
    grd.Columns.Items[5].Visible := true;
  end;
end;

procedure TfrmRooming.cbVsaDolocilaClick(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmRooming.FormCreate(Sender: TObject);
begin
  inherited;
  if PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiOrbitaLock_prm OR
     PisiOnity_prm OR PisiGantner_prm OR PisiKonica_prm then
    pnlKljuc.Visible := true
  else
    pnlKljuc.Visible := false;
end;


procedure TfrmRooming.btnKljucClick(Sender: TObject);
begin
  edtSearch.Text := '';
  inherited;
  try
    IzbranaSoba:=sqlSobeRezervacijePROSTOR_ID.AsInteger;

    if frmPripravaKartPrij = nil then begin
       frmPripravaKartPrij:=TfrmPripravaKartPrij.create(self);
       Prevedi_formo(11, frmPripravaKartPrij);
    end;
    if frmDodajPripravo = nil then begin
       frmDodajPripravo:=TfrmDodajPripravo.create(self);
       Prevedi_formo(11, frmDodajPripravo);
    end;

    frmPripravaKartPrij.ObdelajPredpripravoPrijave(sqlSobeRezervacijeNAZIV_OSEBA.AsString,
                                                   sqlSobeRezervacijeREZERVACIJA_ID.AsInteger,
                                                   sqlSobeRezervacijeDOLOCILO_ID.AsInteger,
                                                   frmSeznamRez.sqlRezerv_dolocPARTNER_ID.AsInteger,
                                                   sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger,
                                                   sqlSobeRezervacijePROSTOR_ID.AsInteger,
                                                   frmSeznamRez.sqlRezerv_dolocDATUM_ZAC.AsDateTime,
                                                   frmSeznamRez.sqlRezerv_dolocDATUM_KON.AsDateTime);

    sqlSobeRezervacije.Close;
    sqlSobeRezervacije.Open;
    sqlSobeRezervacije.Locate('PROSTOR_ID',IzbranaSoba,[]);

  finally
    frmPripravaKartPrij.Free;
    frmPripravaKartPrij:=Nil;
    frmDodajPripravo.Free;
    frmDodajPripravo:=Nil;
  end;
end;



procedure TfrmRooming.grdDblClick(Sender: TObject);
begin
  inherited;
  PrijaviGosta;
end;

procedure TfrmRooming.grdDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  if (sqlSobeRezervacije['StatusSoba'] <> null) AND (sqlSobeRezervacijeStatusSoba.AsInteger > -1) AND
     (Column.FieldName='PROSTOR_ID') then begin
    with Sender as TDBGrid do begin
      case sqlSobeRezervacijeStatusSoba.AsInteger of
        0 : Canvas.Brush.Color:= clLime;
        1 : Canvas.Brush.Color:= clRed;
        2 : Canvas.Brush.Color:= clYellow;
        3 : Canvas.Brush.Color:= clGray;
      end;
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;
  end;
end;

procedure TfrmRooming.grdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key=VK_RETURN then
    PrijaviGosta;
end;

procedure TfrmRooming.grdKeyPress(Sender: TObject; var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    if IsNumber(Niz) then
      {Result := }sqlSobeRezervacije.Locate('PROSTOR_ID',StrToInt(Niz),[])
    else
      Result := sqlSobeRezervacije.Locate('NAZIV_OSEBA',Niz,[loPartialKey]);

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

procedure TfrmRooming.grdTitleClick(Column: TColumn);
var
  I : Integer;
begin
  if Column.FieldName = 'PROSTOR_ID' then
    Sort := 0
  else if Column.FieldName = 'NAZIV_OSEBA' then
    Sort := 1
  else
    Exit;

  for I:=0 to grd.Columns.Count-1 do
    grd.Columns.Items[I].Title.Color := clBtnFace;

  Column.Title.Color := clHighlightText;

  PostaviPregled;
end;


end.
