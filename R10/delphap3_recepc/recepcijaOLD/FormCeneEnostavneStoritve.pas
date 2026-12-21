unit FormCeneEnostavneStoritve;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, Grids, DBGrids, ExtCtrls;

type
  TfrmCeneEnostavneStoritve = class(TForm)
    Panel1: TPanel;
    grdCenik: TDBGrid;
    Panel2: TPanel;
    btnBrisanje: TSpeedButton;
    btnValuta: TSpeedButton;
    Label6: TLabel;
    lblVrsta: TLabel;
    Label7: TLabel;
    lblObrat: TLabel;
    Label8: TLabel;
    lblDatum: TLabel;
    Label1: TLabel;
    lblVrstaS: TLabel;
    Label3: TLabel;
    lblNazivS: TLabel;
    StatusBar1: TStatusBar;
    procedure OKClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnValutaClick(Sender: TObject);
    procedure grdCenikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    FZaSestavljeno : Boolean;
    procedure PripraviGlavo;
    procedure PoazurirajGumbe;
  public
    { Public declarations }
    procedure Prikaz(AI:LongInt;ZaSestavljeno:Boolean);
  end;

var
  frmCeneEnostavneStoritve: TfrmCeneEnostavneStoritve;

implementation

uses DataCeneSestave, DataSestava, DataCeneCenika, FormCenikOsnova,
  DataCenik, DataCeneEnostavneStoritve, FormIzbiraCenika, FinGlob,
  FormValute, DataValute, DB, DataCenikOsnova, FormIzbiraCenikaZaKopiranje,
  RecpGlob, DataSQL, Global_params;

{$R *.DFM}

procedure TfrmCeneEnostavneStoritve.Prikaz(AI:LongInt;ZaSestavljeno : Boolean);
begin
  dmCeneEnostavneStoritve.TekociCenik := AI;
  FZaSestavljeno := ZaSestavljeno;
  PripraviGlavo;
  Caption := 'Cene';
  PoazurirajGumbe;
  ShowModal;
  with dmCeneEnostavneStoritve do
    begin
      if tblCene.State=dsEdit then
        tblCene.Post
      else if tblCene.State=dsInsert then
        tblCene.Cancel;
    end;
  dmCeneCenika.tblCene.CancelRange;
end;

procedure TfrmCeneEnostavneStoritve.OKClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmCeneEnostavneStoritve.PripraviGlavo;
var
  Ind : integer;
begin
  {lblVrsta.Caption := frmIzbiraCenika.cbVrsta.Text;
  lblObrat.Caption := frmIzbiraCenika.cbObrat.Text;

  lblDatum.Caption := FormatDateTime('dd.mm.yyyy',dmCenik.TekociDatum);
  if dmCenik.TekociDatumDo = EncodeDate(1899,12,30) then
    lblDatum.Caption := lblDatum.Caption + '     --->'
  else
    lblDatum.Caption := lblDatum.Caption + '  -  '+FormatDateTime('dd.mm.yyyy',dmCenik.TekociDatumDo); }

  {if dmCenik.tblCenikPOGODBA_ID.AsInteger <= MAX_POG_CENIK then
    Ind := frmIzbiraCenikaZaKopiranje.cbVrsta.Items.Count - 1
  else
    Ind := IND_CENIK - dmCenik.tblCenikPOGODBA_ID.AsInteger;

  lblVrsta.Caption := frmIzbiraCenikaZaKopiranje.cbVrsta.Items.Strings[Ind];}

  if dmCenik.tblCenikPOGODBA_ID.AsInteger <= MAX_POG_CENIK then
    lblVrsta.Caption := 'Pogodbeni'
  else begin
    dmsql.query('SELECT * FROM VRSTA_CENIKA WHERE CENIK_ID='+IntToStr(dmCenik.tblCenikPOGODBA_ID.AsInteger)+
                                            ' AND REC_ZDR='+IntToStr(Rec_Zdr_prm),'DBRECEPC');
    if (not dmsql.Prazno) AND
       (dmsql.sql.fieldbyname('CENIK_ID').AsInteger = dmCenik.tblCenikPOGODBA_ID.AsInteger) then
      lblVrsta.Caption := dmsql.sql.fieldbyname('NAZIV').AsString;
  end;

  lblObrat.Caption := NazivObrata(dmCenik.tblCenikOBRAT_ID.AsInteger);

  lblDatum.Caption := FormatDateTime('dd.mm.yyyy',dmCenik.tblCenikDAT_VELJ_OD.AsDateTime);
  if dmCenik.tblCenikDAT_VELJ_DO.AsDateTime = EncodeDate(1899,12,30) then
    lblDatum.Caption := lblDatum.Caption + '     --->'
  else
    lblDatum.Caption := lblDatum.Caption + '  -  '+FormatDateTime('dd.mm.yyyy',dmCenik.tblCenikDAT_VELJ_DO.AsDateTime);

  lblVrstaS.Caption := dmCenik.tblCenik['Naziv vrste'];
  lblNazivS.Caption := dmCenik.tblCenik['NAZIV'];
end;

procedure TfrmCeneEnostavneStoritve.PoazurirajGumbe;
var
  Prazno,Vidno : Boolean;
begin
  Vidno := not FZaSestavljeno;
  btnValuta.Visible := Vidno;
  btnBrisanje.Visible := Vidno;
  if not Vidno then Exit;
  with dmCeneEnostavneStoritve do
    Prazno := tblCene.BOF and tblCene.EOF;
  btnBrisanje.Enabled := not Prazno;
end;

procedure TfrmCeneEnostavneStoritve.btnBrisanjeClick(Sender: TObject);
begin
  if btnBrisanje.Visible and btnBrisanje.Enabled then
    begin
      with dmCeneEnostavneStoritve do
        SplosnoBrisanje(tblCene,'Brišem izbrano ceno ?');
      PoazurirajGumbe;
    end;
end;

procedure TfrmCeneEnostavneStoritve.btnValutaClick(Sender: TObject);
var
  Valuta : Integer;
begin
  if not btnValuta.Visible then Exit;
  with dmCeneEnostavneStoritve do
    if frmValute.Izbira then
      begin
        Valuta := dmValute.tblValuteVALUTA_ID.AsInteger;
        if ValutaZeObstaja(Valuta) then
          SplosnaNapaka('Ta valuta je že uporabljena !')
        else
          begin
            DodajValuto(Valuta);
//            tblCene.Refresh;
            PoazurirajGumbe;
            grdCenik.SelectedField := tblCene.FieldByName('CENA');
            tblCene.Edit;
          end;
      end;
end;

procedure TfrmCeneEnostavneStoritve.grdCenikKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      ModalResult := mrCancel;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnValutaClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjeClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      with dmCeneEnostavneStoritve do
        if tblCene.EOF and tblCene.BOF then
          btnValutaClick(Sender)
        else
          tblCene.Edit;
      Key := 0;
    end;
  end;
end;

end.
